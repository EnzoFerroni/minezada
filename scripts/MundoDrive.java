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
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

// Espelho do mundo no Drive: em vez de um mundo.tar.gz de 1,5 GB, a pasta mundo/ do Drive tem os arquivos soltos e
// o stop so copia os que mudaram (uma sessao normal muda ~7%, ~100 MB). O iniciar.sh e o iniciar.ps1 rodam:
//   java scripts/MundoDrive.java enviar PASTA_DO_SERVIDOR PASTA_DO_DRIVE
//   java scripts/MundoDrive.java baixar PASTA_DO_DRIVE DESTINO [PASTA_DO_SERVIDOR]
// mundo.lista (sha256, tamanho e caminho de cada arquivo) e gravada por ultimo: sem ela nao ha espelho, e o baixar
// confere cada arquivo contra ela. Arquivo faltando ou diferente = o Drive ainda nao sincronizou: sai com 3 e o
// DESTINO nao fica pela metade. O baixar copia da PASTA_DO_SERVIDOR o que ja estiver igual (baixa so o que mudou).
// O enviar move a versao antiga de cada arquivo trocado ou apagado para backups/espelho-AAAAMMDD-HHMM (3 ficam).
// So region, entities e poi ficam soltos; os milhares de arquivos pequenos vao juntos no mundo/pequenos.zip.
public class MundoDrive {
    static final String[] ITENS = { "world", "ops.json", "whitelist.json", "banned-players.json", "banned-ips.json" };
    static final int FICAM = 3;
    static final String PEQUENOS = "pequenos.zip";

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
        boolean pequenoMudou = !Files.isRegularFile(espelho.resolve(PEQUENOS));

        for (String rel : listar(server)) {
            Path de = server.resolve(rel), para = espelho.resolve(rel);
            Item item = new Item(sha(de), Files.size(de));
            agora.put(rel, item);
            if (!grande(rel)) {
                pequenoMudou |= !item.equals(antes.get(rel));
                // Pequeno solto de envio antigo: agora vive no pequenos.zip.
                guardar(para, backup.resolve(rel));
                continue;
            }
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
                pequenoMudou |= !grande(rel);
                guardar(espelho.resolve(rel), backup.resolve(rel));
            }
        }
        // Os arquivos pequenos (um .dat por bau do Lootr, playerdata...) vao juntos em um zip: o Drive e lento com
        // milhares de arquivos soltos. Sao poucos MB, entao o zip inteiro sobe de novo quando um deles muda.
        if (pequenoMudou) {
            Path zip = espelho.resolve(PEQUENOS), tmp = espelho.resolve(PEQUENOS + ".tmp");
            Files.createDirectories(espelho);
            try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(tmp))) {
                for (Map.Entry<String, Item> e : agora.entrySet()) {
                    if (grande(e.getKey())) {
                        continue;
                    }
                    z.putNextEntry(new ZipEntry(e.getKey()));
                    Files.copy(server.resolve(e.getKey()), z);
                    z.closeEntry();
                    enviados += e.getValue().tamanho();
                }
            }
            guardar(zip, backup.resolve(PEQUENOS));
            Files.move(tmp, zip, StandardCopyOption.REPLACE_EXISTING);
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
        Files.createDirectories(parte);
        long baixados = 0;
        Map<String, Item> faltam = new TreeMap<>();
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
            // Pequeno vem do zip; solto so em espelho de antes do zip.
            if (!grande(rel) && !Files.isRegularFile(nuvem)) {
                faltam.put(rel, quer);
                continue;
            }
            if (!Files.isRegularFile(nuvem) || !copiar(nuvem, para).equals(quer.sha())) {
                return naoSincronizou(parte, rel);
            }
            baixados += quer.tamanho();
        }
        if (!faltam.isEmpty()) {
            Path zip = sync.resolve("mundo").resolve(PEQUENOS);
            if (!Files.isRegularFile(zip)) {
                return naoSincronizou(parte, PEQUENOS);
            }
            try (ZipInputStream z = new ZipInputStream(Files.newInputStream(zip))) {
                for (ZipEntry e; (e = z.getNextEntry()) != null; ) {
                    Item quer = faltam.get(e.getName());
                    if (quer == null) {
                        continue;
                    }
                    Path para = parte.resolve(e.getName());
                    if (copiar(z, para).equals(quer.sha())) {
                        faltam.remove(e.getName());
                        baixados += quer.tamanho();
                    }
                }
            }
            catch (IOException e) {
                return naoSincronizou(parte, PEQUENOS);
            }
            if (!faltam.isEmpty()) {
                return naoSincronizou(parte, faltam.keySet().iterator().next());
            }
        }
        apagar(destino);
        Files.move(parte, destino);
        System.out.printf("Mundo baixado: %d MB vieram do Drive.%n", baixados >> 20);
        return 0;
    }

    static int naoSincronizou(Path parte, String rel) throws IOException {
        apagar(parte);
        System.err.println("O Drive ainda nao terminou de sincronizar o mundo (" + rel + ").");
        return 3;
    }

    // Region, entities e poi: arquivos grandes que mudam aos poucos, ficam soltos no espelho.
    static boolean grande(String rel) {
        return rel.matches(".*/(region|entities|poi)/[^/]+");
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
        try (InputStream in = Files.newInputStream(de)) {
            return copiar(in, para);
        }
    }

    static String copiar(InputStream in, Path para) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        try (OutputStream out = Files.newOutputStream(para)) {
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
