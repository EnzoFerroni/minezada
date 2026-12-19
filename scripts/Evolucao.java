import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.time.temporal.IsoFields;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

// Guarda os totais de cada jogador por dia, para o ranking da semana e o grafico de evolucao da pagina. Cada rodada
// parte do evolucao.json publicado e troca ou acrescenta o dia do mundo.
// java scripts/Evolucao.java <pasta com world/> <nome do mundo: mundo-AAAAMMDD-HHMMSS...> <anterior.json> <saida.json>
public class Evolucao {
    static final String CHAVES = "[\"horas\",\"minerados\",\"mobs\",\"km_total\",\"missoes\",\"fabricados\",\"diamantes\",\"mortes\"]";
    static final int DIAS_INTEIROS = 60;

    public static void main(String[] a) throws Exception {
        if (a.length != 4) {
            System.err.println("uso: Evolucao <pasta do mundo> <nome do mundo> <anterior.json> <saida.json>");
            System.exit(2);
        }
        Path anterior = Path.of(a[2]);
        TreeMap<LocalDate, String> dias = ler(Files.exists(anterior) ? Files.readString(anterior) : "");
        dias.put(dia(a[1]), jogadores(Path.of(a[0], "world")));
        Files.writeString(Path.of(a[3]), escrever(enxugar(dias)));
        System.out.println(dias.size() + " dias, de " + dias.firstKey() + " a " + dias.lastKey());
    }

    // A hora do nome esta em UTC; o dia da pagina e o de Brasilia.
    static LocalDate dia(String mundo) {
        Matcher m = Pattern.compile("^mundo-(\\d{8}-\\d{6})").matcher(mundo);
        if (!m.find()) throw new IllegalArgumentException("nome de mundo sem data: " + mundo);
        return LocalDateTime.parse(m.group(1), DateTimeFormatter.ofPattern("yyyyMMdd-HHmmss"))
            .atZone(ZoneOffset.UTC).withZoneSameInstant(ZoneId.of("America/Sao_Paulo")).toLocalDate();
    }

    // Um dia por linha, como o escrever deixa.
    static TreeMap<LocalDate, String> ler(String json) {
        TreeMap<LocalDate, String> r = new TreeMap<>();
        Matcher m = Pattern.compile("(?m)^\"(\\d{4}-\\d\\d-\\d\\d)\":(\\{.*\\}),?\\r?$").matcher(json);
        while (m.find()) r.put(LocalDate.parse(m.group(1)), m.group(2));
        // Um arquivo que nao da para ler nao pode virar um historico novo e vazio.
        if (r.isEmpty() && !json.isBlank()) throw new IllegalArgumentException("evolucao anterior sem nenhum dia");
        return r;
    }

    static String escrever(Map<LocalDate, String> dias) {
        return "{\"chaves\":" + CHAVES + ",\"dias\":{\n"
            + String.join(",\n", dias.entrySet().stream().map(e -> "\"" + e.getKey() + "\":" + e.getValue()).toList()) + "\n}}\n";
    }

    // Os ultimos 60 dias ficam inteiros; antes disso, so o ultimo dia de cada semana.
    static TreeMap<LocalDate, String> enxugar(TreeMap<LocalDate, String> dias) {
        LocalDate corte = dias.lastKey().minusDays(DIAS_INTEIROS);
        Map<String, LocalDate> semana = new HashMap<>();
        for (LocalDate d : new ArrayList<>(dias.headMap(corte).keySet())) {
            LocalDate antes = semana.put(d.get(IsoFields.WEEK_BASED_YEAR) + "-" + d.get(IsoFields.WEEK_OF_WEEK_BASED_YEAR), d);
            if (antes != null) dias.remove(antes);
        }
        return dias;
    }

    static String jogadores(Path world) throws IOException {
        List<Colecoes.Capitulo> livro = Colecoes.livro();
        Map<String, String> times = Colecoes.times(world.resolve("ftbteams/party"));
        List<String> js = new ArrayList<>();
        for (Path p : Colecoes.arquivos(world.resolve("stats"), ".json")) {
            String uuid = p.getFileName().toString().replace(".json", "");
            Path prog = world.resolve("ftbquests").resolve(times.getOrDefault(uuid, uuid) + ".snbt");
            js.add("\"" + uuid + "\":" + numeros(Files.readString(p), Colecoes.feitas(prog, livro).size()));
        }
        return "{" + String.join(",", js) + "}";
    }

    // Na ordem de CHAVES, com as mesmas contas do placar (sword/estat).
    static List<Number> numeros(String stats, int missoes) {
        Map<String, Long> c = Colecoes.contas(stats, "minecraft:custom"), minou = Colecoes.contas(stats, "minecraft:mined");
        long cm = c.entrySet().stream().filter(e -> e.getKey().endsWith("_one_cm")).mapToLong(Map.Entry::getValue).sum();
        return List.of(
            Math.round(c.getOrDefault("minecraft:play_time", 0L) / 7200.0) / 10.0,
            soma(minou),
            Math.max(c.getOrDefault("minecraft:mob_kills", 0L), soma(Colecoes.contas(stats, "minecraft:killed"))),
            Math.round(cm / 10000.0) / 10.0,
            missoes,
            soma(Colecoes.contas(stats, "minecraft:crafted")),
            minou.getOrDefault("minecraft:diamond_ore", 0L) + minou.getOrDefault("minecraft:deepslate_diamond_ore", 0L),
            Math.max(c.getOrDefault("minecraft:deaths", 0L), soma(Colecoes.contas(stats, "minecraft:killed_by"))));
    }

    static long soma(Map<String, Long> m) { return m.values().stream().mapToLong(Long::longValue).sum(); }
}
