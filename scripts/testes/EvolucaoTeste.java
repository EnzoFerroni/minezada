import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

// Testa o scripts/Evolucao.java com um mundo de mentira.
// Uso, da raiz do repo: java scripts/testes/EvolucaoTeste.java
public class EvolucaoTeste {
    static final List<String> erros = new ArrayList<>();
    static final String J = "00000000-0000-0000-0000-000000000001";
    static Path dir;

    public static void main(String[] args) throws Exception {
        dir = Files.createTempDirectory("minezada-evolucao");
        Files.createDirectories(dir.resolve("world/stats"));
        Files.writeString(dir.resolve("world/stats/" + J + ".json"), "{\"stats\":{\"minecraft:custom\":{\"minecraft:play_time\":72000,"
            + "\"minecraft:walk_one_cm\":200000,\"minecraft:deaths\":3},\"minecraft:mined\":{\"minecraft:stone\":5,\"minecraft:diamond_ore\":2}}}");

        // 02:00 em UTC ainda e o dia anterior em Brasilia.
        if (roda("mundo-20261219-020000.zip", "", "a") != 0) throw new IllegalStateException("a primeira rodada falhou (precisa de Java 22 ou mais)");
        String a = Files.readString(dir.resolve("a"));
        confere(a.contains("\"2026-12-18\":{\"" + J + "\":[1.0, 7, 0, 2.0, 0, 0, 2, 3]}"), "numeros do dia: " + a);

        // O mesmo dia troca; um dia novo entra e o anterior fica.
        confere(roda("mundo-20261219-010000-desde-20261218-010000.zip", "a", "b") == 0 && dias("b") == 1, "mesmo dia deveria trocar");
        confere(roda("mundo-20261220-120000.zip", "b", "c") == 0 && dias("c") == 2, "dia novo deveria somar");

        // Meses depois, os dias velhos viram um por semana (18/12 e 20/12 caem na mesma).
        confere(roda("mundo-20270601-120000.zip", "c", "d") == 0 && dias("d") == 2, "semana velha deveria ficar com um dia");
        confere(Files.readString(dir.resolve("d")).contains("2026-12-20"), "deveria ficar o ultimo dia da semana");

        // Arquivo anterior ilegivel: falha, em vez de comecar o historico do zero.
        Files.writeString(dir.resolve("ruim"), "<html>erro</html>");
        confere(roda("mundo-20261220-120000.zip", "ruim", "e") != 0 && !Files.exists(dir.resolve("e")), "anterior ilegivel deveria falhar");

        if (!erros.isEmpty()) { erros.forEach(System.err::println); System.exit(1); }
        System.out.println("Evolucao: ok");
    }

    static int roda(String mundo, String anterior, String saida) throws Exception {
        return new ProcessBuilder("java", "scripts/Evolucao.java", dir.toString(), mundo, dir.resolve(anterior.isEmpty() ? "nenhum" : anterior).toString(),
            dir.resolve(saida).toString()).redirectErrorStream(true).redirectOutput(ProcessBuilder.Redirect.DISCARD).start().waitFor();
    }

    static long dias(String arquivo) throws Exception {
        return Files.readString(dir.resolve(arquivo)).lines().filter(l -> l.startsWith("\"20")).count();
    }

    static void confere(boolean ok, String o) { if (!ok) erros.add("FALHOU: " + o); }
}
