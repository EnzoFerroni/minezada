import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import java.util.zip.GZIPInputStream;

// Gera a config do BlueMap (um mapa por dimensao com regiao) e os marcadores estaticos.
// java scripts/MapaBlueMap.java <pasta do mundo> <config do BlueMap> <pontos da Superficie> <pontos do Nether> [--posicoes]
// A pasta do mundo tem world/ e whitelist.json (como o mundo.tar.gz). Vilas e portais vem do pontos (sword).
// Waystones, terrenos do OPAC e portais mostram a base de cada um: so com --posicoes (MOSTRAR_POSICOES = sim).
public class MapaBlueMap {
    // Nick (so letras, numeros e _) e onde saiu, de cada jogador do placar.json.
    static final Pattern JOGADOR = Pattern.compile("\\{\"nick\":\"([A-Za-z0-9_]{1,16})\"[^{]*?(?:\\{[^}]*\\}[^{]*?)*?\"saiu\":\\{\"dimensao\":\"([a-z0-9_.:/-]+)\"[^}]*?\"x\":(-?\\d+),\"y\":(-?\\d+),\"z\":(-?\\d+)");
    static final Pattern VILA = Pattern.compile("\\{\"x\":(-?\\d+),\"z\":(-?\\d+)\\}");
    static final Pattern PORTAL = Pattern.compile("\\{\"x\":(-?\\d+),\"y\":(-?\\d+),\"z\":(-?\\d+)\\}");
    static final Pattern NOME_JSON = Pattern.compile("\"text\"\\s*:\\s*\"([^\"]*)\"");
    static final Pattern UUID_ARQ = Pattern.compile("([0-9a-f-]{36})\\.nbt");

    // Mapas: id do BlueMap, pasta do mundo (relativa a world/), dimensao, nome e ordem.
    record Mapa(String id, String pasta, String dimensao, String nome, int ordem, boolean nether) {}

    public static void main(String[] a) throws Exception {
        if (a.length < 4) {
            System.err.println("uso: MapaBlueMap <pasta do mundo> <config do BlueMap> <pontos da Superficie> <pontos do Nether> [--posicoes]");
            System.exit(2);
        }
        Path mundo = Path.of(a[0]).toAbsolutePath();
        Path config = Path.of(a[1]).toAbsolutePath();
        Path pontos = Path.of(a[2]);
        Path pontosNether = Path.of(a[3]);
        boolean posicoes = a.length > 4 && a[4].equals("--posicoes");
        Path world = mundo.resolve("world");

        List<Mapa> mapas = new ArrayList<>();
        mapas.add(new Mapa("overworld", "", "minecraft:overworld", "Overworld", 0, false));
        mapas.add(new Mapa("nether", "DIM-1", "minecraft:the_nether", "Nether", 100, true));
        mapas.add(new Mapa("end", "DIM1", "minecraft:the_end", "End", 200, false));
        // Dimensoes dos mods (world/dimensions/<mod>/<nome>): so as que ja tem regiao.
        Path dims = world.resolve("dimensions");
        if (Files.isDirectory(dims)) {
            try (Stream<Path> mods = Files.list(dims)) {
                for (Path mod : mods.sorted().toList()) {
                    try (Stream<Path> nomes = Files.list(mod)) {
                        for (Path d : nomes.sorted().toList()) {
                            String ns = mod.getFileName().toString(), nome = d.getFileName().toString();
                            if (!ns.matches("[a-z0-9_.-]+") || !nome.matches("[a-z0-9_.-]+")) continue;
                            mapas.add(new Mapa("dim-" + ns + "-" + nome, "dimensions/" + ns + "/" + nome,
                                ns + ":" + nome, ns + ":" + nome, 300, false));
                        }
                    }
                }
            }
        }

        // Um mapa so existe se a pasta tem regiao (senao o BlueMap render nada e ainda gera a aba).
        List<Mapa> ativos = new ArrayList<>();
        for (Mapa m : mapas) {
            Path reg = m.pasta().isEmpty() ? world.resolve("region") : world.resolve(m.pasta()).resolve("region");
            if (Files.isDirectory(reg)) ativos.add(m);
        }

        Path maps = config.resolve("maps");
        Files.createDirectories(maps);
        try (Stream<Path> antigos = Files.list(maps)) {
            for (Path p : antigos.toList()) Files.delete(p);
        }

        // Marcadores por mapa: id do mapa -> conjunto -> marcadores (JSON pronto para o HOCON).
        Map<String, Map<String, Map<String, String>>> marcas = new LinkedHashMap<>();
        for (Mapa m : ativos) marcas.put(m.id(), new LinkedHashMap<>());
        String idOverworld = "overworld";

        // Vilas: os sinos que o pontos achou (so overworld).
        Map<String, String> vilas = new LinkedHashMap<>();
        Matcher mv = VILA.matcher(Files.readString(pontos, StandardCharsets.UTF_8));
        int nv = 0;
        while (mv.find()) {
            nv++;
            vilas.put("vila-" + nv, marcador("poi", mv.group(1), "64", mv.group(2), "Vila", "Sino da vila", true, "vila"));
        }
        if (marcas.containsKey(idOverworld)) marcas.get(idOverworld).put("vilas", vilas);

        // Nicks da whitelist (UUID -> nome), como o placar faz.
        Map<String, String> nicks = nicks(mundo.resolve("whitelist.json"));

        if (posicoes) {
            // Portais do Nether (o pontos --portais da pasta DIM-1).
            if (marcas.containsKey("nether") && Files.exists(pontosNether)) {
                Map<String, String> portais = new LinkedHashMap<>();
                Matcher mp = PORTAL.matcher(Files.readString(pontosNether, StandardCharsets.UTF_8));
                int np = 0;
                while (mp.find()) {
                    np++;
                    portais.put("portal-" + np, marcador("poi", mp.group(1), mp.group(2), mp.group(3), "Portal do Nether",
                        "Portal do Nether", true, "portal"));
                }
                marcas.get("nether").put("portais", portais);
            }

            // Waystones: a pasta de dados do mundo tem a lista de todas.
            Path wdat = world.resolve("data/waystones.dat");
            if (Files.exists(wdat)) {
                Map<String, Object> raiz = lerNbt(wdat);
                List<?> lista = (List<?>) ((Map<?, ?>) raiz.get("data")).get("Waystones");
                int n = 0;
                for (Object o : lista) {
                    Map<?, ?> w = (Map<?, ?>) o;
                    String mundoW = (String) w.get("World");
                    Mapa m = ativos.stream().filter(x -> x.dimensao().equals(mundoW)).findFirst().orElse(null);
                    if (m == null) continue;
                    int[] pos = (int[]) w.get("BlockPos");
                    String nome = w.get("NameV2") instanceof String s ? texto(s) : "";
                    String dono = w.get("OwnerUsername") instanceof String s ? s : "";
                    String rotulo = !nome.isEmpty() ? nome : (dono.isEmpty() ? "Waystone" : "Waystone de " + dono);
                    n++;
                    marcas.get(m.id()).computeIfAbsent("waystones", k -> new LinkedHashMap<>()).put(
                        "waystone-" + n, marcador("poi", "" + pos[0], "" + pos[1], "" + pos[2], rotulo,
                            "Origem: " + w.get("Origin") + (dono.isEmpty() ? "" : " | dono: " + dono), true, "waystone"));
                }
            }

            // Onde cada um saiu do jogo, com a cabeca (placar.json que o passo anterior gravou em _site/).
            Path placar = Path.of("_site/placar.json");
            if (Files.exists(placar)) {
                Matcher mj = JOGADOR.matcher(Files.readString(placar, StandardCharsets.UTF_8));
                while (mj.find()) {
                    String nick = mj.group(1), dim = mj.group(2);
                    Mapa m = ativos.stream().filter(x -> x.dimensao().equals(dim)).findFirst().orElse(null);
                    if (m == null || nick.isEmpty()) continue;
                    String mk = "{ type: \"poi\", position: { x: " + mj.group(3) + ", y: " + mj.group(4) + ", z: " + mj.group(5)
                        + " }, label: \"" + escapa(nick) + "\", detail: \"" + escapa(nick + ": saiu do jogo aqui") + "\", listed: true"
                        + ", icon: \"https://mc-heads.net/avatar/" + nick + "/32\", anchor: { x: 16, y: 16 } }";
                    marcas.get(m.id()).computeIfAbsent("jogadores", k -> new LinkedHashMap<>()).put("jogador-" + nick, mk);
                }
            }

            // Terrenos do Open Parties and Claims: uma marca por chunk reivindicado, com o dono.
            Path claims = world.resolve("data/openpartiesandclaims/player-claims");
            if (Files.isDirectory(claims)) {
                try (Stream<Path> arqs = Files.list(claims)) {
                    for (Path arq : arqs.sorted().toList()) {
                        Matcher u = UUID_ARQ.matcher(arq.getFileName().toString());
                        if (!u.matches()) continue;
                        Map<String, Object> raiz = lerNbt(arq);
                        String dono = nicks.getOrDefault(u.group(1), String.valueOf(raiz.getOrDefault("username", "?")));
                        Object dimensoes = raiz.get("dimensions");
                        if (!(dimensoes instanceof Map<?, ?> dm)) continue;
                        for (var e : dm.entrySet()) {
                            Mapa m = ativos.stream().filter(x -> x.dimensao().equals(e.getKey())).findFirst().orElse(null);
                            if (m == null) continue;
                            int n = 0;
                            for (Object c : (List<?>) ((Map<?, ?>) e.getValue()).get("claims")) {
                                for (Object p : (List<?>) ((Map<?, ?>) c).get("positions")) {
                                    Map<?, ?> pos = (Map<?, ?>) p;
                                    int x = (Integer) pos.get("x"), z = (Integer) pos.get("z");
                                    n++;
                                    String id = "terreno-" + u.group(1).substring(0, 8) + "-" + n;
                                    marcas.get(m.id()).computeIfAbsent("terrenos", k -> new LinkedHashMap<>())
                                        .put(id, terreno(x, z, dono));
                                }
                            }
                        }
                    }
                }
            }
        }

        StringBuilder log = new StringBuilder();
        for (Mapa m : ativos) {
            String blocoMarcas = conjuntos(marcas.get(m.id()));
            String texto = mapaConf(m, mundo, blocoMarcas);
            Files.writeString(maps.resolve(m.id() + ".conf"), texto, StandardCharsets.UTF_8);
            log.append(m.id()).append(' ');
        }
        System.out.println("mapas: " + log.toString().trim());
        for (Mapa m : ativos) {
            var conj = marcas.get(m.id());
            int total = 0;
            for (var c : conj.values()) total += c.size();
            System.out.println(m.id() + ": " + conj.keySet() + " " + total + " marcadores");
        }
    }

    static String mapaConf(Mapa m, Path mundo, String marcas) {
        // O BlueMap acha a pasta de cada dimensao pela chave (dimension): a pasta do mundo e sempre world/.
        String cor = m.nether() ? "#290000" : "#7dabff";
        String vazio = m.nether() ? "#150000" : "#000000";
        String luz = m.nether() ? "0.6" : "0.1";
        String cavernas = m.nether() ? "-10000" : "55";
        // O teto de bedrock do Nether (y 90 a 127) fica de fora, como no mapa antigo.
        String mascara = m.nether()
            ? "render-mask: [ { }, { subtract: true, min-y: 90, max-y: 127 } ]"
            : "render-mask: [ { } ]";
        // Barra invertida do Windows vira escape no HOCON.
        return """
            world: "%s"
            dimension: "%s"
            name: "%s"
            sorting: %d
            start-pos: { x: 0, z: 0 }
            sky-color: "%s"
            void-color: "%s"
            sky-light: 1
            ambient-light: %s
            remove-caves-below-y: %s
            cave-detection-ocean-floor: -5
            cave-detection-uses-block-light: false
            min-inhabited-time: 0
            %s
            render-edges: true
            edge-light-strength: 8
            # So a visao plana: a 3D (perspectiva e voo livre) faz o mapa passar de 1 GB, o limite do GitHub Pages.
            enable-perspective-view: false
            enable-flat-view: true
            enable-free-flight-view: false
            enable-hires: true
            storage: "file"
            ignore-missing-light-data: false
            marker-sets: %s
            """.formatted(mundo.resolve("world").toString().replace('\\', '/'), m.dimensao(), m.nome(), m.ordem(), cor, vazio,
                luz, cavernas, mascara, marcas);
    }

    // Um bloco HOCON com os conjuntos de marcadores do mapa (vazio = {}).
    static String conjuntos(Map<String, Map<String, String>> conjuntos) {
        if (conjuntos == null || conjuntos.isEmpty()) return "{}";
        StringBuilder sb = new StringBuilder("{\n");
        for (var c : conjuntos.entrySet()) {
            String rotulo = switch (c.getKey()) {
                case "vilas" -> "Vilas";
                case "waystones" -> "Waystones";
                case "portais" -> "Portais do Nether";
                case "jogadores" -> "Jogadores";
                default -> "Terrenos do OPAC";
            };
            sb.append("  \"").append(c.getKey()).append("\": {\n    label: \"").append(rotulo)
              .append("\"\n    toggleable: true\n    default-hidden: false\n    markers: {\n");
            for (var mk : c.getValue().entrySet()) {
                sb.append("      \"").append(mk.getKey()).append("\": ").append(mk.getValue()).append('\n');
            }
            sb.append("    }\n  }\n");
        }
        return sb.append("}").toString();
    }

    // icone: um dos svg de site/icones (32 px, ponta embaixo no meio). O mapa fica em /mapa/, os icones em /icones/.
    static String marcador(String tipo, String x, String y, String z, String rotulo, String detalhe, boolean lista, String icone) {
        return "{ type: \"" + tipo + "\", position: { x: " + x + ", y: " + y + ", z: " + z + " }, label: \""
            + escapa(rotulo) + "\", detail: \"" + escapa(detalhe) + "\", listed: " + lista
            + ", icon: \"../icones/" + icone + ".svg\", anchor: { x: 16, y: 16 } }";
    }

    // Um chunk de 16 x 16 blocos, desenhado no chao (y 64) com o nome do dono.
    static String terreno(int cx, int cz, String dono) {
        int x0 = cx * 16, z0 = cz * 16, x1 = x0 + 16, z1 = z0 + 16;
        String forma = "[ { x: " + x0 + ", z: " + z0 + " }, { x: " + x0 + ", z: " + z1 + " }, { x: " + x1
            + ", z: " + z1 + " }, { x: " + x1 + ", z: " + z0 + " } ]";
        return "{ type: \"shape\", shape: " + forma + ", shape-y: 64, label: \"Terreno de " + escapa(dono)
            + "\", detail: \"" + escapa("Dono: " + dono + " | 1 chunk (256 blocos)") + "\", line-color: { r: 255, g: 200, b: 0, a: 1.0 }, fill-color: { r: 255, g: 200, b: 0, a: 0.25 }, listed: true }";
    }

    static String escapa(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    // Nome do waystone: texto puro entre aspas ("" = sem nome) ou um componente JSON com "text".
    static String texto(String s) {
        if (s.length() >= 2 && s.startsWith("\"") && s.endsWith("\"")) s = s.substring(1, s.length() - 1);
        if (s.startsWith("{")) {
            Matcher m = NOME_JSON.matcher(s);
            return m.find() ? m.group(1) : "";
        }
        return s;
    }

    // whitelist.json: uuid -> nome (sem o hifen do UUID, como o placar).
    static Map<String, String> nicks(Path arq) throws IOException {
        Map<String, String> nomes = new LinkedHashMap<>();
        if (!Files.exists(arq)) return nomes;
        Matcher m = Pattern.compile("\\{[^{}]*\\}").matcher(Files.readString(arq));
        while (m.find()) {
            Matcher u = Pattern.compile("\"uuid\"\\s*:\\s*\"([^\"]+)\"").matcher(m.group());
            Matcher n = Pattern.compile("\"name\"\\s*:\\s*\"([^\"]+)\"").matcher(m.group());
            if (u.find() && n.find()) nomes.put(u.group(1), n.group(1));
        }
        return nomes;
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> lerNbt(Path arq) throws IOException {
        byte[] raw = Files.readAllBytes(arq);
        InputStream is = new ByteArrayInputStream(raw);
        if (raw.length > 2 && (raw[0] & 0xff) == 0x1f) is = new GZIPInputStream(is);
        try (DataInputStream in = new DataInputStream(new BufferedInputStream(is))) {
            in.readByte();
            in.readUTF();
            return (Map<String, Object>) ler(in, 10);
        }
    }

    static Object ler(DataInputStream in, int tipo) throws IOException {
        switch (tipo) {
            case 1: return in.readByte();
            case 2: return in.readShort();
            case 3: return in.readInt();
            case 4: return in.readLong();
            case 5: return in.readFloat();
            case 6: return in.readDouble();
            case 7: { byte[] b = new byte[in.readInt()]; in.readFully(b); return b; }
            case 8: return in.readUTF();
            case 9: {
                int t = in.readByte(), n = in.readInt();
                List<Object> l = new ArrayList<>();
                for (int i = 0; i < n; i++) l.add(ler(in, t));
                return l;
            }
            case 10: {
                Map<String, Object> m = new LinkedHashMap<>();
                for (int t = in.readByte(); t != 0; t = in.readByte()) m.put(in.readUTF(), ler(in, t));
                return m;
            }
            case 11: { int n = in.readInt(); int[] a = new int[n]; for (int i = 0; i < n; i++) a[i] = in.readInt(); return a; }
            case 12: { int n = in.readInt(); long[] a = new long[n]; for (int i = 0; i < n; i++) a[i] = in.readLong(); return a; }
            default: throw new IOException("tipo NBT " + tipo);
        }
    }
}
