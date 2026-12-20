import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPOutputStream;

// Transforma um desenho em texto em um esquema .nbt (abre no Create e no BuildPrint).
// Uso: java scripts/Esquema.java esquemas/nome.txt saida.nbt
// O formato do desenho esta em docs/esquemas.md.
public class Esquema {
    static final int VERSAO = 3955; // 1.21.1
    static final Pattern BLOCO = Pattern.compile("([a-z0-9_.-]+:[a-z0-9_./-]+)(?:\\[([a-z0-9_=,]+)\\])?");

    public static void main(String[] args) throws Exception {
        if (args.length != 2) {
            System.err.println("Uso: java scripts/Esquema.java desenho.txt saida.nbt");
            System.exit(2);
        }
        try {
            System.out.println(converte(Files.readAllLines(Path.of(args[0])), Path.of(args[1])));
        } catch (IllegalArgumentException e) {
            System.err.println(args[0] + ": " + e.getMessage());
            System.exit(1);
        }
    }

    static String converte(List<String> linhas, Path saida) throws IOException {
        Map<Character, String> legenda = new LinkedHashMap<>();
        List<List<String>> camadas = new ArrayList<>();
        int n = 0;
        for (String crua : linhas) {
            n++;
            String l = crua.strip();
            if (l.isEmpty() || l.startsWith("#")) continue;
            if (l.equals("camada")) {
                camadas.add(new ArrayList<>());
            } else if (camadas.isEmpty()) {
                String[] p = l.split("\\s*=\\s*", 2);
                if (p.length != 2 || p[0].length() != 1) throw erro(n, "esperava \"letra = mod:bloco\"");
                if (p[0].equals(".")) throw erro(n, "o ponto ja significa ar");
                Matcher m = BLOCO.matcher(p[1]);
                if (!m.matches()) throw erro(n, "bloco invalido: " + p[1]);
                if (m.group(2) != null)
                    for (String kv : m.group(2).split(",")) if (kv.split("=").length != 2) throw erro(n, "estado invalido: " + kv);
                if (legenda.put(p[0].charAt(0), p[1]) != null) throw erro(n, "letra repetida: " + p[0]);
            } else {
                for (char c : l.toCharArray())
                    if (c != '.' && !legenda.containsKey(c)) throw erro(n, "letra sem legenda: " + c);
                List<String> atual = camadas.get(camadas.size() - 1);
                if (l.length() != (atual.isEmpty() ? camadas.get(0).isEmpty() ? l.length() : camadas.get(0).get(0).length() : atual.get(0).length()))
                    throw erro(n, "linha com largura diferente das outras");
                atual.add(l);
            }
        }
        if (camadas.isEmpty() || camadas.get(0).isEmpty()) throw new IllegalArgumentException("nenhuma camada");
        int fundo = camadas.get(0).size(), largura = camadas.get(0).get(0).length();
        for (int y = 0; y < camadas.size(); y++)
            if (camadas.get(y).size() != fundo) throw new IllegalArgumentException("camada " + (y + 1) + " tem " + camadas.get(y).size() + " linhas, esperado " + fundo);

        List<Character> paleta = new ArrayList<>(legenda.keySet());
        Map<String, Integer> conta = new TreeMap<>();
        ByteArrayOutputStream corpo = new ByteArrayOutputStream();
        DataOutputStream b = new DataOutputStream(corpo);
        int total = 0;
        for (int y = 0; y < camadas.size(); y++)
            for (int z = 0; z < fundo; z++)
                for (int x = 0; x < largura; x++) {
                    char c = camadas.get(y).get(z).charAt(x);
                    if (c == '.') continue;
                    inteiros(b, "pos", x, y, z);
                    nome(b, 3, "state");
                    b.writeInt(paleta.indexOf(c));
                    b.writeByte(0);
                    conta.merge(legenda.get(c).replaceAll("\\[.*", ""), 1, Integer::sum);
                    total++;
                }

        if (saida.toAbsolutePath().getParent() != null) Files.createDirectories(saida.toAbsolutePath().getParent());
        try (DataOutputStream o = new DataOutputStream(new GZIPOutputStream(Files.newOutputStream(saida)))) {
            nome(o, 10, "");
            nome(o, 3, "DataVersion");
            o.writeInt(VERSAO);
            inteiros(o, "size", largura, camadas.size(), fundo);
            lista(o, "entities", 10, 0);
            lista(o, "palette", 10, paleta.size());
            for (char c : paleta) {
                Matcher m = BLOCO.matcher(legenda.get(c));
                m.matches();
                nome(o, 8, "Name");
                o.writeUTF(m.group(1));
                if (m.group(2) != null) {
                    nome(o, 10, "Properties");
                    for (String kv : m.group(2).split(",")) {
                        nome(o, 8, kv.split("=")[0]);
                        o.writeUTF(kv.split("=")[1]);
                    }
                    o.writeByte(0);
                }
                o.writeByte(0);
            }
            lista(o, "blocks", 10, total);
            corpo.writeTo(o);
            o.writeByte(0);
        }
        StringBuilder r = new StringBuilder(saida + ": " + largura + "x" + camadas.size() + "x" + fundo + ", " + total + " blocos");
        conta.forEach((k, v) -> r.append("\n  ").append(v).append(" ").append(k));
        return r.toString();
    }

    static IllegalArgumentException erro(int linha, String texto) {
        return new IllegalArgumentException("linha " + linha + ": " + texto);
    }

    static void nome(DataOutputStream o, int tipo, String nome) throws IOException {
        o.writeByte(tipo);
        o.writeUTF(nome);
    }

    static void lista(DataOutputStream o, String nome, int tipo, int tamanho) throws IOException {
        nome(o, 9, nome);
        o.writeByte(tipo);
        o.writeInt(tamanho);
    }

    static void inteiros(DataOutputStream o, String nome, int... v) throws IOException {
        lista(o, nome, 3, v.length);
        for (int i : v) o.writeInt(i);
    }
}
