import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeMap;
import java.util.stream.Stream;

// Testa o scripts/MundoGithub.java contra um GitHub falso, local (sem rede), com o espelho que o scripts/MundoDrive.java
// monta de um mundo falso. Uso, da raiz do repo: java scripts/testes/MundoGithubTeste.java
public class MundoGithubTeste {
    static boolean temRelease;
    static boolean tokenVale = true;
    static int proximo = 100;
    static final Map<Integer, String> assets = new TreeMap<>();
    static final Map<String, byte[]> conteudo = new TreeMap<>();
    static final List<String> erros = new ArrayList<>();
    static int pedidos, paginas;
    static String base, parte = "1000000000";
    static Path server, espelho, drive;

    public static void main(String[] args) throws Exception {
        HttpServer srv = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        srv.createContext("/", MundoGithubTeste::responde);
        srv.start();
        base = "http://127.0.0.1:" + srv.getAddress().getPort();

        Path t = Files.createTempDirectory("minezada-github");
        server = t.resolve("server"); espelho = t.resolve("espelho"); drive = t.resolve("drive");
        Files.createDirectories(drive.resolve("segredos"));
        for (int i = 0; i < 6; i++) escreve("world/region/r." + i + ".0.mca", i, 50_000);
        escreve("world/level.dat", 50, 900);
        escreve("world/playerdata/a.dat", 51, 900);
        escreve("ops.json", 52, 40);

        // Sem segredos/github.txt: nao faz nada e nao chama o GitHub.
        espelhar("2026-04-01T10:00:00Z");
        espera("sem segredos/github.txt", 0, enviar());
        if (pedidos != 0) erros.add("sem segredos/github.txt: fez " + pedidos + " pedidos");

        // Primeira vez: cria o release, sobe a completa e apaga so o que passou dos 6 mais novos e dos 7 dias.
        Files.writeString(drive.resolve("segredos/github.txt"), "﻿token-de-teste\nalguem/mundo-teste\n");
        assets.put(1, "mundo-20260101-100000.tar.gz");
        assets.put(2, "mundo-20260301-100000.tar.gz");
        assets.put(3, "outra-coisa.zip");
        assets.put(4, "mundo-20260201-100000.tar.gz");
        for (int i = 5; i < 9; i++) assets.put(i, "mundo-2026030" + i + "-100000.tar.gz");
        espera("completa", 0, enviar());
        tem("completa", "mundo-20260401-100000.zip", "mundo-20260401-100000.lista", "outra-coisa.zip", "mundo-20260201-100000.tar.gz");
        naoTem("completa", "mundo-20260101-100000.tar.gz");
        if (paginas != 0) erros.add("aviso da pagina sem segredos/dispatch.txt");
        confere("completa", "2026-04-01T10:00:00Z");

        // Mesma copia de novo: nao sobe outra vez.
        int antes = assets.size();
        espera("copia repetida", 0, enviar());
        if (assets.size() != antes) erros.add("copia repetida: subiu de novo");

        // Um arquivo trocado, um novo, um apagado e um pequeno trocado: pacote pequeno, e o mundo remontado bate.
        Files.writeString(drive.resolve("segredos/dispatch.txt"), "token-de-teste\nalguem/pack-teste\n");
        escreve("world/region/r.0.0.mca", 60, 50_000);
        escreve("world/DIM-1/region/r.0.0.mca", 61, 20_000);
        escreve("world/playerdata/a.dat", 62, 900);
        Files.delete(server.resolve("world/region/r.5.0.mca"));
        espelhar("2026-04-01T10:30:00Z");
        espera("pacote", 0, enviar());
        String pacote = "mundo-20260401-103000-desde-20260401-100000.zip";
        tem("pacote", pacote);
        naoTem("pacote", "mundo-20260401-103000.lista");
        if (conteudo.containsKey(pacote) && conteudo.get(pacote).length > 90_000) erros.add("pacote: levou " + conteudo.get(pacote).length + " bytes");
        if (paginas != 1) erros.add("aviso da pagina: avisou " + paginas + " vez(es)");
        confere("pacote", "2026-04-01T10:30:00Z");

        // Muitos pacotes no mesmo dia: os velhos saem, a completa de que dependem fica.
        for (int i = 1; i < 8; i++) {
            escreve("world/region/r.1.0.mca", 70 + i, 50_000);
            espelhar("2026-04-01T1" + i + ":45:00Z");
            espera("pacote " + i, 0, enviar());
        }
        naoTem("limpeza", pacote);
        tem("limpeza", "mundo-20260401-100000.zip", "mundo-20260401-100000.lista", "mundo-20260401-174500-desde-20260401-100000.zip");
        confere("limpeza", "2026-04-01T17:45:00Z");

        // Completa com mais de um dia: sai outra. Mudou mais da metade: sai outra tambem.
        espelhar("2026-04-02T10:30:00Z");
        espera("dia seguinte", 0, enviar());
        tem("dia seguinte", "mundo-20260402-103000.zip");
        for (int i = 0; i < 5; i++) escreve("world/region/r." + i + ".0.mca", 80 + i, 50_000);
        espelhar("2026-04-02T11:00:00Z");
        espera("mudou quase tudo", 0, enviar());
        tem("mudou quase tudo", "mundo-20260402-110000.zip");
        confere("mudou quase tudo", "2026-04-02T11:00:00Z");

        // Reserva do Drive: so baixa se a copia do GitHub for mais de 2 minutos mais nova.
        Path destino = t.resolve("baixado");
        long data = Instant.parse("2026-04-02T11:00:00Z").getEpochSecond();
        espera("baixar sem novidade", 0, baixar(destino, data - 60));
        if (Files.exists(destino)) erros.add("baixar: trouxe copia que nao e mais nova");

        // Pacote sem a completa nao serve: vale a copia anterior.
        assets.put(90, "mundo-20260403-100000-desde-20260403-090000.zip");
        confere("pacote sem a completa", "2026-04-02T11:00:00Z");
        assets.remove(90);

        // Arquivo estragado no espelho nao sobe, e arquivo faltando no GitHub nao vira mundo.
        escreve("world/region/r.0.0.mca", 95, 50_000);
        espelhar("2026-04-02T11:30:00Z");
        String sha = Files.readAllLines(espelho.resolve("mundo.lista")).stream().filter(l -> l.endsWith("world/region/r.0.0.mca"))
            .findFirst().orElseThrow().substring(0, 64);
        Path obj = espelho.resolve("mundo/obj").resolve(sha);
        byte[] bom = Files.readAllBytes(obj);
        Files.write(obj, new byte[50_000]);
        espera("espelho estragado", 1, enviar());
        naoTem("espelho estragado", "mundo-20260402-113000-desde-20260402-110000.zip");
        Files.write(obj, bom);
        espera("espelho consertado", 0, enviar());
        byte[] completa = conteudo.get("mundo-20260402-110000.zip");
        conteudo.put("mundo-20260402-110000.zip", conteudo.get("mundo-20260402-113000-desde-20260402-110000.zip"));
        espera("copia incompleta", 1, baixar(destino, 0));
        if (Files.exists(destino.resolve("mundo.lista"))) erros.add("copia incompleta: ficou com a mundo.lista");
        conteudo.put("mundo-20260402-110000.zip", new byte[5000]);
        espera("completa que nao abre", 1, baixar(destino, 0));
        if (Files.exists(destino.resolve("mundo.lista"))) erros.add("completa que nao abre: ficou com a mundo.lista");
        conteudo.remove("mundo-20260402-110000.zip");
        espera("download que falha", 1, baixar(destino, 0));
        if (Files.exists(destino.resolve("mundo.lista"))) erros.add("download que falha: ficou com a mundo.lista");
        conteudo.put("mundo-20260402-110000.zip", completa);

        // Copia maior que o limite de um arquivo: completa e pacote em partes, e a juncao bate com a mundo.lista.
        parte = "110000";
        for (int i = 0; i < 5; i++) escreve("world/region/r." + i + ".0.mca", 100 + i, 50_000);
        espelhar("2026-04-03T12:00:00Z");
        assets.put(91, "mundo-20260403-115500.parte2.zip");  // outro envio ainda no meio
        assets.put(92, "mundo-20260403-090000.parte2.zip");  // sobra de um envio que caiu
        espera("partes", 0, enviar());
        tem("partes", "mundo-20260403-120000.zip", "mundo-20260403-120000.parte2.zip", "mundo-20260403-120000.parte3.zip",
            "mundo-20260403-120000.lista", "mundo-20260403-115500.parte2.zip");
        naoTem("partes", "mundo-20260403-090000.parte2.zip");
        confere("partes", "2026-04-03T12:00:00Z");
        parte = "40000";
        for (int i = 0; i < 2; i++) escreve("world/region/r." + i + ".0.mca", 110 + i, 50_000);
        espelhar("2026-04-03T12:30:00Z");
        espera("pacote em partes", 0, enviar());
        tem("pacote em partes", "mundo-20260403-123000-desde-20260403-120000.zip", "mundo-20260403-123000-desde-20260403-120000.parte2.zip");
        confere("pacote em partes", "2026-04-03T12:30:00Z");

        // Parte corrompida ou faltando: sai com 1 e nao deixa mundo.lista, entao o iniciar nao troca o mundo.
        String p3 = "mundo-20260403-120000.parte3.zip";
        byte[] inteira = conteudo.get(p3), ruim = inteira.clone();
        Arrays.fill(ruim, 200, 400, (byte) 7);
        conteudo.put(p3, ruim);
        espera("parte corrompida", 1, baixar(t.resolve("ruim"), 0));
        if (Files.exists(t.resolve("ruim/mundo.lista"))) erros.add("parte corrompida: ficou com a mundo.lista");
        conteudo.put(p3, inteira);
        assets.values().remove(p3);
        espera("parte faltando", 1, baixar(t.resolve("falta"), 0));
        if (Files.exists(t.resolve("falta/mundo.lista"))) erros.add("parte faltando: ficou com a mundo.lista");

        // Copia de antes do zip: vem o proprio arquivo, com a data do nome.
        assets.clear();
        assets.put(9, "mundo-20260401-120000.tar.gz");
        conteudo.put("mundo-20260401-120000.tar.gz", bom);
        Path antiga = t.resolve("antiga");
        espera("copia antiga", 0, baixar(antiga, 0));
        if (!Files.isRegularFile(antiga) || !Arrays.equals(Files.readAllBytes(antiga), bom)) erros.add("copia antiga: nao veio");
        else if (!Files.getLastModifiedTime(antiga).toInstant().equals(Instant.parse("2026-04-01T12:00:00Z"))) erros.add("copia antiga: data errada");

        // Token que nao vale mais: avisa e sai com 1.
        tokenVale = false;
        espera("token vencido", 1, enviar());
        try (Stream<Path> l = Files.list(espelho)) {
            if (l.anyMatch(p -> p.getFileName().toString().startsWith("github-"))) erros.add("sobrou arquivo temporario no espelho");
        }

        srv.stop(0);
        if (!erros.isEmpty()) {
            System.out.println("FALHA mundo no GitHub:\n  " + String.join("\n  ", erros));
            System.exit(1);
        }
        System.out.println("ok    mundo no GitHub");
    }

    static void escreve(String rel, int semente, int tamanho) throws Exception {
        byte[] b = new byte[tamanho];
        new Random(semente).nextBytes(b);
        Files.createDirectories(server.resolve(rel).getParent());
        Files.write(server.resolve(rel), b);
    }

    static void espelhar(String data) throws Exception {
        espera("espelhar", 0, java("scripts/MundoDrive.java", "enviar", server.toString(), espelho.toString()));
        Files.setLastModifiedTime(espelho.resolve("mundo.lista"), FileTime.from(Instant.parse(data)));
    }

    static int enviar() throws Exception { return java("scripts/MundoGithub.java", espelho.toString(), drive.toString()); }

    static int baixar(Path destino, long depois) throws Exception {
        return java("scripts/MundoGithub.java", "--baixar", drive.toString(), destino.toString(), String.valueOf(depois));
    }

    // Baixa do GitHub, monta o mundo como o iniciar e compara com a mundo.lista e com o servidor, arquivo por arquivo.
    static void confere(String caso, String data) throws Exception {
        Path t = Files.createTempDirectory("minezada-confere"), copia = t.resolve("copia"), mundo = t.resolve("mundo");
        espera(caso + ": baixar", 0, baixar(copia, 0));
        if (!Files.exists(copia.resolve("mundo.lista"))) { erros.add(caso + ": sem mundo.lista"); return; }
        if (!Files.getLastModifiedTime(copia.resolve("mundo.lista")).toInstant().equals(Instant.parse(data))) erros.add(caso + ": data errada");
        if (Files.mismatch(copia.resolve("mundo.lista"), espelho.resolve("mundo.lista")) != -1) erros.add(caso + ": mundo.lista diferente");
        espera(caso + ": montar", 0, java("scripts/MundoDrive.java", "baixar", copia.toString(), mundo.toString()));
        if (!arquivos(mundo).equals(arquivos(server))) erros.add(caso + ": o mundo remontado tem outros arquivos");
        else for (String rel : arquivos(server)) {
            if (Files.mismatch(mundo.resolve(rel), server.resolve(rel)) != -1) erros.add(caso + ": " + rel + " diferente");
        }
    }

    static List<String> arquivos(Path p) throws Exception {
        if (!Files.exists(p)) return List.of();
        try (Stream<Path> s = Files.walk(p)) {
            return s.filter(Files::isRegularFile).map(f -> p.relativize(f).toString()).sorted().toList();
        }
    }

    static void espera(String caso, int quer, int veio) {
        if (veio != quer) erros.add(caso + ": saiu com " + veio + ", esperado " + quer);
    }

    static void tem(String caso, String... nomes) {
        for (String n : nomes) if (!assets.containsValue(n)) erros.add(caso + ": falta " + n + " em " + assets.values());
    }

    static void naoTem(String caso, String nome) {
        if (assets.containsValue(nome)) erros.add(caso + ": " + nome + " nao devia estar no release");
    }

    static int java(String... a) throws Exception {
        List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString()));
        cmd.addAll(Arrays.asList(a));
        ProcessBuilder pb = new ProcessBuilder(cmd).inheritIO();
        pb.environment().put("MINEZADA_API", base);
        pb.environment().put("MINEZADA_PARTE", parte);
        return pb.start().waitFor();
    }

    static void responde(HttpExchange x) throws java.io.IOException {
        pedidos++;
        String m = x.getRequestMethod(), p = x.getRequestURI().getPath(), q = x.getRequestURI().getQuery();
        String um = "/repos/alguem/mundo-teste/releases/assets/";
        byte[] corpo = x.getRequestBody().readAllBytes();
        if (!"Bearer token-de-teste".equals(x.getRequestHeaders().getFirst("Authorization"))) erros.add(m + " " + p + " sem o token");
        if (!tokenVale) { manda(x, 401, "{\"message\":\"Bad credentials\"}"); return; }
        String rel = "{\"id\": 77, \"upload_url\": \"" + base + "/upload/77/assets{?name,label}\", \"author\": {\"id\": 5}}";
        if (m.equals("GET") && p.equals("/repos/alguem/mundo-teste/releases/tags/mundo")) {
            manda(x, temRelease ? 200 : 404, temRelease ? rel : "{\"message\":\"Not Found\"}");
        } else if (m.equals("POST") && p.equals("/repos/alguem/mundo-teste/releases")) {
            if (!new String(corpo, StandardCharsets.UTF_8).contains("\"tag_name\":\"mundo\"")) erros.add("release criado sem a tag mundo");
            temRelease = true;
            manda(x, 201, rel);
        } else if (m.equals("POST") && p.equals("/upload/77/assets")) {
            String nome = q.substring("name=".length());
            assets.put(proximo, nome);
            conteudo.put(nome, corpo);
            manda(x, 201, "{\"id\": " + proximo++ + "}");
        } else if (m.equals("POST") && p.equals("/repos/alguem/pack-teste/actions/workflows/pagina.yml/dispatches")) {
            paginas++;
            x.sendResponseHeaders(204, -1);
            x.close();
        } else if (m.equals("GET") && p.equals("/repos/alguem/mundo-teste/releases/77/assets")) {
            StringBuilder b = new StringBuilder("[");
            for (var e : assets.entrySet()) {
                if (b.length() > 1) b.append(',');
                b.append("{\"id\": ").append(e.getKey()).append(", \"name\": \"").append(e.getValue()).append("\", \"state\": \"uploaded\", \"size\": ")
                    .append(conteudo.getOrDefault(e.getValue(), new byte[0]).length).append(", \"uploader\": {\"login\": \"x\", \"id\": 1}}");
            }
            manda(x, 200, b.append(']').toString());
        } else if (m.equals("GET") && p.startsWith(um)) {
            byte[] b = conteudo.get(assets.get(Integer.parseInt(p.substring(um.length()))));
            if (b == null) { manda(x, 500, "{}"); return; }
            x.sendResponseHeaders(200, b.length);
            x.getResponseBody().write(b);
            x.close();
        } else if (m.equals("DELETE") && p.startsWith(um)) {
            assets.remove(Integer.parseInt(p.substring(um.length())));
            x.sendResponseHeaders(204, -1);
            x.close();
        } else {
            erros.add("pedido inesperado: " + m + " " + p);
            manda(x, 500, "{}");
        }
    }

    static void manda(HttpExchange x, int code, String s) throws java.io.IOException {
        byte[] b = s.getBytes(StandardCharsets.UTF_8);
        x.sendResponseHeaders(code, b.length);
        x.getResponseBody().write(b);
        x.close();
    }
}
