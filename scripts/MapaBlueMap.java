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
import java.util.zip.InflaterInputStream;

// Gera a config do BlueMap (um mapa por dimensao com regiao) e os marcadores estaticos.
// java scripts/MapaBlueMap.java <pasta do mundo> <config do BlueMap> <pontos da Superficie> <pontos do Nether> [--posicoes]
// A pasta do mundo tem world/ e whitelist.json (como o mundo.tar.gz). Vilas e portais vem do pontos (sword).
// Waystones, mortes e portais mostram a base de cada um: so com --posicoes (MOSTRAR_POSICOES = sim).
public class MapaBlueMap {
    // Nick (so letras, numeros e _) e onde saiu, de cada jogador do placar.json.
    static final Pattern JOGADOR = Pattern.compile("\\{\"nick\":\"([A-Za-z0-9_]{1,16})\"[^{]*?(?:\\{[^}]*\\}[^{]*?)*?\"saiu\":\\{\"dimensao\":\"([a-z0-9_.:/-]+)\"[^}]*?\"x\":(-?\\d+),\"y\":(-?\\d+),\"z\":(-?\\d+)");
    static final Pattern BICHO = Pattern.compile("\\{\"tipo\":\"([^\"]+)\",\"nome\":\"((?:[^\"\\\\]|\\\\.)*)\",\"dono\":\"([^\"]*)\",\"dimensao\":\"([^\"]+)\",\"x\":(-?\\d+),\"y\":(-?\\d+),\"z\":(-?\\d+)");
    static final Pattern MORTE = Pattern.compile("\\{\"nick\":\"([^\"]*)\",\"dimensao\":\"([^\"]+)\",\"x\":(-?[\\d.]+),\"y\":(-?[\\d.]+),\"z\":(-?[\\d.]+),\"quando_ms\":(\\d+)");
        static final Pattern VILA = Pattern.compile("\\{\"x\":(-?\\d+),\"z\":(-?\\d+)\\}");
    static final Pattern PORTAL = Pattern.compile("\\{\"x\":(-?\\d+),\"y\":(-?\\d+),\"z\":(-?\\d+)\\}");
    static final Pattern NOME_JSON = Pattern.compile("\"text\"\\s*:\\s*\"([^\"]*)\"");

    // Nome das dimensoes dos mods nos botoes do mapa; fora daqui aparece o id sem o mod.
    static final Map<String, String> NOMES = Map.ofEntries(
        Map.entry("aether:the_aether", "Aether"),
        Map.entry("twilightforest:twilight_forest", "Twilight Forest"),
        Map.entry("undergarden:undergarden", "Undergarden"),
        Map.entry("deeperdarker:otherside", "Otherside"),
        Map.entry("ad_astra:earth_orbit", "Órbita da Terra"),
        Map.entry("ad_astra:moon", "Lua"),
        Map.entry("ad_astra:moon_orbit", "Órbita da Lua"),
        Map.entry("ad_astra:mars", "Marte"),
        Map.entry("ad_astra:mars_orbit", "Órbita de Marte"),
        Map.entry("ad_astra:venus", "Vênus"),
        Map.entry("ad_astra:venus_orbit", "Órbita de Vênus"),
        Map.entry("ad_astra:mercury", "Mercúrio"),
        Map.entry("ad_astra:mercury_orbit", "Órbita de Mercúrio"),
        Map.entry("ad_astra:glacio", "Glacio"),
        Map.entry("ad_astra:glacio_orbit", "Órbita de Glacio"));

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
                            // Mundos de teste que alguns mods criam (minecraft:server_faucet_test_level).
                            if (ns.equals("minecraft")) continue;
                            mapas.add(new Mapa("dim-" + ns + "-" + nome, "dimensions/" + ns + "/" + nome,
                                ns + ":" + nome, NOMES.getOrDefault(ns + ":" + nome, nome.replace('_', ' ')), 300, false));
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

        // Chefes do Twilight, so onde alguem ja chegou perto.
        Map<String, String> nicks = nicks(mundo.resolve("whitelist.json"));
        for (Mapa m : ativos) {
            if (!m.dimensao().equals("twilightforest:twilight_forest")) continue;
            int n = 0;
            for (Chefe c : chefes(world.resolve(m.pasta()).resolve("region"))) {
                String nome = c.nome() + (c.vencido() ? " (já vencido)" : "");
                marcas.get(m.id()).computeIfAbsent("chefes", k -> new LinkedHashMap<>()).put("chefe-" + ++n,
                    marcador("poi", "" + c.x(), "64", "" + c.z(), nome, nome, true, c.vencido() ? "bandeira" : "espada"));
            }
        }

        // Lugares descobertos: onde alguem ja abriu um bau de estrutura (o Lootr guarda o bau, o lugar e quem abriu).
        List<Lugar> lugares = lugares(world.resolve("data/lootr"));
        for (Lugar l : lugares) {
            Mapa m = ativos.stream().filter(x -> x.dimensao().equals(l.dimensao)).findFirst().orElse(null);
            if (m == null) continue;
            String[] t = LUGARES[l.tipo];
            var grupo = marcas.get(m.id()).computeIfAbsent(l.vila() ? "vilas" : "lugares", k -> new LinkedHashMap<>());
            String quem = String.join(", ", l.quem.stream().map(nicks::get).filter(java.util.Objects::nonNull).toList());
            grupo.put("lugar-" + (grupo.size() + 1), marcador("poi", "" + l.x, "" + l.y, "" + l.z, t[1],
                t[1] + (quem.isEmpty() ? "" : ". Já passou aqui: " + quem), true, t[2]));
        }

        // Vilas em que ninguem abriu bau: os sinos que o pontos achou (so overworld), onde alguem ja chegou perto.
        if (marcas.containsKey("overworld")) {
            Map<String, String> vilas = marcas.get("overworld").computeIfAbsent("vilas", k -> new LinkedHashMap<>());
            List<int[]> perto = new ArrayList<>();
            for (Lugar l : lugares) if (l.vila() && l.dimensao.equals("minecraft:overworld")) perto.add(new int[] { l.x, l.z });
            Matcher mv = VILA.matcher(Files.readString(pontos, StandardCharsets.UTF_8));
            while (mv.find()) {
                int x = Integer.parseInt(mv.group(1)), z = Integer.parseInt(mv.group(2));
                if (perto.stream().anyMatch(s -> Math.hypot(s[0] - x, s[1] - z) < 150) || !explorado(world.resolve("region"), x, z)) continue;
                perto.add(new int[] { x, z });
                vilas.put("sino-" + perto.size(), marcador("poi", "" + x, "64", "" + z, "Vila", "Vila", true, "vila"));
            }
        }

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
                    // Sem nome e sem dono ninguem usa: ficam de fora, sao a maioria e lotam o mapa.
                    if (nome.isEmpty() && dono.isEmpty()) continue;
                    // O das vilas ja nasce com nome: sem dono, so vale onde alguem chegou perto.
                    if (dono.isEmpty() && !explorado(world.resolve(m.pasta()).resolve("region"), pos[0], pos[2])) continue;
                    String rotulo = !nome.isEmpty() ? nome : (dono.isEmpty() ? "Waystone" : "Waystone de " + dono);
                    n++;
                    marcas.get(m.id()).computeIfAbsent("waystones", k -> new LinkedHashMap<>()).put(
                        "waystone-" + n, marcador("poi", "" + pos[0], "" + pos[1], "" + pos[2], rotulo,
                            rotulo + (dono.isEmpty() ? "" : " | dono: " + dono), true, "waystone"));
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

            // Bichos domesticados (bichos.json da pagina), com o dono.
            Path bichos = Path.of("_site/bichos.json");
            if (Files.exists(bichos)) {
                Matcher mb = BICHO.matcher(Files.readString(bichos, StandardCharsets.UTF_8));
                int n = 0;
                while (mb.find()) {
                    String dim = mb.group(4);
                    Mapa m = ativos.stream().filter(x -> x.dimensao().equals(dim)).findFirst().orElse(null);
                    if (m == null) continue;
                    n++;
                    String especie = especie(mb.group(1)), nome = nomeDoBicho(mb.group(2));
                    String rotulo = (nome.isEmpty() ? especie : nome + " (" + especie + ")") + " de " + mb.group(3);
                    marcas.get(m.id()).computeIfAbsent("bichos", k -> new LinkedHashMap<>()).put("bicho-" + n,
                        marcador("poi", mb.group(5), mb.group(6), mb.group(7), rotulo, rotulo, true, "pata"));
                }
            }

            // Onde cada um morreu (sword mortes, do mod Corpse).
            Path mortes = pontos.getParent().resolve("mortes.json");
            if (Files.exists(mortes)) {
                Matcher mm = MORTE.matcher(Files.readString(mortes, StandardCharsets.UTF_8));
                int n = 0;
                while (mm.find()) {
                    String dim = mm.group(2);
                    Mapa m = ativos.stream().filter(x -> x.dimensao().equals(dim)).findFirst().orElse(null);
                    if (m == null) continue;
                    // So as da ultima semana: servem para achar o corpo, e todas juntas lotam o mapa.
                    if (Long.parseLong(mm.group(6)) < System.currentTimeMillis() - 7 * 86400000L) continue;
                    n++;
                    String quando = java.time.Instant.ofEpochMilli(Long.parseLong(mm.group(6)))
                        .atZone(java.time.ZoneId.of("America/Sao_Paulo")).format(java.time.format.DateTimeFormatter.ofPattern("dd/MM HH:mm"));
                    marcas.get(m.id()).computeIfAbsent("mortes", k -> new LinkedHashMap<>()).put("morte-" + n,
                        marcador("poi", mm.group(3), mm.group(4), mm.group(5), "Morte de " + mm.group(1),
                            mm.group(1) + " morreu aqui em " + quando, true, "caveira"));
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
        // No Nether corta tudo de y 90 para cima: o teto de bedrock do pack fica em y 176 a 191, nao em 127 como no jogo normal.
        String mascara = m.nether()
            ? "render-mask: [ { }, { subtract: true, min-y: 90 } ]"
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
            # So terreno com alguem por perto por 1 min (1200 ticks): a pe conta, passagem rapida de veiculo nao. Com 1 tick o
            # mapa ia a 807 MB em 15/12/2026 e crescia 42 MB por hora de jogo. Mudou aqui: trocar a chave do cache na pagina.yml.
            min-inhabited-time: %d
            %s
            render-edges: true
            edge-light-strength: 8
            # So a visao plana: com perspectiva e voo livre o mapa foi de 258 MB a 1,15 GB (medido em 09/12/2026),
            # acima do limite de 1 GB do GitHub Pages.
            enable-perspective-view: false
            enable-flat-view: true
            enable-free-flight-view: false
            enable-hires: true
            storage: "file"
            ignore-missing-light-data: false
            marker-sets: %s
            """.formatted(mundo.resolve("world").toString().replace('\\', '/'), m.dimensao(), m.nome(), m.ordem(), cor, vazio,
                luz, cavernas, TEMPO_MINIMO, mascara, marcas);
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
                case "chefes" -> "Chefes";
                case "bichos" -> "Animais";
                case "mortes" -> "Mortes";
                default -> "Lugares";
            };
            sb.append("  \"").append(c.getKey()).append("\": {\n    label: \"").append(rotulo)
              .append("\"\n    toggleable: true\n    default-hidden: ").append(ESCONDIDOS.contains(c.getKey()))
              .append("\n    markers: {\n");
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
            + ", icon: \"../icones/mapa/" + icone + ".png\", anchor: { x: 24, y: 24 } }";
    }

    // Grupos que comecam desligados (a pagina tem botoes para ligar).
    static final java.util.Set<String> ESCONDIDOS = java.util.Set.of("vilas", "lugares", "bichos", "mortes");

    // Tabela de loot do bau, nome do lugar e icone. A primeira regra que casa vale; o que nao casa fica de fora.
    static final String[][] LUGARES = {
        { "ancient_city", "Cidade ancestral", "caveira" },
        { "trial_chambers", "Câmara de provação", "espada" },
        { "stronghold", "Fortaleza do End", "portal" },
        { "mansion|manor", "Mansão", "torre" },
        { "aether.*dungeon", "Masmorra do Aether", "espada" },
        { "labyrinth|hedge_maze|troll_vault|troll_garden|dark_tower|aurora_palace|lich_tower", "Masmorra do Twilight", "espada" },
        { "shipwreck|/ship|pirate_ship|airship|galley|heavenly_conqueror|heavenly_rider|blimp|nether_port", "Navio", "navio" },
        { "mineshaft|mining_complex|scorched_mines|miner_outpost", "Mina", "picareta" },
        { "village|ribbits|dark_forest_settlement|olympic_citadel", "Vila", "vila" },
        { "pyramid|temple|oceanmonument|ocean_monument|fortresses/jungle|sanctuary|monastery|cathedral|umvuthana_grove|shrine/combat|jungle_ruin", "Templo", "templo" },
        { "bastion|piglin_outstation|incendium:pipeline", "Bastião", "torre" },
        { "nether_bridge|nether_fortress|betterfortresses|mega_fortress|barrels/citadel|incendium:sanctum|incendium:reactor|blackstone_castle|cities/nether", "Fortaleza do Nether", "torre" },
        { "tower|lighthouse", "Torre", "torre" },
        { "pillager|illager|outpost|illusioner|iceologer", "Saqueadores", "bandeira" },
        { "dungeon|mechanical_nest|bunker|crypt|mausoleum|small_arena|maze_camp", "Masmorra", "espada" },
    };

    static class Lugar {
        final String dimensao;
        final int tipo, x, y, z;
        final java.util.Set<String> quem = new java.util.TreeSet<>();
        boolean vila() { return LUGARES[tipo][1].equals("Vila"); }
        Lugar(String dimensao, int tipo, int[] p) { this.dimensao = dimensao; this.tipo = tipo; x = p[0]; y = p[1]; z = p[2]; }
    }

    // Os baus do mesmo tipo a menos de 150 blocos viram um lugar so.
    static List<Lugar> lugares(Path lootr) throws IOException {
        List<Lugar> r = new ArrayList<>();
        if (!Files.isDirectory(lootr)) return r;
        List<Path> arqs;
        try (Stream<Path> s = Files.walk(lootr)) { arqs = s.filter(p -> p.toString().endsWith(".dat")).sorted().toList(); }
        for (Path arq : arqs) {
            if (!(lerNbt(arq).get("data") instanceof Map<?, ?> d) || !(d.get("position") instanceof int[] p) || p.length != 3
                || !(d.get("dimension") instanceof String dim) || !(d.get("table") instanceof String tabela)
                || !(d.get("actualOpeners") instanceof List<?> abriu) || abriu.isEmpty()) continue;
            int t = 0;
            while (t < LUGARES.length && !Pattern.compile(LUGARES[t][0]).matcher(tabela).find()) t++;
            if (t == LUGARES.length) continue;
            int tipo = t;
            Lugar l = r.stream().filter(x -> x.tipo == tipo && x.dimensao.equals(dim) && Math.hypot(x.x - p[0], x.z - p[2]) < 150).findFirst().orElse(null);
            if (l == null) r.add(l = new Lugar(dim, tipo, p));
            for (Object o : abriu) if (o instanceof int[] u && u.length == 4)
                l.quem.add(new java.util.UUID((long) u[0] << 32 | u[1] & 0xffffffffL, (long) u[2] << 32 | u[3] & 0xffffffffL).toString());
        }
        return r;
    }

    static final Map<String, String> CHEFES = Map.of("naga_courtyard", "Naga", "lich_tower", "Lich", "labyrinth", "Minoshroom", "hydra_lair", "Hidra",
        "knight_stronghold", "Cavaleiros fantasmas", "dark_tower", "Ur-Ghast", "yeti_cave", "Yeti alfa", "aurora_palace", "Rainha da Neve");

    record Chefe(String nome, int x, int z, boolean vencido) {}

    // O Twilight grava "conquered" na estrutura quando o chefe dela cai.
    static List<Chefe> chefes(Path region) throws IOException {
        List<Chefe> r = new ArrayList<>();
        try (Stream<Path> arqs = Files.list(region)) {
            for (Path arq : arqs.filter(p -> p.toString().endsWith(".mca")).sorted().toList()) {
                byte[] b = Files.readAllBytes(arq);
                for (int i = 0; i < 1024; i++) {
                    Map<?, ?> c = chunk(b, i);
                    if (c == null || !(c.get("structures") instanceof Map<?, ?> s) || !(s.get("starts") instanceof Map<?, ?> starts)) continue;
                    for (Object v : starts.values()) {
                        if (!(v instanceof Map<?, ?> e) || !(e.get("id") instanceof String id) || !(e.get("ChunkX") instanceof Integer x) || !(e.get("ChunkZ") instanceof Integer z)) continue;
                        String nome = CHEFES.get(id.replace("twilightforest:", ""));
                        boolean vencido = e.get("conquered") instanceof Byte q && q == 1;
                        if (nome != null && (vencido || explorado(c))) r.add(new Chefe(nome, x * 16 + 8, z * 16 + 8, vencido));
                    }
                }
            }
        }
        return r;
    }

    // Mesma regra do desenho do mapa: alguem ficou por perto pelo menos TEMPO_MINIMO ticks.
    static final int TEMPO_MINIMO = 1200;

    static boolean explorado(Map<?, ?> chunk) { return chunk != null && chunk.get("InhabitedTime") instanceof Long t && t >= TEMPO_MINIMO; }

    static boolean explorado(Path region, int x, int z) throws IOException {
        int cx = x >> 4, cz = z >> 4;
        Path arq = region.resolve("r." + (cx >> 5) + "." + (cz >> 5) + ".mca");
        return Files.exists(arq) && explorado(chunk(Files.readAllBytes(arq), (cx & 31) + (cz & 31) * 32));
    }

    // O chunk i (0 a 1023) de uma regiao .mca, ou null se nao existe ou nao da para ler. So zlib (2), o padrao do jogo.
    static Map<?, ?> chunk(byte[] b, int i) {
        if (b.length < 8192) return null;
        int o = ((b[i * 4] & 255) << 16 | (b[i * 4 + 1] & 255) << 8 | b[i * 4 + 2] & 255) * 4096;
        if (o == 0 || o + 5 > b.length || b[o + 4] != 2) return null;
        int n = java.nio.ByteBuffer.wrap(b, o, 4).getInt() - 1;
        if (n <= 0 || o + 5 + n > b.length) return null;
        try (DataInputStream in = new DataInputStream(new BufferedInputStream(new InflaterInputStream(new ByteArrayInputStream(b, o + 5, n))))) {
            in.readByte();
            in.readUTF();
            return (Map<?, ?>) ler(in, 10);
        } catch (IOException e) {
            System.err.println("AVISO: chunk ilegivel: " + e.getMessage());
            return null;
        }
    }

    static final Map<String, String> ESPECIES = Map.ofEntries(
        Map.entry("minecraft:wolf", "lobo"), Map.entry("minecraft:cat", "gato"), Map.entry("minecraft:parrot", "papagaio"),
        Map.entry("minecraft:horse", "cavalo"), Map.entry("minecraft:donkey", "burro"), Map.entry("minecraft:mule", "mula"),
        Map.entry("minecraft:llama", "lhama"), Map.entry("minecraft:trader_llama", "lhama"), Map.entry("minecraft:camel", "camelo"),
        Map.entry("minecraft:skeleton_horse", "cavalo esqueleto"), Map.entry("minecraft:zombie_horse", "cavalo zumbi"),
        Map.entry("adorablehamsterpets:hamster", "hamster"));

    static String especie(String t) {
        return ESPECIES.getOrDefault(t, t.substring(t.indexOf(':') + 1).replace('_', ' '));
    }

    // O CustomName vem em JSON escapado dentro do JSON: \"Rex\" ou {\"text\":\"Rex\"}.
    static String nomeDoBicho(String n) {
        Matcher m = Pattern.compile("(?:\\\\\"text\\\\\":)?\\\\\"([^\\\\\"]*)\\\\\"").matcher(n);
        return m.find() ? m.group(1) : "";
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

    // Usado pelo Colecoes. whitelist.json: uuid -> nome (sem o hifen do UUID, como o placar).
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
