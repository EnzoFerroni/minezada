import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

// Colecoes e livro de cada jogador, para a pagina: comidas diferentes (Spice of Life), especies que ja derrotou (stats do
// jogo), waystones e missoes do FTB Quests por capitulo. Nao leva posicao de ninguem.
// java scripts/Colecoes.java <pasta com world/ e whitelist.json> <saida.json> [pasta com jars dos mods] [pt_br.json do jogo]
// Roda da raiz do repo: usa os capitulos de server-config e a traducao do pacote minezada-pt-br. Le o NBT pelo MapaBlueMap.
public class Colecoes {
    static final Path LIVRO = Path.of("server-config/config/ftbquests/quests");
    static final Path TRADUCAO = Path.of("modpack/arquivos/resourcepacks/minezada-pt-br/assets");
    static final Pattern PAR = Pattern.compile("\"((?:[^\"\\\\]|\\\\.)*)\"\\s*:\\s*\"((?:[^\"\\\\]|\\\\.)*)\"");

    record Capitulo(String id, String titulo, String grupo, int ordem, Map<String, String> missoes) {}

    public static void main(String[] a) throws Exception {
        if (a.length < 2) {
            System.err.println("uso: Colecoes <pasta do mundo> <saida.json> [jars dos mods] [pt_br.json do jogo]");
            System.exit(2);
        }
        Path mundo = Path.of(a[0]), world = mundo.resolve("world");
        List<Capitulo> livro = livro();
        // Comidas: as do Museu do livro mais as que alguem ja comeu. Mobs: os que alguem ja derrotou (o Museu nao lista monstros).
        Set<String> comidas = idsDoMuseu("gourmet", "item: \\{ count: 1, id: \"([^\"]+)\""), mobs = new TreeSet<>();

        Map<String, String> nicks = MapaBlueMap.nicks(mundo.resolve("whitelist.json")), times = times(world.resolve("ftbteams/party"));
        // Os do Zoologico entram so pelo nome: a aba de bichos usa.
        Set<String> usados = idsDoMuseu("zoologico", "to_observe: \"([^\"]+)\"");
        List<String> jogadores = new ArrayList<>();
        for (Path p : arquivos(world.resolve("playerdata"), ".dat")) {
            String uuid = p.getFileName().toString().replace(".dat", "");
            try {
                Set<String> comeu = comeu(MapaBlueMap.lerNbt(p));
                Path st = world.resolve("stats").resolve(uuid + ".json");
                String stats = Files.exists(st) ? Files.readString(st) : "";
                Map<String, Long> matou = contas(stats, "minecraft:killed"), outros = contas(stats, "minecraft:custom");
                if (comeu.isEmpty() && matou.isEmpty()) continue;
                comidas.addAll(comeu);
                mobs.addAll(matou.keySet());
                Map<String, Long> feitas = feitas(world.resolve("ftbquests").resolve(times.getOrDefault(uuid, uuid) + ".snbt"), livro);
                jogadores.add("{\"uuid\":" + txt(uuid) + ",\"nick\":" + txt(nicks.getOrDefault(uuid, ""))
                    + ",\"comidas\":" + lista(comeu) + ",\"mobs\":" + mapa(matou)
                    + ",\"waystones\":" + outros.getOrDefault("waystones:waystone_activated", 0L)
                    + ",\"resgatou\":" + outros.getOrDefault("hardcorerevival:players_revived", 0L)
                    + ",\"livro\":" + porCapitulo(feitas.keySet(), livro) + ",\"feitas\":" + lista(feitas.keySet())
                    + ",\"missoesPorDia\":" + mapa(porDia(feitas)) + ",\"mais\":{" + mais(stats, usados) + "},\"extra\":" + extra(outros) + "}");
            } catch (IOException | RuntimeException e) {
                // Um arquivo estragado nao derruba a pagina dos outros.
                System.err.println("AVISO: pulei " + uuid + ": " + e);
            }
        }

        usados.addAll(comidas);
        usados.addAll(mobs);
        List<String> caps = new ArrayList<>();
        for (Capitulo c : livro)
            caps.add("{\"id\":" + txt(c.id) + ",\"titulo\":" + txt(c.titulo) + ",\"grupo\":" + txt(c.grupo) + ",\"total\":" + c.missoes.size()
                + ",\"missoes\":{" + String.join(",", c.missoes.entrySet().stream().map(e -> txt(e.getKey()) + ":" + txt(e.getValue())).toList()) + "}}");
        Map<String, String> nomes = nomes(usados, a.length > 2 ? Path.of(a[2]) : null, a.length > 3 ? Path.of(a[3]) : null);
        List<String> ns = new ArrayList<>();
        nomes.forEach((k, v) -> ns.add(txt(k) + ":" + txt(v)));
        Files.writeString(Path.of(a[1]), "{\"comidas\":" + lista(comidas) + ",\"mobs\":" + lista(mobs) + ",\"livro\":[" + String.join(",", caps)
            + "],\"nomes\":{" + String.join(",", ns) + "},\"jogadores\":[" + String.join(",", jogadores) + "]}");
        System.out.println(jogadores.size() + " jogadores, " + livro.size() + " capitulos, " + comidas.size() + " comidas, " + mobs.size()
            + " mobs, " + nomes.size() + " de " + usados.size() + " nomes");
    }

    static List<Path> arquivos(Path pasta, String fim) throws IOException {
        if (!Files.isDirectory(pasta)) return List.of();
        try (Stream<Path> s = Files.list(pasta)) { return s.filter(p -> p.toString().endsWith(fim)).sorted().toList(); }
    }

    // Os .snbt saem do scripts/missoes.ps1, sempre no mesmo formato: um campo por linha, a missao com tres tabs.
    static List<Capitulo> livro() throws IOException {
        String lang = Files.readString(LIVRO.resolve("lang/pt_br.snbt"));
        List<Capitulo> l = new ArrayList<>();
        Map<String, String> titulos = new LinkedHashMap<>();
        Matcher q = Pattern.compile("(?m)^\tquest\\.([0-9A-F]{16})\\.title: \"(.*)\"").matcher(lang);
        while (q.find()) titulos.put(q.group(1), desfaz(q.group(2).replaceAll("&[0-9a-fk-or]", "")));
        for (Path p : arquivos(LIVRO.resolve("chapters"), ".snbt")) {
            String t = Files.readString(p);
            Map<String, String> missoes = new LinkedHashMap<>();
            Matcher m = Pattern.compile("(?m)^\t\t\tid: \"([0-9A-F]{16})\"").matcher(t);
            while (m.find()) missoes.put(m.group(1), titulos.getOrDefault(m.group(1), ""));
            String id = um(t, "(?m)^\tid: \"([0-9A-F]{16})\""), grupo = um(t, "(?m)^\tgroup: \"([0-9A-F]{16})\"");
            l.add(new Capitulo(id, um(lang, "(?m)^\tchapter\\." + id + "\\.title: \"(.*)\""),
                um(lang, "(?m)^\tchapter_group\\." + grupo + "\\.title: \"(.*)\""), Integer.parseInt(um(t, "(?m)^\torder_index: (\\d+)")), missoes));
        }
        l.sort((x, y) -> x.ordem - y.ordem);
        return l;
    }

    static String um(String t, String re) {
        Matcher m = Pattern.compile(re).matcher(t);
        return m.find() ? m.group(1) : "";
    }

    static Set<String> idsDoMuseu(String capitulo, String re) throws IOException {
        Set<String> s = new TreeSet<>();
        Matcher m = Pattern.compile(re).matcher(Files.readString(LIVRO.resolve("chapters/" + capitulo + ".snbt")));
        while (m.find()) s.add(m.group(1));
        return s;
    }

    static Set<String> comeu(Map<String, Object> nbt) {
        Set<String> s = new TreeSet<>();
        if (nbt.get("neoforge:attachments") instanceof Map<?, ?> an && an.get("solcarrot:food") instanceof Map<?, ?> f
            && f.get("foodList") instanceof List<?> l)
            for (Object o : l) s.add(o.toString().replaceFirst("@.*", ""));
        return s;
    }

    // "minecraft:killed":{"minecraft:zombie":12,...} do arquivo de estatisticas.
    static Map<String, Long> contas(String json, String chave) {
        Map<String, Long> r = new TreeMap<>();
        Matcher b = Pattern.compile("\"" + chave + "\"\\s*:\\s*\\{([^}]*)\\}").matcher(json);
        if (!b.find()) return r;
        Matcher m = Pattern.compile("\"([^\"]+)\"\\s*:\\s*(\\d+)").matcher(b.group(1));
        while (m.find()) r.put(m.group(1), Long.parseLong(m.group(2)));
        return r;
    }

    // Quem esta em um grupo do FTB Teams tem o progresso do livro no arquivo do grupo.
    static Map<String, String> times(Path pasta) throws IOException {
        Map<String, String> r = new LinkedHashMap<>();
        for (Path p : arquivos(pasta, ".snbt")) {
            String t = Files.readString(p), time = p.getFileName().toString().replace(".snbt", "");
            Matcher m = Pattern.compile("([0-9a-f]{8}-[0-9a-f-]{27}): \"(?:owner|officer|member)\"").matcher(t);
            while (m.find()) r.put(m.group(1), time);
        }
        return r;
    }

    // Missoes feitas, com a hora em ms: so as que ainda existem no livro de agora.
    static Map<String, Long> feitas(Path prog, List<Capitulo> livro) throws IOException {
        Map<String, Long> ok = new TreeMap<>();
        if (Files.exists(prog)) {
            Matcher b = Pattern.compile("(?s)\\n\tcompleted: \\{(.*?)\\n\t\\}").matcher(Files.readString(prog).replace("\r", ""));
            if (b.find()) {
                Matcher m = Pattern.compile("([0-9A-F]{16}): (\\d+)L").matcher(b.group(1));
                while (m.find()) ok.put(m.group(1), Long.parseLong(m.group(2)));
            }
        }
        Set<String> doLivro = new TreeSet<>();
        for (Capitulo c : livro) doLivro.addAll(c.missoes.keySet());
        ok.keySet().retainAll(doLivro);
        return ok;
    }

    // Quantas missoes em cada dia de Brasilia.
    static Map<String, Long> porDia(Map<String, Long> feitas) {
        Map<String, Long> r = new TreeMap<>();
        for (long ms : feitas.values()) r.merge(Instant.ofEpochMilli(ms).atZone(ZoneId.of("America/Sao_Paulo")).toLocalDate().toString(), 1L, Long::sum);
        return r;
    }

    // Os 3 primeiros de cada categoria do jogo, para a pagina do jogador. Os ids entram em usados, para ganhar nome.
    static String mais(String stats, Set<String> usados) {
        List<String> r = new ArrayList<>();
        Map.of("usou", "used", "fabricou", "crafted", "minerou", "mined", "quebrou", "broken", "inimigo", "killed_by").forEach((nome, chave) -> {
            Map<String, Long> m = new LinkedHashMap<>();
            contas(stats, "minecraft:" + chave).entrySet().stream().sorted(Map.Entry.<String, Long>comparingByValue().reversed()).limit(3)
                .forEach(e -> m.put(e.getKey(), e.getValue()));
            usados.addAll(m.keySet());
            r.add(txt(nome) + ":" + mapa(m));
        });
        long quebradas = contas(stats, "minecraft:broken").values().stream().mapToLong(Long::longValue).sum();
        r.add("\"quebradas\":" + quebradas);
        return String.join(",", r);
    }

    // Contadores do jogo e dos mods que viram recorde na pagina.
    static String extra(Map<String, Long> c) {
        Map<String, Long> r = new LinkedHashMap<>();
        for (String k : List.of("minecraft:fly_one_cm", "minecraft:boat_one_cm", "minecraft:swim_one_cm", "minecraft:damage_taken", "minecraft:enchant_item",
            "minecraft:eat_cake_slice", "minecraft:play_record", "minecraft:drop", "minecraft:time_since_death", "lootr:looted_stat", "hardcorerevival:knockouts"))
            if (c.getOrDefault(k, 0L) > 0) r.put(k.replaceFirst(".*:", ""), c.get(k));
        return mapa(r);
    }

    static String porCapitulo(Set<String> ok, List<Capitulo> livro) {
        Map<String, Long> r = new LinkedHashMap<>();
        for (Capitulo c : livro) {
            long n = c.missoes.keySet().stream().filter(ok::contains).count();
            if (n > 0) r.put(c.id, n);
        }
        return mapa(r);
    }

    // Nome em portugues: pacote minezada-pt-br, depois pt_br do mod e do jogo, e por fim o ingles do mod.
    static Map<String, String> nomes(Set<String> ids, Path jars, Path jogo) throws IOException {
        Map<String, String> chaves = new LinkedHashMap<>(), r = new TreeMap<>();
        if (jars != null)
            for (String lingua : List.of("en_us", "pt_br"))
                for (Path j : arquivos(jars, ".jar"))
                    try (ZipFile z = new ZipFile(j.toFile())) {
                        for (ZipEntry e : z.stream().filter(x -> x.getName().matches("assets/[^/]+/lang/" + lingua + "\\.json")).toList())
                            chaves(new String(z.getInputStream(e).readAllBytes(), StandardCharsets.UTF_8), chaves);
                    }
        if (jogo != null && Files.exists(jogo)) chaves(Files.readString(jogo), chaves);
        if (Files.isDirectory(TRADUCAO))
            try (Stream<Path> s = Files.list(TRADUCAO)) {
                for (Path p : s.sorted().toList()) {
                    Path f = p.resolve("lang/pt_br.json");
                    if (Files.exists(f)) chaves(Files.readString(f), chaves);
                }
            }
        for (String id : ids) {
            String c = id.replace(':', '.').replace('/', '.');
            for (String tipo : List.of("entity.", "item.", "block.")) {
                String n = chaves.get(tipo + c);
                if (n != null) { r.put(id, n); break; }
            }
        }
        return r;
    }

    static void chaves(String json, Map<String, String> r) {
        Matcher m = PAR.matcher(json);
        while (m.find())
            if (m.group(1).matches("(entity|item|block)\\..*")) r.put(m.group(1), desfaz(m.group(2)));
    }

    static String desfaz(String s) {
        Matcher m = Pattern.compile("\\\\u([0-9a-fA-F]{4})").matcher(s);
        s = m.replaceAll(x -> Matcher.quoteReplacement(String.valueOf((char) Integer.parseInt(x.group(1), 16))));
        return s.replace("\\\"", "\"").replace("\\n", " ").replace("\\\\", "\\").replaceAll("\u00a7.", "").trim();
    }

    static String txt(String s) {
        return "\"" + s.replace("\\", "\\\\").replace("\"", "\\\"").replaceAll("[\\x00-\\x1f]", " ") + "\"";
    }

    static String lista(Set<String> s) { return "[" + String.join(",", s.stream().map(Colecoes::txt).toList()) + "]"; }

    static String mapa(Map<String, Long> m) {
        return "{" + String.join(",", m.entrySet().stream().map(e -> txt(e.getKey()) + ":" + e.getValue()).toList()) + "}";
    }
}
