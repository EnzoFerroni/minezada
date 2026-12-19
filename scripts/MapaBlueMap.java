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
static final Pattern ESTRUTURA = Pattern.compile("\\{\"id\":\"([^\"]+)\",\"x\":(-?\\d+),\"z\":(-?\\d+)\\}");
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
        String idOverworld = "overworld";

        // Vilas: os sinos que o pontos achou (so overworld).
        // Uma vila tem varios sinos: os que ficam a menos de 100 blocos viram um marcador so.
        Map<String, String> vilas = new LinkedHashMap<>();
        Matcher mv = VILA.matcher(Files.readString(pontos, StandardCharsets.UTF_8));
        List<int[]> sinos = new ArrayList<>();
        while (mv.find()) {
            int x = Integer.parseInt(mv.group(1)), z = Integer.parseInt(mv.group(2));
            if (sinos.stream().anyMatch(s -> Math.hypot(s[0] - x, s[1] - z) < 100)) continue;
            sinos.add(new int[] { x, z });
            vilas.put("vila-" + sinos.size(), marcador("poi", mv.group(1), "64", mv.group(2), "Vila", "Vila", true, "vila"));
        }
        if (marcas.containsKey(idOverworld)) marcas.get(idOverworld).put("vilas", vilas);

        // Estruturas que ja apareceram (sword estruturas), com nome e icone pela tabela TIPOS.
        Path pasta = pontos.getParent();
        for (Mapa m : ativos) {
            List<Estrutura> achadas = new ArrayList<>();
            Path arq = pasta.resolve(m.id() + "-estruturas.json");
            if (m.pasta().startsWith("dimensions/")) achadas = estruturas(world.resolve(m.pasta()).resolve("region"));
            else if (Files.exists(arq)) {
                Matcher me = ESTRUTURA.matcher(Files.readString(arq, StandardCharsets.UTF_8));
                while (me.find()) achadas.add(new Estrutura(me.group(1), Integer.parseInt(me.group(2)), Integer.parseInt(me.group(3)), false));
            }
            int n = 0;
            for (Estrutura e : achadas) {
                String[] t = tipo(e.id());
                if (t == null) continue;
                n++;
                String nome = t[0] + (e.vencido() ? " (já vencido)" : "");
                marcas.get(m.id()).computeIfAbsent(t[2], k -> new LinkedHashMap<>()).put("estrutura-" + n,
                    marcador("poi", "" + e.x(), "64", "" + e.z(), nome, nome, true, e.vencido() ? "bandeira" : t[1]));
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
            Path mortes = pasta.resolve("mortes.json");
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
            # So terreno com alguem por perto por 20 s (400 ticks): a pe conta, passagem rapida de veiculo nao. Com 1 tick o
            # mapa ia a 807 MB em 15/12/2026 e crescia 42 MB por hora de jogo. Mudou aqui: trocar a chave do cache na pagina.yml.
            min-inhabited-time: 400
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

    // Id, nome, icone e grupo: so o que alguem procuraria. O que nao casa fica de fora.
    static final String[][] TIPOS = {
        { "mowziesmobs:frostmaw", "Frostmaw", "espada", "chefes" },
        { "twilightforest:naga_courtyard", "Naga", "espada", "chefes" },
        { "twilightforest:lich_tower", "Lich", "espada", "chefes" },
        { "twilightforest:labyrinth", "Minoshroom", "espada", "chefes" },
        { "twilightforest:hydra_lair", "Hidra", "espada", "chefes" },
        { "twilightforest:knight_stronghold", "Cavaleiros fantasmas", "espada", "chefes" },
        { "twilightforest:dark_tower", "Ur-Ghast", "espada", "chefes" },
        { "twilightforest:yeti_cave", "Yeti alfa", "espada", "chefes" },
        { "twilightforest:aurora_palace", "Rainha da Neve", "espada", "chefes" },
        { "aether:bronze_dungeon", "Masmorra de bronze", "espada", "chefes" },
        { "aether:silver_dungeon", "Masmorra de prata", "espada", "chefes" },
        { "aether:gold_dungeon", "Masmorra de ouro", "espada", "chefes" },
        { "deep_aether:brass_dungeon", "Masmorra de latão", "espada", "chefes" },
        { "ad_astra:moon_dungeon", "Masmorra da Lua", "espada", "chefes" },
        { "twilightforest:troll_cave", "Caverna dos trolls", "torre", "lugares" },
        { "twilightforest:final_castle", "Castelo final", "torre", "lugares" },
        { "twilightforest:quest_grove", "Bosque do carneiro", "templo", "lugares" },
        { "aether_villages:olympic_citadel", "Cidadela do Aether", "vila", "lugares" },
        { "ad_astra:lunarian_village", "Vila lunar", "vila", "lugares" },
        { "ad_astra:lunar_tower", "Torre lunar", "torre", "lugares" },
        { "minecraft:fortress|:.*nether_fortress", "Fortaleza do Nether", "torre", "lugares" },
        { "minecraft:bastion_remnant", "Bastião", "torre", "lugares" },
        { "end_city", "Cidade do End", "torre", "lugares" },
        { "mansion", "Mansão", "torre", "lugares" },
        { "pillager_outpost", "Posto de saqueadores", "bandeira", "lugares" },
        { "desert_pyramid|desert_temple", "Templo do deserto", "templo", "lugares" },
        { "jungle_pyramid|jungle_temple", "Templo da selva", "templo", "lugares" },
        { "monument", "Monumento do oceano", "templo", "lugares" },
        { "swamp_hut|witch", "Cabana de bruxa", "torre", "lugares" },
    };

    // Nome, icone e grupo.
    static String[] tipo(String id) {
        for (String[] t : TIPOS) if (Pattern.compile(t[0]).matcher(id).find()) return new String[] { t[1], t[2], t[3] };
        return null;
    }

    record Estrutura(String id, int x, int z, boolean vencido) {}

    // Onde cada estrutura comeca, lido das regioes de uma dimensao de mod. O Twilight grava "conquered" quando o chefe cai.
    static List<Estrutura> estruturas(Path region) throws IOException {
        List<Estrutura> r = new ArrayList<>();
        try (Stream<Path> arqs = Files.list(region)) {
            for (Path arq : arqs.filter(p -> p.toString().endsWith(".mca")).sorted().toList()) {
                byte[] b = Files.readAllBytes(arq);
                for (int i = 0; i < 4096 && b.length >= 8192; i += 4) {
                    int o = ((b[i] & 255) << 16 | (b[i + 1] & 255) << 8 | b[i + 2] & 255) * 4096;
                    // So zlib (2), o padrao do jogo.
                    if (o == 0 || o + 5 > b.length || b[o + 4] != 2) continue;
                    int n = java.nio.ByteBuffer.wrap(b, o, 4).getInt() - 1;
                    if (n <= 0 || o + 5 + n > b.length) continue;
                    try (DataInputStream in = new DataInputStream(new BufferedInputStream(new InflaterInputStream(new ByteArrayInputStream(b, o + 5, n))))) {
                        in.readByte();
                        in.readUTF();
                        if (!(((Map<?, ?>) ler(in, 10)).get("structures") instanceof Map<?, ?> s) || !(s.get("starts") instanceof Map<?, ?> starts)) continue;
                        for (Object v : starts.values()) {
                            if (!(v instanceof Map<?, ?> e) || !(e.get("id") instanceof String id) || !(e.get("ChunkX") instanceof Integer x) || !(e.get("ChunkZ") instanceof Integer z)) continue;
                            r.add(new Estrutura(id, x * 16 + 8, z * 16 + 8, e.get("conquered") instanceof Byte c && c == 1));
                        }
                    } catch (IOException e) {
                        System.err.println("AVISO: chunk ilegivel em " + arq.getFileName() + ": " + e.getMessage());
                    }
                }
            }
        }
        return r;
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
