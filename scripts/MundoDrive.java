import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.security.MessageDigest;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;

// Espelho do mundo no Drive: em vez de um mundo.tar.gz de 1,5 GB, a pasta mundo/ do Drive tem os arquivos soltos e
// o stop so copia os que mudaram (uma sessao normal muda ~7%, ~100 MB). O iniciar.sh e o iniciar.ps1 rodam:
//   java scripts/MundoDrive.java enviar PASTA_DO_SERVIDOR PASTA_DO_DRIVE
//   java scripts/MundoDrive.java baixar PASTA_DO_DRIVE DESTINO [PASTA_DO_SERVIDOR]
// mundo.lista (sha256, tamanho e caminho de cada arquivo) e gravada por ultimo: sem ela nao ha espelho, e o baixar
// confere cada arquivo contra ela. Arquivo faltando ou diferente = o Drive ainda nao sincronizou: sai com 3 e o
// DESTINO nao fica pela metade. O baixar copia da PASTA_DO_SERVIDOR o que ja estiver igual (baixa so o que mudou).
// O enviar move a versao antiga de cada arquivo trocado ou apagado para backups/espelho-AAAAMMDD-HHMM (3 ficam).
public class MundoDrive {
    static final String[] ITENS = { "world", "ops.json", "whitelist.json", "banned-players.json", "banned-ips.json" };
    static final int FICAM = 3;

    record Item(String sha, long tamanho) { }

    public static void main(String[] args) throws Exception {
        if (args.length >= 3 && args[0].equals("enviar")) {
            enviar(Path.of(args[1]), Path.of(args[2]));
        }
        else if (args.length >= 3 && args[0].equals("baixar")) {
            System.exit(baixar(Path.of(args[1]), Path.of(args[2]), args.length > 3 ? Path.of(args[3]) : null));
        }
        else {
            System.err.println("uso: enviar SERVIDOR DRIVE | baixar DRIVE DESTINO [SERVIDOR]");
            System.exit(2);
        }
    }

    static void enviar(Path server, Path sync) throws Exception {
        Path espelho = sync.resolve("mundo"), lista = sync.resolve("mundo.lista");
        Map<String, Item> antes = ler(lista), agora = new TreeMap<>();
        String data = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd-HHmm"));
        Path backup = sync.resolve("backups").resolve("espelho-" + data);
        long enviados = 0;

        for (String rel : listar(server)) {
            Path de = server.resolve(rel), para = espelho.resolve(rel);
            Item item = new Item(sha(de), Files.size(de));
            agora.put(rel, item);
            if (item.equals(antes.get(rel)) && Files.isRegularFile(para) && Files.size(para) == item.tamanho()) {
                continue;
            }
            guardar(para, backup.resolve(rel));
            Files.createDirectories(para.getParent());
            Path tmp = para.resolveSibling(para.getFileName() + ".tmp");
            Files.copy(de, tmp, StandardCopyOption.REPLACE_EXISTING);
            Files.move(tmp, para, StandardCopyOption.REPLACE_EXISTING);
            enviados += item.tamanho();
        }
        for (String rel : antes.keySet()) {
            if (!agora.containsKey(rel)) {
                guardar(espelho.resolve(rel), backup.resolve(rel));
            }
        }

        // A lista vai por ultimo: quem baixa so ve o espelho novo quando todos os arquivos ja foram copiados.
        StringBuilder sb = new StringBuilder();
        agora.forEach((rel, i) -> sb.append(i.sha()).append(' ').append(i.tamanho()).append(' ').append(rel).append('\n'));
        Path tmp = sync.resolve("mundo.lista.tmp");
        Files.writeString(tmp, sb, StandardCharsets.UTF_8);
        Files.move(tmp, lista, StandardCopyOption.REPLACE_EXISTING);
        podar(sync.resolve("backups"));
        System.out.printf("Mundo enviado: %d MB mudaram de %d MB.%n", enviados >> 20,
            agora.values().stream().mapToLong(Item::tamanho).sum() >> 20);
    }

    static int baixar(Path sync, Path destino, Path server) throws Exception {
        Map<String, Item> lista = ler(sync.resolve("mundo.lista"));
        if (lista.isEmpty()) {
            System.err.println("Sem mundo.lista na pasta do Drive.");
            return 2;
        }
        Path parte = destino.resolveSibling(destino.getFileName() + ".parte");
        apagar(parte);
        long baixados = 0;
        for (Map.Entry<String, Item> e : lista.entrySet()) {
            String rel = e.getKey();
            Item quer = e.getValue();
            Path para = parte.resolve(rel);
            Files.createDirectories(para.getParent());
            Path local = server == null ? null : server.resolve(rel);
            if (local != null && Files.isRegularFile(local) && Files.size(local) == quer.tamanho()
                && copiar(local, para).equals(quer.sha())) {
                continue;
            }
            Path nuvem = sync.resolve("mundo").resolve(rel);
            if (!Files.isRegularFile(nuvem) || !copiar(nuvem, para).equals(quer.sha())) {
                apagar(parte);
                System.err.println("O Drive ainda nao terminou de sincronizar o mundo (" + rel + ").");
                return 3;
            }
            baixados += quer.tamanho();
        }
        apagar(destino);
        Files.move(parte, destino);
        System.out.printf("Mundo baixado: %d MB vieram do Drive.%n", baixados >> 20);
        return 0;
    }

    static List<String> listar(Path server) throws IOException {
        List<String> l = new ArrayList<>();
        for (String item : ITENS) {
            Path p = server.resolve(item);
            if (!Files.exists(p)) {
                continue;
            }
            try (Stream<Path> s = Files.walk(p)) {
                // session.lock fica travado com o servidor ligado no Windows e nao faz parte do mundo.
                s.filter(Files::isRegularFile).filter(f -> !f.getFileName().toString().equals("session.lock"))
                    .forEach(f -> l.add(server.relativize(f).toString().replace('\\', '/')));
            }
        }
        return l;
    }

    static Map<String, Item> ler(Path lista) throws IOException {
        Map<String, Item> m = new TreeMap<>();
        if (!Files.isRegularFile(lista)) {
            return m;
        }
        for (String linha : Files.readAllLines(lista, StandardCharsets.UTF_8)) {
            String[] c = linha.split(" ", 3);
            if (c.length == 3) {
                m.put(c[2], new Item(c[0], Long.parseLong(c[1])));
            }
        }
        return m;
    }

    static void guardar(Path arquivo, Path backup) throws IOException {
        if (Files.isRegularFile(arquivo)) {
            Files.createDirectories(backup.getParent());
            Files.move(arquivo, backup, StandardCopyOption.REPLACE_EXISTING);
        }
    }

    static void podar(Path backups) throws IOException {
        if (!Files.isDirectory(backups)) {
            return;
        }
        try (Stream<Path> s = Files.list(backups)) {
            List<Path> l = s.filter(p -> p.getFileName().toString().startsWith("espelho-")).sorted().toList();
            for (int i = 0; i < l.size() - FICAM; i++) {
                apagar(l.get(i));
            }
        }
    }

    static void apagar(Path p) throws IOException {
        if (!Files.exists(p)) {
            return;
        }
        try (Stream<Path> s = Files.walk(p)) {
            for (Path f : s.sorted((a, b) -> b.compareTo(a)).toList()) {
                Files.delete(f);
            }
        }
    }

    // Copia lendo tudo (forca o Drive a baixar arquivo que so esta na nuvem) e devolve o sha256 do que foi lido.
    static String copiar(Path de, Path para) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        try (InputStream in = Files.newInputStream(de); OutputStream out = Files.newOutputStream(para)) {
            byte[] buf = new byte[1 << 20];
            for (int n; (n = in.read(buf)) > 0; ) {
                md.update(buf, 0, n);
                out.write(buf, 0, n);
            }
        }
        return HexFormat.of().formatHex(md.digest());
    }

    static String sha(Path p) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        try (InputStream in = Files.newInputStream(p)) {
            byte[] buf = new byte[1 << 20];
            for (int n; (n = in.read(buf)) > 0; ) {
                md.update(buf, 0, n);
            }
        }
        return HexFormat.of().formatHex(md.digest());
    }
}
