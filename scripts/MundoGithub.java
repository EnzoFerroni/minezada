import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileTime;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.zip.Deflater;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

// Sobe o mundo para o repositorio do mundo no GitHub, de onde a Action da pagina tira o mapa e o placar.
// O iniciar.sh e o iniciar.ps1 rodam com o Java do servidor, depois de atualizar o espelho (MundoDrive.java enviar):
//   java scripts/MundoGithub.java PASTA_DO_ESPELHO PASTA_DO_DRIVE
// segredos/github.txt na pasta do Drive: na primeira linha o token (fine-grained, Contents: read and write so no
// repositorio do mundo); numa segunda linha opcional, outro repositorio no lugar de EnzoFerroni/minezada-mundo.
// Sem segredos/github.txt nao faz nada. No release "mundo" ficam (data da mundo.lista, UTC):
//   mundo-DATA.zip              copia completa, uma por dia: mundo.lista e mundo/obj/ do espelho
//   mundo-DATA.lista            a mundo.lista dela, para o proximo envio saber o que ja foi
//   mundo-DATA-desde-BASE.zip   mundo.lista e so os obj/ que nao estao na completa BASE
//   mundo-DATA.parte2.zip ...   o resto dos obj/, quando nao cabe em um arquivo so (vale tambem para o pacote). As partes
//                               sobem antes do principal: sem ele, a copia nao existe para quem baixa
// Ficam os seis envios mais novos e o ultimo de cada um dos 7 dias mais novos, com as completas de que dependem. Tambem
// e a reserva do Drive: se o envio de um host para o Drive nao sobe (Drive cheio), o proximo host baixa daqui:
//   java scripts/MundoGithub.java --baixar PASTA_DO_DRIVE DESTINO DEPOIS_DE
// DESTINO so aparece se houver copia mais de 2 minutos mais nova que DEPOIS_DE (segundos desde 1970): uma pasta com
// mundo.lista e mundo/obj/, conferida pelo sha256, para o MundoDrive.java baixar. Copia de antes do zip
// (mundo-DATA.tar.gz ou .tar.zst): DESTINO e o proprio arquivo.
// Qualquer falha aqui so avisa.
public class MundoGithub {
    static final String REPO = "EnzoFerroni/minezada-mundo";
    static final String TAG = "mundo";
    static final int FICAM = 6, DIAS = 7;
    // O GitHub recusa arquivo de 2 GB em release: cada parte leva ate 1,5 GB antes de comprimir. MINEZADA_PARTE: so para o teste.
    static final long PARTE = Long.parseLong(System.getenv().getOrDefault("MINEZADA_PARTE", String.valueOf(1536L << 20)));
    static final DateTimeFormatter DATA = DateTimeFormatter.ofPattern("yyyyMMdd-HHmmss").withZone(ZoneOffset.UTC);
    static final HttpClient HTTP = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(15))
        .followRedirects(HttpClient.Redirect.NEVER).build();
    // MINEZADA_API: so para o teste, que troca o GitHub por um servidor falso.
    static final String API = System.getenv().getOrDefault("MINEZADA_API", "https://api.github.com");
    static String token;

    public static void main(String[] args) throws Exception {
        boolean baixar = args[0].equals("--baixar");
        Path arquivo = Path.of(args[baixar ? 2 : 0]), conf = Path.of(args[1]).resolve("segredos/github.txt");
        if (!Files.exists(conf)) return;
        List<String> linhas = new ArrayList<>();
        for (String l : Files.readAllLines(conf, StandardCharsets.UTF_8)) {
            l = l.replace("﻿", "").trim();
            if (!l.isEmpty()) linhas.add(l);
        }
        if (linhas.isEmpty()) falha("segredos/github.txt vazio.");
        token = linhas.get(0);
        String repo = linhas.size() > 1 ? linhas.get(1) : REPO;
        if (!repo.matches("[\\w.-]+/[\\w.-]+")) falha("repositorio invalido em segredos/github.txt: " + repo);

        if (baixar) { baixar(repo, arquivo, Long.parseLong(args[3])); return; }

        Path lista = arquivo.resolve("mundo.lista");
        if (!Files.exists(lista)) falha("sem mundo.lista em " + arquivo + ".");
        System.out.println("Enviando o mundo para o GitHub (" + repo + "), para o mapa e o placar da pagina...");
        Map<String, Object> rel = release(repo);
        // Data da lista, nao a do envio: e ela que o proximo host compara com a do Drive.
        Instant data = Files.getLastModifiedTime(lista).toInstant();
        String quando = DATA.format(data);
        List<Map<String, Object>> todos = assets(repo, rel);
        if (mundos(todos).stream().anyMatch(a -> nome(a).startsWith("mundo-" + quando))) {
            System.out.println("Esta copia do mundo ja esta no GitHub.");
            return;
        }
        byte[] l = Files.readAllBytes(lista);
        Map<String, Long> objs = objs(l), faltam = new LinkedHashMap<>(objs);
        String base = null;
        for (Map<String, Object> a : todos) {
            String n = nome(a);
            // Completa das ultimas 24 horas, com a lista dela.
            if (!n.matches("mundo-\\d{8}-\\d{6}\\.lista") || achar(todos, n.replace(".lista", ".zip")) == null) continue;
            Instant d = DATA.parse(n.substring(6, 21), Instant::from);
            if (d.isAfter(data) || d.isBefore(data.minus(Duration.ofDays(1)))) continue;
            if (base == null || n.substring(6, 21).compareTo(base) > 0) base = n.substring(6, 21);
        }
        // Sobra de um envio que a queda da maquina interrompeu.
        try (DirectoryStream<Path> sobras = Files.newDirectoryStream(arquivo, "github-*.tmp")) {
            for (Path p : sobras) {
                if (Files.getLastModifiedTime(p).toInstant().isBefore(Instant.now().minus(Duration.ofHours(1)))) Files.delete(p);
            }
        }
        Path tmp = Files.createTempFile(arquivo, "github-", ".tmp");
        tmp.toFile().deleteOnExit();
        if (base != null) {
            baixarAsset(repo, achar(todos, "mundo-" + base + ".lista"), tmp);
            faltam.keySet().removeAll(objs(Files.readAllBytes(tmp)).keySet());
            // Mudou mais da metade: outra completa sai quase pelo mesmo preco, e os proximos pacotes ficam pequenos.
            if (soma(faltam) > soma(objs) / 2) { base = null; faltam = objs; }
        }
        String nome = "mundo-" + quando + (base == null ? "" : "-desde-" + base) + ".zip";
        List<Map<String, Long>> partes = dividir(faltam);
        long enviados = 0;
        // Da ultima para a primeira: a principal (com a mundo.lista) so aparece com as outras ja no release.
        for (int i = partes.size(); i > 0; i--) {
            zipar(arquivo, i == 1 ? l : null, partes.get(i - 1), tmp);
            subir(rel, i == 1 ? nome : nome.replace(".zip", ".parte" + i + ".zip"), tmp);
            enviados += Files.size(tmp);
        }
        // Depois do zip: completa sem lista so deixa de servir de base.
        if (base == null) subir(rel, "mundo-" + quando + ".lista", HttpRequest.BodyPublishers.ofByteArray(l));

        limpar(repo, assets(repo, rel), data);
        System.out.println("Mundo no GitHub: " + nome + " (" + (enviados >> 20) + " MB, "
            + (base == null ? "copia completa" : "so o que mudou") + ").");
        avisarPagina(Path.of(args[1]).resolve("segredos/dispatch.txt"));
    }

    // Conteudos que a lista usa (nome em mundo/obj/) e o tamanho de cada um.
    static Map<String, Long> objs(byte[] lista) {
        Map<String, Long> m = new LinkedHashMap<>();
        for (String linha : new String(lista, StandardCharsets.UTF_8).split("\n")) {
            String[] c = linha.split(" ", 3);
            if (c.length == 2 && c[0].equals("pequenos")) m.put(c[1] + ".zip", 0L);
            // Os arquivos pequenos vao so dentro do zip deles.
            else if (c.length == 3 && c[2].matches(".*/(region|entities|poi)/[^/]+")) m.put(c[0], Long.parseLong(c[1]));
        }
        return m;
    }

    static long soma(Map<String, Long> m) { return m.values().stream().mapToLong(Long::longValue).sum(); }

    // Pelo menos uma parte, mesmo vazia: a principal leva a mundo.lista.
    static List<Map<String, Long>> dividir(Map<String, Long> objs) {
        List<Map<String, Long>> partes = new ArrayList<>(List.of(new LinkedHashMap<>()));
        long tamanho = 0;
        for (Map.Entry<String, Long> o : objs.entrySet()) {
            if (tamanho > 0 && tamanho + o.getValue() > PARTE) {
                partes.add(new LinkedHashMap<>());
                tamanho = 0;
            }
            partes.get(partes.size() - 1).put(o.getKey(), o.getValue());
            tamanho += o.getValue();
        }
        return partes;
    }

    static void zipar(Path espelho, byte[] lista, Map<String, Long> objs, Path destino) throws Exception {
        try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(destino))) {
            z.setLevel(Deflater.BEST_SPEED);  // as regioes ja sao comprimidas por dentro
            if (lista != null) {
                z.putNextEntry(new ZipEntry("mundo.lista"));
                z.write(lista);
            }
            for (String o : objs.keySet()) {
                z.putNextEntry(new ZipEntry("mundo/obj/" + o));
                // Conferido aqui: um arquivo estragado na completa estragaria todos os pacotes do dia.
                try (InputStream in = Files.newInputStream(espelho.resolve("mundo/obj").resolve(o))) {
                    if (!copiar(in, z).equals(o.substring(0, 64))) falha(o + " esta estragado no espelho.");
                }
            }
        } catch (NoSuchFileException e) {
            falha("o espelho mudou durante o envio (" + e.getMessage() + ").");
        }
    }

    // Copia e devolve o sha256 do que passou.
    static String copiar(InputStream in, OutputStream out) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        new DigestInputStream(in, md).transferTo(out);
        return HexFormat.of().formatHex(md.digest());
    }

    static void subir(Map<String, Object> rel, String nome, Path arquivo) throws Exception {
        subir(rel, nome, HttpRequest.BodyPublishers.ofFile(arquivo));
    }

    static void subir(Map<String, Object> rel, String nome, HttpRequest.BodyPublisher corpo) throws Exception {
        String upload = ((String) rel.get("upload_url")).replaceAll("\\{.*\\}$", "")
            + "?name=" + URLEncoder.encode(nome, StandardCharsets.UTF_8);
        HttpResponse<String> r = HTTP.send(pedido(upload).timeout(Duration.ofMinutes(15))
            .header("Content-Type", "application/octet-stream").POST(corpo).build(), HttpResponse.BodyHandlers.ofString());
        if (r.statusCode() != 201) falha("o GitHub recusou " + nome + " (HTTP " + r.statusCode() + "): " + curto(r.body()));
    }

    static void limpar(String repo, List<Map<String, Object>> todos, Instant data) throws Exception {
        List<Map<String, Object>> l = mundos(todos);
        Set<String> dias = new HashSet<>(), ficam = new HashSet<>();
        for (int i = 0; i < l.size(); i++) {
            String n = nome(l.get(i));
            // A lista vem do mais novo para o mais velho: o primeiro de cada dia e o ultimo daquele dia.
            boolean ultimoDoDia = dias.add(n.substring(6, 14)) && dias.size() <= DIAS;
            if (i >= FICAM && !ultimoDoDia) continue;
            ficam.add(n);
            String c = n.contains("-desde-") ? completa(n) : n;
            ficam.add(c);
            ficam.add(c.replace(".zip", ".lista"));
        }
        for (Map<String, Object> a : todos) {
            String n = nome(a);
            String principal = n.replaceFirst("\\.parte\\d+", "");
            if (ficam.contains(principal) || !principal.matches(MUNDO + "|mundo-\\d{8}-\\d{6}\\.lista")) continue;
            // Parte sem a principal: sobra de um envio que caiu, ou outro envio ainda no meio (espera uma hora).
            if (!n.equals(principal) && achar(todos, principal) == null
                && DATA.parse(n.substring(6, 21), Instant::from).isAfter(data.minus(Duration.ofHours(1)))) continue;
            HttpResponse<String> d = HTTP.send(pedido(API + "/repos/" + repo + "/releases/assets/" + num(a.get("id"))).DELETE().build(),
                HttpResponse.BodyHandlers.ofString());
            if (d.statusCode() != 204) System.out.println("AVISO: nao consegui apagar " + n + " (HTTP " + d.statusCode() + ").");
        }
    }

    static final String MUNDO = "mundo-\\d{8}-\\d{6}(\\.tar\\.gz|\\.tar\\.zst|(-desde-\\d{8}-\\d{6})?\\.zip)";

    static String nome(Map<String, Object> a) { return (String) a.get("name"); }

    // Completa de que o pacote depende.
    static String completa(String pacote) { return "mundo-" + pacote.substring(28, 43) + ".zip"; }

    static Map<String, Object> achar(List<Map<String, Object>> l, String nome) {
        for (Map<String, Object> a : l) if (nome(a).equals(nome)) return a;
        return null;
    }

    static List<Map<String, Object>> assets(String repo, Map<String, Object> rel) throws Exception {
        List<Map<String, Object>> l = new ArrayList<>();
        for (Object o : (List<?>) json(get(API + "/repos/" + repo + "/releases/" + num(rel.get("id")) + "/assets?per_page=100", 200).body())) {
            @SuppressWarnings("unchecked") Map<String, Object> a = (Map<String, Object>) o;
            // Envio que caiu no meio fica no release com outro estado.
            if ("uploaded".equals(a.getOrDefault("state", "uploaded"))) l.add(a);
        }
        return l;
    }

    // Copias do mundo que da para baixar, as mais novas primeiro: o nome tem a data.
    static List<Map<String, Object>> mundos(List<Map<String, Object>> todos) {
        List<Map<String, Object>> l = new ArrayList<>(todos);
        l.removeIf(a -> !nome(a).matches(MUNDO) || nome(a).contains("-desde-") && achar(todos, completa(nome(a))) == null);
        l.sort((a, b) -> nome(b).compareTo(nome(a)));
        return l;
    }

    static void baixar(String repo, Path destino, long depois) throws Exception {
        HttpResponse<String> r = get(API + "/repos/" + repo + "/releases/tags/" + TAG, -1);
        if (r.statusCode() == 404) return;
        if (r.statusCode() != 200) falha("o GitHub respondeu HTTP " + r.statusCode() + ".");
        @SuppressWarnings("unchecked") Map<String, Object> rel = (Map<String, Object>) json(r.body());
        List<Map<String, Object>> todos = assets(repo, rel), l = mundos(todos);
        // Host sem zstd (Mac sem o do Homebrew) nao abre .tar.zst: pula.
        if ("1".equals(System.getenv("MUNDO_SO_GZ"))) l.removeIf(a -> nome(a).endsWith(".zst"));
        if (l.isEmpty()) return;
        String nome = nome(l.get(0));
        Instant data = DATA.parse(nome.substring(6, 21), Instant::from);
        if (data.getEpochSecond() <= depois + 120) return;
        System.out.println("O GitHub tem um mundo mais novo que o do Drive (" + nome + "). Baixando...");
        if (!nome.endsWith(".zip")) {
            baixarAsset(repo, l.get(0), destino);
            Files.setLastModifiedTime(destino, FileTime.from(data));
            return;
        }
        Path zip = Path.of(destino + ".zip"), lista = destino.resolve("mundo.lista"), obj = destino.resolve("mundo/obj");
        Files.createDirectories(obj);
        // O pacote primeiro: a lista dele diz o que falta tirar da completa.
        Map<String, Long> faltam = null;
        List<String> zips = new ArrayList<>();
        byte[] itens = null;
        for (String n : nome.contains("-desde-") ? List.of(nome, completa(nome)) : List.of(nome)) {
            zips.add(n);
            String parte = n.replace(".zip", ".parte");
            for (Map<String, Object> a : todos) if (nome(a).startsWith(parte)) zips.add(nome(a));
        }
        for (String n : zips) {
            baixarAsset(repo, achar(todos, n), zip);
            try (ZipFile z = new ZipFile(zip.toFile())) {
                if (faltam == null) {
                    itens = z.getInputStream(z.getEntry("mundo.lista")).readAllBytes();
                    faltam = objs(itens);
                }
                for (String o : List.copyOf(faltam.keySet())) {
                    ZipEntry e = o.matches("[0-9a-f]{64}(\\.zip)?") ? z.getEntry("mundo/obj/" + o) : null;
                    if (e == null) continue;
                    try (InputStream in = z.getInputStream(e); OutputStream out = Files.newOutputStream(obj.resolve(o))) {
                        if (copiar(in, out).equals(o.substring(0, 64))) faltam.remove(o);
                    }
                }
            } catch (IOException e) {
                falha(n + " nao abriu (" + e.getMessage() + ").");
            } finally {
                Files.deleteIfExists(zip);
            }
        }
        if (!faltam.isEmpty()) falha("a copia " + nome + " veio incompleta (" + faltam.size() + " arquivos, " + faltam.keySet().iterator().next() + ").");
        // Por ultimo: sem a lista, o iniciar nao ve uma copia aqui (download que caiu, zip que nao abre, arquivo faltando).
        Files.write(lista, itens);
        Files.setLastModifiedTime(lista, FileTime.from(data));
    }

    static void baixarAsset(String repo, Map<String, Object> a, Path destino) throws Exception {
        Path parte = Path.of(destino + ".parte");
        HttpResponse<Path> d = HTTP.send(pedido(API + "/repos/" + repo + "/releases/assets/" + num(a.get("id")))
            .setHeader("Accept", "application/octet-stream").timeout(Duration.ofMinutes(30)).build(), HttpResponse.BodyHandlers.ofFile(parte));
        // O GitHub manda para outro endereco, que recusa o token: segue sem ele.
        if (d.statusCode() == 302) d = HTTP.send(HttpRequest.newBuilder(URI.create(d.headers().firstValue("location").orElseThrow()))
            .timeout(Duration.ofMinutes(30)).build(), HttpResponse.BodyHandlers.ofFile(parte));
        if (d.statusCode() != 200 || Files.size(parte) != ((Number) a.get("size")).longValue()) {
            Files.deleteIfExists(parte);
            falha("o download de " + nome(a) + " falhou (HTTP " + d.statusCode() + ").");
        }
        Files.move(parte, destino, StandardCopyOption.REPLACE_EXISTING);
    }

    // Pede a Action da pagina agora (o cron dela o GitHub atrasa por horas). Usa o segredos/dispatch.txt do selo, porque o token
    // daqui nao enxerga as Actions do repositorio do pack. Sem segredos/dispatch.txt ou com qualquer falha, a pagina so
    // atualiza no proximo horario do GitHub.
    static void avisarPagina(Path conf) {
        try {
            if (!Files.exists(conf)) { System.out.println("A pagina atualiza no proximo horario do GitHub (sem segredos/dispatch.txt)."); return; }
            List<String> l = new ArrayList<>();
            for (String s : Files.readAllLines(conf, StandardCharsets.UTF_8)) if (!(s = s.replace("﻿", "").trim()).isEmpty()) l.add(s);
            String repo = l.size() > 1 ? l.get(1) : "EnzoFerroni/minezada";
            if (l.isEmpty() || !repo.matches("[\\w.-]+/[\\w.-]+")) return;
            HttpResponse<String> r = HTTP.send(HttpRequest.newBuilder(URI.create(API + "/repos/" + repo + "/actions/workflows/pagina.yml/dispatches"))
                .timeout(Duration.ofSeconds(20)).header("Authorization", "Bearer " + l.get(0))
                .header("Accept", "application/vnd.github+json").header("X-GitHub-Api-Version", "2022-11-28")
                .POST(HttpRequest.BodyPublishers.ofString("{\"ref\":\"main\"}")).build(), HttpResponse.BodyHandlers.ofString());
            System.out.println(r.statusCode() == 204 ? "Pagina avisada: atualiza em poucos minutos."
                : "AVISO: o GitHub recusou o aviso da pagina (HTTP " + r.statusCode() + "); ela atualiza no proximo horario.");
        } catch (Exception e) {
            System.out.println("AVISO: nao consegui avisar a pagina (" + e.getClass().getSimpleName() + ").");
        }
    }

    // O release "mundo"; na primeira vez, cria (o repositorio precisa de um commit, por exemplo um README).
    static Map<String, Object> release(String repo) throws Exception {
        HttpResponse<String> r = get(API + "/repos/" + repo + "/releases/tags/" + TAG, -1);
        if (r.statusCode() == 404) {
            String corpo = "{\"tag_name\":\"" + TAG + "\",\"name\":\"Mundo\",\"body\":\"O mundo da Minezada, enviado pelo iniciar (scripts/MundoGithub.java).\"}";
            r = HTTP.send(pedido(API + "/repos/" + repo + "/releases").header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(corpo)).build(), HttpResponse.BodyHandlers.ofString());
            if (r.statusCode() == 404) falha("repositorio " + repo + " nao encontrado, ou o token nao tem acesso a ele.");
            if (r.statusCode() == 422) falha("o repositorio " + repo + " esta vazio: crie ele com um README.");
            if (r.statusCode() != 201) falha("nao consegui criar o release (HTTP " + r.statusCode() + "): " + curto(r.body()));
        } else if (r.statusCode() != 200) {
            falha(r.statusCode() == 401 ? "o token de segredos/github.txt nao vale mais (expirou ou foi apagado)."
                : "o GitHub respondeu HTTP " + r.statusCode() + ": " + curto(r.body()));
        }
        @SuppressWarnings("unchecked") Map<String, Object> m = (Map<String, Object>) json(r.body());
        return m;
    }

    static HttpRequest.Builder pedido(String url) {
        return HttpRequest.newBuilder(URI.create(url)).timeout(Duration.ofSeconds(30))
            .header("Authorization", "Bearer " + token)
            .header("Accept", "application/vnd.github+json")
            .header("X-GitHub-Api-Version", "2022-11-28");
    }

    static HttpResponse<String> get(String url, int espera) throws Exception {
        HttpResponse<String> r = HTTP.send(pedido(url).GET().build(), HttpResponse.BodyHandlers.ofString());
        if (espera > 0 && r.statusCode() != espera) falha("o GitHub respondeu HTTP " + r.statusCode() + ": " + curto(r.body()));
        return r;
    }

    static String num(Object o) { return String.valueOf(((Number) o).longValue()); }
    static String curto(String s) { return s.length() > 200 ? s.substring(0, 200) + "..." : s; }

    static void falha(String msg) {
        System.out.println("AVISO: copia do mundo no GitHub falhou: " + msg);
        System.exit(1);
    }

    // JSON da API: objetos viram Map, listas List, numeros Double. So o necessario para ler o que o GitHub manda.
    static int at;
    static Object json(String s) { at = 0; Object v = valor(s); return v; }

    static Object valor(String s) {
        espaco(s);
        char c = s.charAt(at);
        if (c == '{') {
            Map<String, Object> m = new LinkedHashMap<>();
            at++;
            espaco(s);
            if (s.charAt(at) == '}') { at++; return m; }
            while (true) {
                espaco(s);
                String k = texto(s);
                espaco(s);
                at++; // ':'
                m.put(k, valor(s));
                espaco(s);
                if (s.charAt(at++) == '}') return m;
            }
        }
        if (c == '[') {
            List<Object> l = new ArrayList<>();
            at++;
            espaco(s);
            if (s.charAt(at) == ']') { at++; return l; }
            while (true) {
                l.add(valor(s));
                espaco(s);
                if (s.charAt(at++) == ']') return l;
            }
        }
        if (c == '"') return texto(s);
        if (s.startsWith("true", at)) { at += 4; return true; }
        if (s.startsWith("false", at)) { at += 5; return false; }
        if (s.startsWith("null", at)) { at += 4; return null; }
        int ini = at;
        while (at < s.length() && "+-0123456789.eE".indexOf(s.charAt(at)) >= 0) at++;
        return Double.parseDouble(s.substring(ini, at));
    }

    static String texto(String s) {
        StringBuilder b = new StringBuilder();
        at++; // '"'
        while (true) {
            char c = s.charAt(at++);
            if (c == '"') return b.toString();
            if (c != '\\') { b.append(c); continue; }
            char e = s.charAt(at++);
            switch (e) {
                case 'n' -> b.append('\n');
                case 't' -> b.append('\t');
                case 'r' -> b.append('\r');
                case 'b' -> b.append('\b');
                case 'f' -> b.append('\f');
                case 'u' -> { b.append((char) Integer.parseInt(s.substring(at, at + 4), 16)); at += 4; }
                default -> b.append(e);
            }
        }
    }

    static void espaco(String s) { while (at < s.length() && Character.isWhitespace(s.charAt(at))) at++; }
}
