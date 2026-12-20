import java.io.DataInputStream;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import java.util.zip.GZIPInputStream;

// Testa o scripts/Esquema.java: le de volta o .nbt e confere os desenhos de esquemas/ com os arquivos do pack.
// Uso, da raiz do repo: java scripts/testes/EsquemaTeste.java
public class EsquemaTeste {
    static final List<String> erros = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        Path pasta = Files.createTempDirectory("minezada-esquema");
        Path nbt = pasta.resolve("a.nbt");
        if (roda("a = minecraft:stone\nb = create:cogwheel[axis=x]\ncamada\nab.\n...\ncamada\n..b\na..\n", nbt) != 0) erros.add("desenho certo recusado");
        Map<?, ?> m = le(nbt);
        confere("versao", m.get("DataVersion"), 3955);
        confere("tamanho", m.get("size"), List.of(3, 2, 2));
        confere("paleta", m.get("palette"), List.of(Map.of("Name", "minecraft:stone"), Map.of("Name", "create:cogwheel", "Properties", Map.of("axis", "x"))));
        confere("blocos", m.get("blocks"), List.of(bloco(0, 0, 0, 0), bloco(1, 0, 0, 1), bloco(2, 1, 0, 1), bloco(0, 1, 1, 0)));

        for (String ruim : List.of("a = pedra\ncamada\na\n", "a = minecraft:stone\ncamada\nab\n", "a = minecraft:stone\ncamada\naa\na\n",
                "a = minecraft:stone\ncamada\na\ncamada\na\na\n", "a = minecraft:stone\n"))
            if (roda(ruim, nbt) != 1) erros.add("deveria recusar: " + ruim.replace("\n", " / "));

        try (Stream<Path> s = Files.list(Path.of("esquemas"))) {
            for (Path d : s.filter(p -> p.toString().endsWith(".txt")).toList()) {
                String nome = "minezada-" + d.getFileName().toString().replace(".txt", ".nbt");
                Path pack = Path.of("modpack/arquivos/schematics", nome);
                if (roda(Files.readString(d), nbt) != 0) erros.add(d + ": nao converte");
                else if (!Files.exists(pack) || !le(nbt).equals(le(pack))) erros.add(pack + ": diferente do desenho, gere de novo");
            }
        }
        erros.forEach(e -> System.err.println("ERRO " + e));
        if (!erros.isEmpty()) System.exit(1);
        System.out.println("Esquema: tudo certo");
    }

    static void confere(String oque, Object veio, Object quer) {
        if (!quer.equals(veio)) erros.add(oque + ": " + veio + ", esperado " + quer);
    }

    static Map<String, Object> bloco(int x, int y, int z, int estado) {
        return Map.of("pos", List.of(x, y, z), "state", estado);
    }

    static int roda(String desenho, Path saida) throws Exception {
        Path d = saida.resolveSibling("desenho.txt");
        Files.writeString(d, desenho);
        return new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "scripts/Esquema.java", d.toString(), saida.toString())
                .redirectErrorStream(true).redirectOutput(ProcessBuilder.Redirect.DISCARD).start().waitFor();
    }

    static Map<?, ?> le(Path p) throws Exception {
        try (InputStream g = new GZIPInputStream(Files.newInputStream(p)); DataInputStream i = new DataInputStream(g)) {
            i.readByte();
            i.readUTF();
            return (Map<?, ?>) valor(i, 10);
        }
    }

    static Object valor(DataInputStream i, int tipo) throws Exception {
        switch (tipo) {
            case 3: return i.readInt();
            case 8: return i.readUTF();
            case 9: {
                int t = i.readByte(), n = i.readInt();
                List<Object> l = new ArrayList<>();
                for (int k = 0; k < n; k++) l.add(valor(i, t));
                return l;
            }
            case 10: {
                Map<String, Object> m = new LinkedHashMap<>();
                for (int t = i.readByte(); t != 0; t = i.readByte()) {
                    String nome = i.readUTF();
                    m.put(nome, valor(i, t));
                }
                return m;
            }
            default: throw new IllegalStateException("tipo " + tipo);
        }
    }
}
