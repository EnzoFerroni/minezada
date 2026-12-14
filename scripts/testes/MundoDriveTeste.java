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
        long antes = Files.getLastModifiedTime(drive.resolve("mundo/world/region/r.0.0.mca")).toMillis();

        Thread.sleep(1100);
        Files.writeString(srv.resolve("world/level.dat"), "b");
        Files.delete(srv.resolve("ops.json"));
        confere(rodar("enviar", srv, drive) == 0, "segundo envio");
        confere(Files.getLastModifiedTime(drive.resolve("mundo/world/region/r.0.0.mca")).toMillis() == antes,
            "regiao igual nao foi copiada de novo");
        confere(Files.readString(drive.resolve("mundo/world/level.dat")).equals("b"), "level.dat novo no espelho");
        confere(!Files.exists(drive.resolve("mundo/ops.json")), "ops.json apagado do espelho");
        String lista = Files.readString(drive.resolve("mundo.lista"), StandardCharsets.UTF_8);
        confere(lista.contains(" world/level.dat\n") && !lista.contains("ops.json"), "mundo.lista atualizada");
        try (var s = Files.list(drive.resolve("backups"))) {
            Path bk = s.findFirst().orElseThrow();
            confere(Files.readString(bk.resolve("world/level.dat")).equals("a"), "versao antiga no backup");
            confere(Files.isRegularFile(bk.resolve("ops.json")), "arquivo apagado no backup");
        }

        Path novo = t.resolve("novo");
        confere(rodar("baixar", drive, novo, srv) == 0, "baixar com o mundo local");
        confere(Files.readString(novo.resolve("world/level.dat")).equals("b"), "level.dat baixado");
        confere(Files.mismatch(novo.resolve("world/region/r.0.0.mca"), srv.resolve("world/region/r.0.0.mca")) == -1,
            "regiao baixada inteira");

        Files.writeString(drive.resolve("mundo/world/level.dat"), "meio sincronizado");
        Path ruim = t.resolve("ruim");
        confere(rodar("baixar", drive, ruim) == 3, "arquivo diferente da lista sai com 3");
        confere(!Files.exists(ruim) && !Files.exists(t.resolve("ruim.parte")), "nada fica pela metade");
        Files.delete(drive.resolve("mundo/world/level.dat"));
        confere(rodar("baixar", drive, ruim) == 3, "arquivo faltando sai com 3");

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
