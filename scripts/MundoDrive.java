import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.security.MessageDigest;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;
import java.util.zip.GZIPInputStream;
import java.util.zip.InflaterInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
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
// Com o servidor ligado, o iniciar tambem roda o enviar para server/.espelho a cada 10 minutos (copia da sessao). Depois
// de uma queda, antes de abrir o mundo local:
//   java scripts/MundoDrive.java conferir PASTA_DO_SERVIDOR PASTA_DO_ESPELHO
// troca so os arquivos estragados pela versao do espelho; os estragados ficam em corrompidos/AAAAMMDD-HHMMSS.
// Cada conteudo vai em mundo/obj/<sha256> (region, entities e poi) e os arquivos pequenos juntos em um
// obj/<sha256>.zip: nada e reescrito com o mesmo nome (o Drive do Mac chegou a servir a versao velha de um arquivo
// trocado por outro de mesmo tamanho).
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
        else if (args.length == 3 && args[0].equals("conferir")) {
            conferir(Path.of(args[1]), Path.of(args[2]));
        }
        else {
            System.err.println("uso: enviar SERVIDOR DRIVE | baixar DRIVE DESTINO [SERVIDOR] | conferir SERVIDOR ESPELHO");
            System.exit(2);
        }
    }

    static void enviar(Path server, Path sync) throws Exception {
        Path espelho = sync.resolve("mundo"), obj = espelho.resolve("obj"), lista = sync.resolve("mundo.lista");
        String zipAntes = pequenos(lista);
        Map<String, Item> antes = ler(lista), agora = new TreeMap<>();
        String data = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd-HHmm"));
        Path backup = sync.resolve("backups").resolve("espelho-" + data);
        long enviados = 0;
        boolean pequenoMudou = zipAntes == null;
        Files.createDirectories(obj);

        for (String rel : listar(server)) {
            Path de = server.resolve(rel);
            Item item;
            try {
                item = new Item(sha(de), Files.size(de));
            }
            catch (NoSuchFileException e) {
                continue;  // apagado com o servidor ligado, entre a listagem e a leitura
            }
            agora.put(rel, item);
            if (!grande(rel)) {
                pequenoMudou |= !item.equals(antes.get(rel));
                continue;
            }
            Path para = obj.resolve(item.sha());
            if (Files.isRegularFile(para) && Files.size(para) == item.tamanho()) {
                continue;
            }
            Path tmp = obj.resolve(item.sha() + ".tmp");
            // O sha da lista e o do que foi copiado: com o servidor ligado, o arquivo pode mudar depois da primeira leitura.
            item = new Item(copiar(de, tmp), Files.size(tmp));
            agora.put(rel, item);
            gravar(tmp);
            Files.move(tmp, obj.resolve(item.sha()), StandardCopyOption.REPLACE_EXISTING);
            enviados += item.tamanho();
        }
        for (String rel : antes.keySet()) {
            pequenoMudou |= !grande(rel) && !agora.containsKey(rel);
        }
        // Os arquivos pequenos (um .dat por bau do Lootr, playerdata...) vao juntos em um zip: o Drive e lento com
        // milhares de arquivos soltos. Sao poucos MB, entao o zip inteiro sobe de novo quando um deles muda.
        String zipSha = zipAntes;
        if (pequenoMudou) {
            Path tmp = obj.resolve("pequenos.tmp");
            List<String> sumiram = new ArrayList<>();
            try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(tmp))) {
                for (Map.Entry<String, Item> e : agora.entrySet()) {
                    if (grande(e.getKey())) {
                        continue;
                    }
                    // Le uma vez so: a lista e o zip ficam com o mesmo conteudo.
                    byte[] b;
                    try {
                        b = Files.readAllBytes(server.resolve(e.getKey()));
                    }
                    catch (NoSuchFileException x) {
                        sumiram.add(e.getKey());
                        continue;
                    }
                    e.setValue(new Item(sha(b), b.length));
                    z.putNextEntry(new ZipEntry(e.getKey()));
                    z.write(b);
                    z.closeEntry();
                    enviados += e.getValue().tamanho();
                }
            }
            sumiram.forEach(agora::remove);
            gravar(tmp);
            zipSha = sha(tmp);
            Files.move(tmp, obj.resolve(zipSha + ".zip"), StandardCopyOption.REPLACE_EXISTING);
        }

        // A lista vai por ultimo: quem baixa so ve o espelho novo quando todos os arquivos ja foram copiados.
        StringBuilder sb = new StringBuilder("pequenos " + zipSha + "\n");
        agora.forEach((rel, i) -> sb.append(i.sha()).append(' ').append(i.tamanho()).append(' ').append(rel).append('\n'));
        Path tmp = sync.resolve("mundo.lista.tmp");
        Files.writeString(tmp, sb, StandardCharsets.UTF_8);
        gravar(tmp);
        Files.move(tmp, lista, StandardCopyOption.REPLACE_EXISTING);

        // Conteudo que nenhuma lista usa mais (e o espelho de antes do obj/) vai para o backup: mover so renomeia.
        java.util.Set<String> usados = new java.util.HashSet<>();
        agora.values().forEach(i -> usados.add(i.sha()));
        usados.add(zipSha + ".zip");
        try (Stream<Path> l = Files.list(obj)) {
            for (Path f : l.toList()) {
                if (!usados.contains(f.getFileName().toString())) {
                    guardar(f, backup.resolve("obj").resolve(f.getFileName()));
                }
            }
        }
        try (Stream<Path> l = Files.list(espelho)) {
            for (Path f : l.toList()) {
                if (!f.getFileName().toString().equals("obj")) {
                    Files.createDirectories(backup);
                    Files.move(f, backup.resolve(f.getFileName()), StandardCopyOption.REPLACE_EXISTING);
                }
            }
        }
        podar(sync.resolve("backups"));
        System.out.printf("Mundo enviado: %d MB mudaram de %d MB.%n", enviados >> 20,
            agora.values().stream().mapToLong(Item::tamanho).sum() >> 20);
    }

    static int baixar(Path sync, Path destino, Path server) throws Exception {
        Path lista = sync.resolve("mundo.lista"), espelho = sync.resolve("mundo");
        Map<String, Item> itens = ler(lista);
        if (itens.isEmpty()) {
            System.err.println("Sem mundo.lista na pasta do Drive.");
            return 2;
        }
        String zipSha = pequenos(lista);
        Path parte = destino.resolveSibling(destino.getFileName() + ".parte");
        apagar(parte);
        Files.createDirectories(parte);
        long baixados = 0;
        Map<String, Item> faltam = new TreeMap<>();
        for (Map.Entry<String, Item> e : itens.entrySet()) {
            String rel = e.getKey();
            Item quer = e.getValue();
            Path para = parte.resolve(rel);
            Files.createDirectories(para.getParent());
            Path local = server == null ? null : server.resolve(rel);
            if (local != null && Files.isRegularFile(local) && Files.size(local) == quer.tamanho()
                && copiar(local, para).equals(quer.sha())) {
                continue;
            }
            // Cada conteudo tem nome proprio (obj/<sha>): o Drive nunca serve uma versao velha no lugar da nova.
            // Espelho de antes do obj/ (sem "pequenos" na lista): arquivo solto em mundo/<caminho>.
            Path nuvem = zipSha == null ? espelho.resolve(rel) : espelho.resolve("obj").resolve(quer.sha());
            if (!grande(rel) && (zipSha != null || !Files.isRegularFile(nuvem))) {
                faltam.put(rel, quer);
                continue;
            }
            if (!Files.isRegularFile(nuvem) || !copiar(nuvem, para).equals(quer.sha())) {
                return naoSincronizou(parte, rel);
            }
            baixados += quer.tamanho();
        }
        if (!faltam.isEmpty()) {
            Path zip = zipSha == null ? espelho.resolve(PEQUENOS) : espelho.resolve("obj").resolve(zipSha + ".zip");
            if (!Files.isRegularFile(zip)) {
                return naoSincronizou(parte, zip.getFileName().toString());
            }
            try (ZipInputStream z = new ZipInputStream(Files.newInputStream(zip))) {
                for (ZipEntry e; (e = z.getNextEntry()) != null; ) {
                    Item quer = faltam.get(e.getName());
                    Path alvo = parte.resolve(e.getName()).normalize();
                    // Nome do zip nunca sai da pasta do mundo (zip slip).
                    if (quer != null && alvo.startsWith(parte.normalize()) && copiar(z, alvo).equals(quer.sha())) {
                        faltam.remove(e.getName());
                        baixados += quer.tamanho();
                    }
                }
            }
            catch (IOException e) {
                return naoSincronizou(parte, zip.getFileName().toString());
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

    static void conferir(Path server, Path sync) throws Exception {
        Path lista = sync.resolve("mundo.lista"), obj = sync.resolve("mundo/obj");
        Map<String, Item> itens = ler(lista);
        String zipSha = pequenos(lista);
        Path guarda = server.resolve("corrompidos").resolve(LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd-HHmmss")));
        List<String> todos = listar(server);
        List<String> ruins = todos.parallelStream().filter(rel -> {
            try {
                return estragado(rel, Files.readAllBytes(server.resolve(rel)));
            }
            catch (IOException e) {
                return true;
            }
        }).toList();
        int trocados = 0;
        for (String rel : ruins) {
            Item bom = itens.get(rel);
            byte[] b = null;
            if (bom != null && grande(rel) && Files.isRegularFile(obj.resolve(bom.sha()))) {
                b = Files.readAllBytes(obj.resolve(bom.sha()));
            }
            else if (bom != null && !grande(rel) && zipSha != null && Files.isRegularFile(obj.resolve(zipSha + ".zip"))) {
                try (ZipFile z = new ZipFile(obj.resolve(zipSha + ".zip").toFile())) {
                    ZipEntry e = z.getEntry(rel);
                    b = e == null ? null : z.getInputStream(e).readAllBytes();
                }
                catch (IOException e) {
                    b = null;
                }
            }
            if (b == null || !sha(b).equals(bom.sha()) || estragado(rel, b)) {
                System.out.println("AVISO: " + rel + " esta estragado e nao ha copia boa no espelho; ficou como estava.");
                continue;
            }
            // Grava a copia boa ao lado antes de tirar a estragada: outra queda aqui nao deixa o mundo sem o arquivo.
            Path alvo = server.resolve(rel), novo = alvo.resolveSibling(alvo.getFileName() + ".novo");
            Files.write(novo, b);
            gravar(novo);
            Files.createDirectories(guarda.resolve(rel).getParent());
            Files.copy(alvo, guarda.resolve(rel), StandardCopyOption.REPLACE_EXISTING);
            Files.move(novo, alvo, StandardCopyOption.REPLACE_EXISTING);
            System.out.println("Recuperado do espelho: " + rel);
            trocados++;
        }
        System.out.println("Mundo conferido: " + todos.size() + " arquivos, " + ruins.size() + " estragados, " + trocados + " recuperados.");
    }

    // Estragado = cheio de zeros (queda de energia), .dat comprimido que nao abre ou region com pedaco que nao abre.
    static boolean estragado(String rel, byte[] b) {
        if (grande(rel) && rel.endsWith(".mca")) {
            return regiaoEstragada(b);
        }
        // Vazio ou so zeros vale para .dat e .json: o .slvlr do Sable sem nada dentro e cheio de zeros mesmo.
        boolean zeros = rel.endsWith(".dat") || rel.endsWith(".json");
        for (int i = 0; i < b.length && zeros; i++) {
            zeros = b[i] == 0;
        }
        return zeros || b.length > 1 && b[0] == 0x1f && b[1] == (byte) 0x8b && !abre(1, b, 0, b.length);
    }

    // Formato Anvil: 1024 posicoes (setor e quantidade de setores de 4 KB) e, em cada pedaco, tamanho, compressao e dados.
    static boolean regiaoEstragada(byte[] b) {
        if (b.length == 0) {
            return false;
        }
        if (b.length < 8192) {
            return true;
        }
        ByteBuffer d = ByteBuffer.wrap(b);
        boolean algum = false;
        for (int i = 0; i < 1024; i++) {
            int pos = d.getInt(i * 4);
            if (pos == 0) {
                continue;
            }
            algum = true;
            long inicio = (pos >>> 8) * 4096L;
            if (inicio < 8192 || inicio + 5 > b.length) {
                return true;
            }
            int tam = d.getInt((int) inicio), tipo = b[(int) inicio + 4] & 0xff;
            if (tam < 1 || inicio + 4 + tam > b.length || tam + 4 > (pos & 0xff) * 4096) {
                return true;
            }
            // 1 gzip, 2 zlib; 3 sem compressao, 4 LZ4 e 128 (pedaco em .mcc) ficam so com a conferencia do tamanho.
            if (tipo == 0 || (tipo == 1 || tipo == 2) && !abre(tipo, b, (int) inicio + 5, tam - 1)) {
                return true;
            }
        }
        // Tabela zerada em arquivo com pedacos: o cabecalho (ou o arquivo todo) se perdeu na queda.
        return !algum && b.length > 8192;
    }

    static boolean abre(int tipo, byte[] b, int inicio, int tam) {
        InputStream in = new ByteArrayInputStream(b, inicio, tam);
        try (InputStream z = tipo == 1 ? new GZIPInputStream(in) : new InflaterInputStream(in)) {
            z.transferTo(OutputStream.nullOutputStream());
            return true;
        }
        catch (IOException e) {
            return false;
        }
    }

    // Espera o disco gravar: sem isto uma queda de energia deixa o arquivo com o nome certo e cheio de zeros.
    static void gravar(Path p) throws IOException {
        try (FileChannel c = FileChannel.open(p, StandardOpenOption.WRITE)) {
            c.force(true);
        }
    }

    // sha do zip dos arquivos pequenos (primeira linha da lista); null em lista de antes do obj/.
    static String pequenos(Path lista) throws IOException {
        if (!Files.isRegularFile(lista)) {
            return null;
        }
        for (String linha : Files.readAllLines(lista, StandardCharsets.UTF_8)) {
            String[] c = linha.split(" ");
            return c.length == 2 && c[0].equals("pequenos") && !c[1].equals("null") ? c[1] : null;
        }
        return null;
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

    static String sha(byte[] b) throws Exception {
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(b));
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
