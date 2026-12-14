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

        confere(rodar("enviar", srv, drive) == 0, "primeiro envio");
        confere(Files.isRegularFile(drive.resolve("mundo/world/region/r.0.0.mca")), "regiao no espelho");
        confere(!Files.exists(drive.resolve("mundo/world/session.lock")), "session.lock fora do espelho");
        confere(Files.isRegularFile(drive.resolve("mundo/pequenos.zip"))
            && !Files.exists(drive.resolve("mundo/world/level.dat")), "pequenos no zip, nao soltos");
        long antes = Files.getLastModifiedTime(drive.resolve("mundo/world/region/r.0.0.mca")).toMillis();

        Thread.sleep(1100);
        Files.writeString(srv.resolve("world/level.dat"), "b");
        Files.delete(srv.resolve("ops.json"));
        confere(rodar("enviar", srv, drive) == 0, "segundo envio");
        confere(Files.getLastModifiedTime(drive.resolve("mundo/world/region/r.0.0.mca")).toMillis() == antes,
            "regiao igual nao foi copiada de novo");

        String lista = Files.readString(drive.resolve("mundo.lista"), StandardCharsets.UTF_8);
        confere(lista.contains(" world/level.dat\n") && !lista.contains("ops.json"), "mundo.lista atualizada");
        try (var s = Files.list(drive.resolve("backups"))) {
            Path bk = s.findFirst().orElseThrow();
            confere(Files.isRegularFile(bk.resolve("pequenos.zip")), "zip antigo no backup");
        }

        Path novo = t.resolve("novo");
        confere(rodar("baixar", drive, novo, srv) == 0, "baixar com o mundo local");
        confere(Files.readString(novo.resolve("world/level.dat")).equals("b"), "level.dat baixado");
        confere(!Files.exists(novo.resolve("ops.json")), "ops.json apagado nao volta");
        Path limpo = t.resolve("limpo");
        confere(rodar("baixar", drive, limpo) == 0, "baixar sem mundo local (tudo do Drive e do zip)");
        confere(Files.readString(limpo.resolve("world/level.dat")).equals("b"), "level.dat de dentro do zip");
        confere(Files.mismatch(novo.resolve("world/region/r.0.0.mca"), srv.resolve("world/region/r.0.0.mca")) == -1,
            "regiao baixada inteira");

        Files.writeString(drive.resolve("mundo/world/region/r.0.0.mca"), "meio sincronizado");
        Path ruim = t.resolve("ruim");
        confere(rodar("baixar", drive, ruim) == 3, "arquivo diferente da lista sai com 3");
        confere(!Files.exists(ruim) && !Files.exists(t.resolve("ruim.parte")), "nada fica pela metade");
        Files.delete(drive.resolve("mundo/world/region/r.0.0.mca"));
        confere(rodar("baixar", drive, ruim) == 3, "arquivo faltando sai com 3");
        Files.write(drive.resolve("mundo/world/region/r.0.0.mca"), regiao);
        Files.delete(drive.resolve("mundo/pequenos.zip"));
        confere(rodar("baixar", drive, ruim) == 3, "zip faltando sai com 3");

        if (erros.isEmpty()) {
            System.out.println("ok: MundoDrive");
        }
        else {
            erros.forEach(e -> System.out.println("FALHA " + e));
            System.exit(1);
        }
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
