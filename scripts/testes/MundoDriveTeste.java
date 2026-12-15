import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

// Testa o scripts/MundoDrive.java em pastas temporarias: envio so do que mudou, backup da versao antiga,
// baixar copiando o que ja esta igual e recusa (3) com arquivo do Drive faltando ou diferente.
// Uso, da raiz do repo: java scripts/testes/MundoDriveTeste.java
public class MundoDriveTeste {
    static final List<String> erros = new ArrayList<>();
    static final String JAVA = ProcessHandle.current().info().command().orElse("java");

    public static void main(String[] args) throws Exception {
        Path t = Files.createTempDirectory("mundodrive");
        Path srv = t.resolve("srv"), drive = t.resolve("drive");
        Files.createDirectories(srv.resolve("world/region"));
        byte[] regiao = new byte[300000];
        new Random(1).nextBytes(regiao);
        Files.write(srv.resolve("world/region/r.0.0.mca"), regiao);
        Files.writeString(srv.resolve("world/level.dat"), "a");
        Files.writeString(srv.resolve("world/session.lock"), "x");
        Files.writeString(srv.resolve("ops.json"), "[]");

        // Espelho antigo (arquivos soltos, sem obj/): o baixar ainda le e o enviar troca pelo obj/.
        Files.createDirectories(drive.resolve("mundo/world/region"));
        Files.write(drive.resolve("mundo/world/region/r.0.0.mca"), regiao);
        Files.writeString(drive.resolve("mundo/world/level.dat"), "a");
        Files.writeString(drive.resolve("mundo/ops.json"), "[]");
        Files.writeString(drive.resolve("mundo.lista"), linha(regiao, "world/region/r.0.0.mca")
            + linha("a".getBytes(), "world/level.dat") + linha("[]".getBytes(), "ops.json"));
        Path velho = t.resolve("velho");
        confere(rodar("baixar", drive, velho) == 0, "baixar espelho antigo");
        confere(Files.readString(velho.resolve("world/level.dat")).equals("a"), "level.dat do espelho antigo");

        Path obj = drive.resolve("mundo/obj"), objRegiao = obj.resolve(sha(regiao));
        confere(rodar("enviar", srv, drive) == 0, "primeiro envio");
        confere(Files.isRegularFile(objRegiao), "regiao no obj/ pelo sha");
        confere(!Files.exists(drive.resolve("mundo/world")), "espelho antigo foi para o backup");
        String lista = Files.readString(drive.resolve("mundo.lista"), StandardCharsets.UTF_8);
        confere(lista.startsWith("pequenos ") && !lista.contains("session.lock"), "lista com o zip e sem session.lock");
        long antes = Files.getLastModifiedTime(objRegiao).toMillis();

        Thread.sleep(1100);
        Files.writeString(srv.resolve("world/level.dat"), "b");
        Files.delete(srv.resolve("ops.json"));
        confere(rodar("enviar", srv, drive) == 0, "segundo envio");
        confere(Files.getLastModifiedTime(objRegiao).toMillis() == antes, "regiao igual nao foi copiada de novo");
        lista = Files.readString(drive.resolve("mundo.lista"), StandardCharsets.UTF_8);
        confere(lista.contains(" world/level.dat\n") && !lista.contains("ops.json"), "mundo.lista atualizada");
        try (var l = Files.list(obj)) {
            confere(l.filter(f -> f.toString().endsWith(".zip")).count() == 1, "zip velho saiu do obj/");
        }

        Path novo = t.resolve("novo");
        confere(rodar("baixar", drive, novo, srv) == 0, "baixar com o mundo local");
        confere(Files.readString(novo.resolve("world/level.dat")).equals("b"), "level.dat baixado");
        confere(!Files.exists(novo.resolve("ops.json")), "ops.json apagado nao volta");
        Path limpo = t.resolve("limpo");
        confere(rodar("baixar", drive, limpo) == 0, "baixar sem mundo local (tudo do Drive e do zip)");
        confere(Files.readString(limpo.resolve("world/level.dat")).equals("b"), "level.dat de dentro do zip");
        confere(Files.mismatch(limpo.resolve("world/region/r.0.0.mca"), srv.resolve("world/region/r.0.0.mca")) == -1,
            "regiao baixada inteira");

        // Drive com a versao velha no lugar (o que aconteceu no Mac) ou sem o arquivo: sai com 3, nada pela metade.
        Files.writeString(objRegiao, "versao velha");
        Path ruim = t.resolve("ruim");
        confere(rodar("baixar", drive, ruim) == 3, "conteudo diferente da lista sai com 3");
        confere(!Files.exists(ruim) && !Files.exists(t.resolve("ruim.parte")), "nada fica pela metade");
        Files.delete(objRegiao);
        confere(rodar("baixar", drive, ruim) == 3, "arquivo faltando sai com 3");
        Files.write(objRegiao, regiao);
        try (var l = Files.list(obj)) {
            for (Path f : l.filter(f -> f.toString().endsWith(".zip")).toList()) {
                Files.delete(f);
            }
        }
        confere(rodar("baixar", drive, ruim) == 3, "zip faltando sai com 3");

        // Queda de energia: o conferir troca so o que estragou pela versao do espelho e deixa o resto como esta.
        Path q = t.resolve("queda"), esp = q.resolve(".espelho"), reg = q.resolve("world/region"), dat = q.resolve("world/playerdata/a.dat");
        Files.createDirectories(reg);
        Files.createDirectories(dat.getParent());
        byte[] boa = regiaoBoa(), boaDat = gzip("jogador");
        for (String r : List.of("r.0.0.mca", "r.0.1.mca", "r.0.2.mca", "r.0.3.mca")) {
            Files.write(reg.resolve(r), boa);
        }
        Files.write(reg.resolve("r.9.9.mca"), new byte[0]);
        Files.write(dat, boaDat);
        Files.write(q.resolve("world/level.dat"), gzip("antes"));
        confere(rodar("enviar", q, esp) == 0, "copia da sessao");
        confere(rodar("conferir", q, esp) == 0 && !Files.exists(q.resolve("corrompidos")), "mundo bom nao muda");
        Files.write(reg.resolve("r.0.0.mca"), new byte[boa.length]);
        byte[] meio = boa.clone();
        java.util.Arrays.fill(meio, 8192 + 20, 8192 + 60, (byte) 0);
        Files.write(reg.resolve("r.0.1.mca"), meio);
        Files.write(reg.resolve("r.0.2.mca"), java.util.Arrays.copyOf(boa, 8192 + 30));
        Files.write(reg.resolve("r.5.5.mca"), meio);
        Files.write(dat, new byte[boaDat.length]);
        byte[] depois = gzip("depois");
        Files.write(q.resolve("world/level.dat"), depois);
        confere(rodar("conferir", q, esp) == 0, "conferir depois da queda");
        for (String r : List.of("r.0.1.mca", "r.0.2.mca", "r.0.3.mca")) {
            confere(java.util.Arrays.equals(Files.readAllBytes(reg.resolve(r)), boa), "region recuperada: " + r);
        }
        confere(java.util.Arrays.equals(Files.readAllBytes(dat), boaDat), "jogador recuperado");
        confere(java.util.Arrays.equals(Files.readAllBytes(q.resolve("world/level.dat")), depois), "arquivo bom e mais novo fica");
        confere(java.util.Arrays.equals(Files.readAllBytes(reg.resolve("r.5.5.mca")), meio), "sem copia no espelho fica como estava");
        try (var l = Files.walk(q.resolve("corrompidos"))) {
            confere(l.filter(Files::isRegularFile).count() == 4, "estragados guardados em corrompidos/");
        }

        if (erros.isEmpty()) {
            System.out.println("ok: MundoDrive");
        }
        else {
            erros.forEach(e -> System.out.println("FALHA " + e));
            System.exit(1);
        }
    }

    // Region com um pedaco zlib no setor 2.
    static byte[] regiaoBoa() throws Exception {
        byte[] dados = new byte[6000];
        new Random(2).nextBytes(dados);
        var saida = new java.io.ByteArrayOutputStream();
        try (var z = new java.util.zip.DeflaterOutputStream(saida)) {
            z.write(dados);
        }
        var b = java.nio.ByteBuffer.allocate(8192 + 8192);
        b.putInt(0, 2 << 8 | 2);
        b.position(8192);
        b.putInt(saida.size() + 1).put((byte) 2).put(saida.toByteArray());
        return b.array();
    }

    static byte[] gzip(String s) throws Exception {
        var saida = new java.io.ByteArrayOutputStream();
        try (var z = new java.util.zip.GZIPOutputStream(saida)) {
            z.write(s.getBytes());
        }
        return saida.toByteArray();
    }

    static String sha(byte[] b) throws Exception {
        return java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest(b));
    }

    static String linha(byte[] b, String rel) throws Exception {
        return sha(b) + " " + b.length + " " + rel + "\n";
    }

    static int rodar(Object... a) throws Exception {
        List<String> cmd = new ArrayList<>(List.of(JAVA, "scripts/MundoDrive.java"));
        for (Object o : a) {
            cmd.add(o.toString());
        }
        return new ProcessBuilder(cmd).inheritIO().start().waitFor();
    }

    static void confere(boolean ok, String caso) {
        if (!ok) {
            erros.add(caso);
        }
    }
}
