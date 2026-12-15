import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileTime;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

// Sobe o mundo para o repositorio do mundo no GitHub, de onde a Action da pagina tira o mapa e o placar.
// O iniciar.sh e o iniciar.ps1 rodam depois de enviar o mundo para o Drive, com o Java do servidor:
//   java scripts/MundoGithub.java MUNDO.TAR.GZ PASTA_DO_DRIVE
// segredos/github.txt na pasta do Drive: na primeira linha o token (fine-grained, Contents: read and write so no
// repositorio do mundo); numa segunda linha opcional, outro repositorio no lugar de EnzoFerroni/minezada-mundo.
// Sem segredos/github.txt nao faz nada. Cada envio vira um arquivo mundo-AAAAMMDD-HHMMSS.tar.gz ou .tar.zst (data do arquivo, UTC)
// no release "mundo"; ficam os seis mais novos e o ultimo de cada um dos 7 dias mais novos. Tambem e a reserva do Drive: se o envio de um
// host para o Drive nao sobe (Drive cheio), o proximo host baixa a copia mais nova daqui:
//   java scripts/MundoGithub.java --baixar PASTA_DO_DRIVE DESTINO DEPOIS_DE
// DESTINO so aparece se houver copia mais de 2 minutos mais nova que DEPOIS_DE (segundos desde 1970).
// Qualquer falha aqui so avisa.
public class MundoGithub {
    static final String REPO = "EnzoFerroni/minezada-mundo";
    static final String TAG = "mundo";
    static final int FICAM = 6, DIAS = 7;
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

        System.out.println("Enviando o mundo para o GitHub (" + repo + "), para o mapa e o placar da pagina...");
        Map<String, Object> rel = release(repo);
        // Data do arquivo, nao a do envio: e ela que o proximo host compara com a do Drive.
        String ext = arquivo.toString().endsWith(".zst") ? ".tar.zst" : ".tar.gz";
        String nome = "mundo-" + DATA.format(Files.getLastModifiedTime(arquivo).toInstant()) + ext;
        String upload = ((String) rel.get("upload_url")).replaceAll("\\{.*\\}$", "")
            + "?name=" + URLEncoder.encode(nome, StandardCharsets.UTF_8);
        HttpResponse<String> r = HTTP.send(pedido(upload).timeout(Duration.ofMinutes(15))
            .header("Content-Type", ext.equals(".tar.gz") ? "application/gzip" : "application/zstd")
            .POST(HttpRequest.BodyPublishers.ofFile(arquivo)).build(), HttpResponse.BodyHandlers.ofString());
        if (r.statusCode() != 201) falha("o GitHub recusou o arquivo (HTTP " + r.statusCode() + "): " + curto(r.body()));

        List<Map<String, Object>> velhos = mundos(repo, rel);
        Set<String> dias = new HashSet<>();
        for (int i = 0; i < velhos.size(); i++) {
            Map<String, Object> a = velhos.get(i);
            // A lista vem do mais novo para o mais velho: o primeiro de cada dia e o ultimo daquele dia.
            boolean ultimoDoDia = dias.add(((String) a.get("name")).substring(6, 14)) && dias.size() <= DIAS;
            if (i < FICAM || ultimoDoDia) continue;
            HttpResponse<String> d = HTTP.send(pedido(API + "/repos/" + repo + "/releases/assets/" + num(a.get("id"))).DELETE().build(),
                HttpResponse.BodyHandlers.ofString());
            if (d.statusCode() != 204) System.out.println("AVISO: nao consegui apagar " + a.get("name") + " (HTTP " + d.statusCode() + ").");
        }
        System.out.println("Mundo no GitHub: " + nome + ".");
        avisarPagina(Path.of(args[1]).resolve("segredos/dispatch.txt"));
    }

    // Copias do mundo no release, as mais novas primeiro: o nome tem a data.
    static List<Map<String, Object>> mundos(String repo, Map<String, Object> rel) throws Exception {
        List<Map<String, Object>> l = new ArrayList<>();
        for (Object o : (List<?>) json(get(API + "/repos/" + repo + "/releases/" + num(rel.get("id")) + "/assets?per_page=100", 200).body())) {
            @SuppressWarnings("unchecked") Map<String, Object> a = (Map<String, Object>) o;
            if (((String) a.get("name")).matches("mundo-\\d{8}-\\d{6}\\.tar\\.(gz|zst)")) l.add(a);
        }
        l.sort((a, b) -> ((String) b.get("name")).compareTo((String) a.get("name")));
        return l;
    }

    static void baixar(String repo, Path destino, long depois) throws Exception {
        HttpResponse<String> r = get(API + "/repos/" + repo + "/releases/tags/" + TAG, -1);
        if (r.statusCode() == 404) return;
        if (r.statusCode() != 200) falha("o GitHub respondeu HTTP " + r.statusCode() + ".");
        @SuppressWarnings("unchecked") Map<String, Object> rel = (Map<String, Object>) json(r.body());
        List<Map<String, Object>> l = mundos(repo, rel);
        // Host sem zstd (Mac sem o do Homebrew) nao abre .tar.zst: so olha os .tar.gz.
        if ("1".equals(System.getenv("MUNDO_SO_GZ"))) l.removeIf(a -> !((String) a.get("name")).endsWith(".gz"));
        if (l.isEmpty()) return;
        String nome = (String) l.get(0).get("name");
        Instant data = DATA.parse(nome.substring(6, 21), Instant::from);
        if (data.getEpochSecond() <= depois + 120) return;
        System.out.println("O GitHub tem um mundo mais novo que o do Drive (" + nome + "). Baixando...");
        Path parte = Path.of(destino + ".parte");
        HttpResponse<Path> d = HTTP.send(pedido(API + "/repos/" + repo + "/releases/assets/" + num(l.get(0).get("id")))
            .setHeader("Accept", "application/octet-stream").timeout(Duration.ofMinutes(30)).build(), HttpResponse.BodyHandlers.ofFile(parte));
        // O GitHub manda para outro endereco, que recusa o token: segue sem ele.
        if (d.statusCode() == 302) d = HTTP.send(HttpRequest.newBuilder(URI.create(d.headers().firstValue("location").orElseThrow()))
            .timeout(Duration.ofMinutes(30)).build(), HttpResponse.BodyHandlers.ofFile(parte));
        long tamanho = ((Number) l.get(0).get("size")).longValue();
        if (d.statusCode() != 200 || Files.size(parte) != tamanho) {
            Files.deleteIfExists(parte);
            falha("o download de " + nome + " falhou (HTTP " + d.statusCode() + ").");
        }
        Files.move(parte, destino, StandardCopyOption.REPLACE_EXISTING);
        Files.setLastModifiedTime(destino, FileTime.from(data));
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
            String corpo = "{\"tag_name\":\"" + TAG + "\",\"name\":\"Mundo\",\"body\":\"O mundo da Minezada, enviado pelo iniciar a cada stop.\"}";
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
