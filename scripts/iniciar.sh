#!/usr/bin/env bash
# Faz tudo para hospedar: atualiza o repo, instala Java, cria config.env, instala/atualiza o pack,
# puxa o mundo da pasta sincronizada, liga os tuneis (Cloudflare e playit), roda e devolve o mundo.
# Uso: ./iniciar.command (Mac, duplo clique) ou ./scripts/iniciar.sh [--forcar] [--sem-github] [--assumir | --esperar | --resgatar] [--auto]
# --assumir: pede para o host atual desligar e assume quando o mundo chegar. --esperar: assume quando ele desligar.
# --resgatar: o host atual caiu; assume so se a copia mais nova do mundo baixar inteira. Nunca usa o mundo daqui.
# --sem-github: usa so o Drive, para voltar a um mundo antigo de proposito.
set -euo pipefail

# Tudo dentro de main: o bash le o arquivo enquanto executa, e o git pull pode reescreve-lo.
main() {
  root="$(cd "$(dirname "$0")/.." && pwd)"
  server="$root/server"
  tools="$root/tools"
  eu="$(hostname -s)"
  forcar=0; sem_github=0; assumir=0; esperar=0; resgatar=0; auto=0
  case " $* " in *" --assumir "*) assumir=1 ;; esac
  case " $* " in *" --esperar "*) esperar=1 ;; esac
  case " $* " in *" --resgatar "*) resgatar=1 ;; esac
  case " $* " in *" --forcar "*) forcar=1 ;; esac
  case " $* " in *" --sem-github "*) sem_github=1 ;; esac
  # --auto: sem perguntas, para o bot do Discord (scripts/bot.sh).
  case " $* " in *" --auto "*) auto=1 ;; esac
  shopt -s nullglob

  # 1. Repo atualizado: pack e scripts novos chegam sozinhos.
  if [ -d "$root/.git" ] && command -v git >/dev/null; then
    antes="$(git -C "$root" rev-parse HEAD)"
    git -C "$root" pull --ff-only || echo "AVISO: git pull falhou; seguindo com a versao local." >&2
    # O bash ja leu o main antigo: com versao nova, recomeca por ela (uma vez so).
    if [ "$(git -C "$root" rev-parse HEAD)" != "$antes" ] && [ -z "${MINEZADA_REEXEC:-}" ]; then
      MINEZADA_REEXEC=1 exec bash "$root/scripts/iniciar.sh" "$@"
    fi
  fi

  # Servidor ja aberto nesta maquina (atalho clicado duas vezes): nao mexe no mundo dele nem no progresso. Sem die, que
  # avisaria o bot de uma falha.
  porta="$(sed -n 's/^server-port=\([0-9]*\).*/\1/p' "$server/server.properties" 2>/dev/null || true)"
  if lsof -nP -iTCP:"${porta:-25565}" -sTCP:LISTEN > /dev/null 2>&1; then
    echo "ERRO: ja tem um servidor rodando nesta maquina (porta ${porta:-25565} em uso)." >&2; exit 1
  fi
  progresso preparar 2 "Conferindo os mods"
  # 2. config.env na primeira vez, com o que der para detectar.
  if [ ! -f "$root/config.env" ]; then
    echo "Primeira vez nesta maquina: criando config.env."
    bytes="$(sysctl -n hw.memsize 2>/dev/null || awk '/MemTotal/{print $2*1024}' /proc/meminfo)"
    gb=$((bytes / 1073741824))
    if [ $gb -ge 24 ]; then ram=8G; elif [ $gb -ge 12 ]; then ram=6G; else ram=4G; fi
    printf 'RAM=%s\nSYNC_DIR=""\nJAVA=java\n' "$ram" > "$root/config.env"
  fi

  RAM=6G; SYNC_DIR=""; JAVA=java; SEM_DRIVE=""; VAZIO_MINUTOS=30
  . "$root/config.env"

  # Pasta do Drive: acha sozinho; faltou, oferece instalar e configurar ("n" nao pergunta mais).
  if [ -z "$SYNC_DIR" ]; then
    SYNC_DIR="$(achar_drive)"
    [ -n "$SYNC_DIR" ] || [ "$SEM_DRIVE" = 1 ] || configurar_drive
    if [ -n "$SYNC_DIR" ]; then
      echo "Pasta do Google Drive: $SYNC_DIR"
      { grep -v '^SYNC_DIR=' "$root/config.env" || true; echo "SYNC_DIR=\"$SYNC_DIR\""; } > "$root/config.env.tmp"
      mv -f "$root/config.env.tmp" "$root/config.env"
    fi
  fi

  # 3. JDK 21+ (o JDK roda o scripts/Whitelist.java direto; no macOS /usr/bin/java existe mesmo sem JDK, por isso
  # testa rodando). Faltou, e antigo ou so JRE: baixa o Temurin 25 para tools/, sem Homebrew nem senha de administrador.
  if ! java_ok "$JAVA"; then
    jdk="$tools/jdk/Contents/Home/bin/java"; [ "$(uname -s)" = "Darwin" ] || jdk="$tools/jdk/bin/java"
    if ! java_ok "$jdk"; then
      echo "Instalando Java 25..."
      case "$(uname -s)" in Darwin) os=mac ;; *) os=linux ;; esac
      case "$(uname -m)" in arm64|aarch64) arch=aarch64 ;; *) arch=x64 ;; esac
      rm -rf "$tools/jdk" "$tools/jre"; mkdir -p "$tools/jdk"
      # Versao e SHA-256 fixos, a mesma no iniciar.ps1. Atualizar:
      # https://api.adoptium.net/v3/assets/latest/25/hotspot?image_type=jdk&vendor=eclipse
      jdk_versao=25.0.5.1_2
      case "$os-$arch" in
        mac-aarch64) jdk_sha=248353ea41be39d5d2c1c67c7ce0ae4d1668966aacd0c5308464bc1be42f677b ;;
        mac-x64) jdk_sha=b4b96fb7b9babd1b4faab1238e1835d0d7dd77b0690d220643c749a9ac00db36 ;;
        linux-aarch64) jdk_sha=c37879e0d08eeb1baa69fcbb7758cd455b7b1c0ceab1e2a136ccb1713c530984 ;;
        *) jdk_sha=760f91b22c3efc9bd1b64ff950598231be82928cc807e30691a0e7a2995a62c0 ;;
      esac
      curl -fsSL "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-${jdk_versao/_/%2B}/OpenJDK25U-jdk_${arch}_${os}_hotspot_$jdk_versao.tar.gz" \
        -o "$tools/jdk.tgz" || die "Download do Java falhou."
      [ "$(sha256 "$tools/jdk.tgz")" = "$jdk_sha" ] || { rm -f "$tools/jdk.tgz"; die "Checksum do Java nao confere; nada foi instalado."; }
      tar -xzf "$tools/jdk.tgz" -C "$tools/jdk" --strip-components 1 || die "Nao deu para extrair o Java (disco cheio?)."
      rm -f "$tools/jdk.tgz"
    fi
    JAVA="$jdk"
    java_ok "$JAVA" || die "Java nao instalado. Veja docs/hospedar.md"
  fi

  # 4. Pack -> servidor, tudo via Java: instalador oficial do NeoForge e packwiz (igual ao iniciar.ps1).
  neo="$(sed -n 's/^neoforge = "\(.*\)"/\1/p' "$root/modpack/pack/pack.toml")"
  [ -n "$neo" ] || die "Versao do NeoForge nao encontrada em modpack/pack/pack.toml."
  mkdir -p "$server"
  if [ ! -f "$server/libraries/net/neoforged/neoforge/$neo/unix_args.txt" ]; then
    echo "Instalando NeoForge $neo..."
    curl -fsSL "https://maven.neoforged.net/releases/net/neoforged/neoforge/$neo/neoforge-$neo-installer.jar" \
      -o "$server/neoforge-installer.jar" || die "Download do NeoForge falhou (sem internet?)."
    # Hash gravado pelo montar-pack quando a versao do NeoForge muda.
    [ "$neo $(sha256 "$server/neoforge-installer.jar")" = "$(tr -d '\r' < "$root/modpack/neoforge.sha256")" ] \
      || { rm -f "$server/neoforge-installer.jar"; die "Checksum do NeoForge nao confere; nada foi instalado."; }
    (cd "$server" && "$JAVA" -jar neoforge-installer.jar --installServer . >/dev/null) || die "Instalacao do NeoForge falhou."
    rm -f "$server/neoforge-installer.jar" "$server/neoforge-installer.jar.log"
  fi
  # Servidor montado pelo mrpack-install antigo: limpa os mods para o packwiz assumir sem duplicar.
  [ -f "$server/packwiz.json" ] || rm -rf "$server/mods"
  unzip -o -q -j "$root/modpack/minezada-prism.zip" .minecraft/packwiz-installer-bootstrap.jar .minecraft/packwiz-installer.jar -d "$server"
  # Idempotente: sem mudanca no pack, nao baixa nada. "-s server" pula os mods so de cliente.
  (cd "$server" && "$JAVA" -jar packwiz-installer-bootstrap.jar --bootstrap-no-update --bootstrap-main-jar packwiz-installer.jar -g -s server "file://${root// /%20}/modpack/pack/pack.toml") \
    || die "Instalacao dos mods falhou."

  if ! grep -qs 'eula=true' "$server/eula.txt"; then
    read -rp 'Voce aceita o EULA do Minecraft (https://aka.ms/MinecraftEULA)? [s/N] ' r
    [ "$r" = "s" ] || die "EULA nao aceito."
    echo 'eula=true' > "$server/eula.txt"
  fi
  # Livro de missoes: apaga o antigo antes de copiar (capitulo que saiu do repo ficava sem nome). O progresso fica no mundo.
  rm -rf "$server/config/ftbquests/quests"
  cp -R "$root"/server-config/. "$server/"

  # 5. Mundo da pasta sincronizada, com trava para so um host por vez.
  if [ -n "$SYNC_DIR" ]; then
    [ -d "$SYNC_DIR" ] || die "SYNC_DIR nao existe: $SYNC_DIR"
    # Drive fechado: a pasta off-line continua no disco com a copia velha (mundo, trava, segredos/dispatch.txt), e o
    # servidor abriria o mundo antigo e depois o enviaria por cima do bom.
    case "$SYNC_DIR" in
      */CloudStorage/GoogleDrive-*)
        if ! pgrep -x "Google Drive" > /dev/null; then
          echo "O Google Drive estava fechado. Abrindo agora..."
          progresso drive 8 "Esperando o Google Drive sincronizar (uns 90 s)"
          open -a "Google Drive" || die "Nao deu para abrir o Google Drive. Abra ele e rode de novo."
          if [ "$auto" -eq 1 ]; then
            sleep 90
          else
            echo "Espere o icone do Drive na barra de menus parar de sincronizar e aperte Enter."
            read -r _ < /dev/tty
          fi
          # A trava e o mundo precisam estar baixados de verdade antes de decidir (cat forca o download).
          cat "$SYNC_DIR/host.lock" > /dev/null 2>&1 || true
        fi ;;
    esac
    lock="$SYNC_DIR/host.lock"
    estado="$SYNC_DIR/mundo.tar.gz"
    preparar_rclone || true
    if [ $((assumir + esperar)) -ne 0 ]; then
      progresso entrega 10 "Esperando o outro computador entregar o mundo"
      esperar_entrega $assumir
    fi
    dono=""; [ -f "$lock" ] && dono="$(tr -d '[:space:]' < "$lock")"
    conferir_dono
    if [ -n "$dono" ] && [ "$dono" != "$eu" ] && [ $((forcar + resgatar)) -eq 0 ]; then
      die "Servidor ja esta ativo em '$dono'. Se tiver certeza que nao esta, rode com --forcar."
    fi
    [ $forcar -eq 1 ] || conferir_espaco "$server" "$SYNC_DIR"
    # Trava ja era desta maquina = ultima sessao caiu sem enviar; o mundo local e o mais novo.
    origem=""
    if [ "$dono" != "$eu" ]; then
      [ $resgatar -eq 0 ] || [ ${#rc[@]} -gt 0 ] || die "Sem o rclone nao sei qual e a copia mais nova do mundo. Nao abri."
      if [ ${#rc[@]} -gt 0 ] && ! baixar_rclone; then
        [ $resgatar -eq 0 ] || die "O mundo mais novo nao baixou. Nao abri, para nao voltar a um mundo antigo."
        echo "AVISO: o rclone nao baixou o mundo; uso a pasta do app do Drive." >&2; rc=()
      fi
      [ $resgatar -eq 0 ] || [ -f "$server/.espelho/mundo.lista" ] || die "A copia do mundo no Drive nao esta inteira. Nao abri."
      progresso montar 62 "Conferindo o mundo"
      escolher_mundo
      [ -n "$origem" ] || [ ! -d "$server/world" ] || [ $forcar -eq 1 ] \
        || die "Nenhum mundo na pasta do Drive, e o desta maquina pode ser antigo. Espere o Drive sincronizar. Para usar o daqui mesmo assim: --forcar."
    fi
    # Queda de energia pode estragar arquivos no meio da gravacao: troca so eles pela copia da sessao.
    if [ "$dono" = "$eu" ] && [ -d "$server/world" ]; then
      echo "A ultima sessao nao terminou direito. Conferindo o mundo..."
      "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoDrive.java" conferir "$server" "$server/.espelho" \
        || echo "AVISO: nao consegui conferir o mundo." >&2
    fi
    if [ -n "$origem" ]; then
      echo "Baixando o mundo: $(basename "$origem"), de $(date -r "$origem" '+%d/%m %H:%M' 2>/dev/null)."
      # Extrai a parte e confere antes de mexer no mundo local ou pegar a trava: um arquivo corrompido
      # nao pode virar o mundo desta maquina (ele seria enviado por cima do bom no proximo stop).
      novo="$server/.mundo-novo"; rm -rf "$novo"; mkdir -p "$novo"
      if [ "$(basename "$origem")" = mundo.lista ]; then
        # Espelho: copia daqui o que ja esta igual e baixa do Drive so o que mudou. 3 = o Drive ainda esta
        # sincronizando: tenta de novo por ate 20 minutos.
        rm -rf "$novo"; fim=$(($(date +%s) + ${limite_entrega:-1200}))
        until "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoDrive.java" baixar "$(dirname "$origem")" "$novo" "$server"; do
          [ $? -eq 3 ] && [ "$(date +%s)" -lt "$fim" ] || die "Nao deu para baixar o mundo do Drive. Espere o icone parar de sincronizar e rode de novo."
          sleep "${passo_entrega:-10}"
        done
      # cat forca o Drive a baixar arquivo que so esta na nuvem (o cp e o tar direto davam "Operation timed out").
      elif ! cat "$origem" > "$server/.mundo.tar.gz"; then
        rm -rf "$novo" "$server/.mundo.tar.gz"
        die "O Drive ainda esta baixando o mundo. Espere o icone parar de sincronizar e rode de novo."
      elif ! tar -xf "$server/.mundo.tar.gz" -C "$novo" || [ ! -d "$novo/world" ]; then
        rm -rf "$novo" "$server/.mundo.tar.gz"
        die "Mundo corrompido ($origem). Copie o mais novo de $SYNC_DIR/backups por cima do mundo.tar.gz e rode com --sem-github."
      fi
      if [ -d "$server/world" ]; then rm -rf "$server/world.bak"; mv "$server/world" "$server/world.bak"; fi
      for f in "$novo"/*; do rm -rf "${server:?}/$(basename "$f")"; mv "$f" "$server/"; done
      rm -rf "$novo" "$server/.mundo.tar.gz" "$server/.mundo-github"
    fi
    # shortcut: a trava depende da nuvem ja ter sincronizado; dois hosts iniciando no mesmo minuto podem passar os dois.
    echo "$eu" > "$lock"
    # Janela fechada ou Ctrl+C antes do servidor abrir: solta a trava e os tuneis. Trava que ja era desta maquina fica
    # (o mundo local e o mais novo). O rodar_servidor troca este trap.
    trap '[ "$dono" = "$eu" ] || rm -f "$lock"; kill ${tunel_pid:-} ${cf_pid:-} 2>/dev/null; progresso erro 0 "Abertura cancelada" 2>/dev/null; exit 1' INT HUP TERM
  fi
  # Whitelist e admins: lista na pasta do Drive (vale para todos os hosts) ou, sem Drive, no servidor.
  lista="$server/jogadores.txt"; [ -z "$SYNC_DIR" ] || lista="$SYNC_DIR/jogadores.txt"
  sincronizar_whitelist "$lista" "$server"
  # Foto da lista de servidores: fica no Drive (tem nicks, fora do repo publico). PNG 64x64. cat: arquivo dataless do Drive.
  if [ -n "$SYNC_DIR" ] && [ -f "$SYNC_DIR/server-icon.png" ]; then cat "$SYNC_DIR/server-icon.png" > "$server/server-icon.png"; fi

  # 6. Rede: tuneis da Cloudflare e do playit. Quem esta nesta maquina entra por localhost; o resto, pelo tunel.
  cf_pid=""; tunel_pid=""
  progresso tuneis 70 "Ligando a conexao"
  iniciar_cloudflare || true
  iniciar_tunel || true
  [ -n "$cf_pid$tunel_pid" ] || echo "AVISO: nenhum tunel conectou: so esta maquina consegue entrar (localhost)." >&2
  trap 'kill $tunel_pid $cf_pid 2>/dev/null || true' EXIT

# Fica no Drive depois de fechar: quem abriu antes e volta sem internet ve que outro ja jogou (trava_alheia).
if [ -n "$SYNC_DIR" ]; then
  { echo "$eu" > "$SYNC_DIR/ultimo-host.txt"; } 2>/dev/null || echo "AVISO: nao gravei o ultimo-host.txt na pasta do Drive." >&2
  marcar_aberto
fi
echo "Iniciando servidor com $RAM de RAM. Para desligar e salvar: digite 'stop', aperte Ctrl+C ou feche esta janela."
  # Flags do Aikar: coleta de lixo G1 ajustada para servidor de Minecraft (menos travadas).
  flags="-XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1"
  inicio="$server/logs/.inicio-sessao"; mkdir -p "$server/logs"; touch "$inicio"
  rodar_servidor "$JAVA" "-Xms$RAM" "-Xmx$RAM" $flags "@libraries/net/neoforged/neoforge/$neo/unix_args.txt" nogui
  [ -n "$pronto" ] || progresso erro 0 "O servidor fechou antes de terminar de abrir" || true

  kill $tunel_pid $cf_pid 2>/dev/null || true
  avisar_selo desligou

  [ -z "$SYNC_DIR" ] || guardar_logs "$inicio" || echo "Nao copiei os logs da sessao para o Drive." >&2
  [ -z "$SYNC_DIR" ] || enviar_mundo
  # Reiniciar: so depois do mundo enviado (trava solta). Recomeca o iniciar, que atualiza o repo e o pack.
  if [ "${reiniciar:-0}" -eq 1 ] && [ ! -f "$SYNC_DIR/host.lock" ]; then
    unset MINEZADA_REEXEC; exec "$root/scripts/iniciar.sh"
  fi
}

die() {
  echo "ERRO: $*" >&2
  [ ! -f "${server:-/nada}/logs/.progresso" ] || progresso erro 0 "Nao abriu" || true
  exit 1
}

# Quanto falta para abrir: barra nesta janela e server/logs/.progresso, que o bot.sh manda para o Discord.
# Uso: progresso ETAPA PORCENTAGEM TEXTO [MB_PRONTOS MB_TOTAL SEGUNDOS_QUE_FALTAM]. As etapas estao em bot/worker.js.
progresso() {
  local arq="$server/logs/.progresso" barra falta="" ini="" fim='\n'
  mkdir -p "$server/logs"
  echo "$1 $2 ${4:-0} ${5:-0} ${6:-0}" > "$arq.tmp" && mv -f "$arq.tmp" "$arq"
  barra="$(printf '%*s' $(($2 / 5)) '' | tr ' ' '#')"
  [ "${6:-0}" -eq 0 ] || falta=", faltam uns $6 s"
  [ "${6:-0}" -lt 90 ] || falta=", faltam uns $((($6 + 59) / 60)) min"
  # O download atualiza a cada 2 s: na janela, sempre na mesma linha; fora dela, nada.
  if [ "$1" = baixar ]; then [ -t 1 ] || return 0; ini='\r'; fim='\033[K'; fi
  printf "${ini}[%-20s] %3d%% %s${fim}" "$barra" "$2" "$3$falta"
}

# Segundos que o servidor levou para carregar os mods na ultima vez (60 na primeira).
tempo_mods() {
  local s=""
  { read -r s < "$server/logs/.tempo-mods"; } 2>/dev/null || true
  case "$s" in "" | 0 | *[!0-9]*) s=60 ;; esac
  echo "$s"
}

# Le o registro JSON do rclone e mostra o progresso; o que nao e progresso (erro) passa para a tela.
acompanhar_rclone() {
  local l mods bytes total eta re='"stats":\{"bytes":([0-9]+).*"eta":(null|[0-9]+),"fatalError".*"totalBytes":([0-9]+)'
  mods="$(tempo_mods)"
  while IFS= read -r l; do
    if [[ ! "$l" =~ $re ]]; then echo "$l" >&2; continue; fi
    bytes=${BASH_REMATCH[1]}; eta=${BASH_REMATCH[2]}; total=${BASH_REMATCH[3]}
    [ "$total" -gt 0 ] || continue
    # O que falta depois do download: carregar os mods.
    if [ "$eta" = null ]; then eta=0; else eta=$((eta + mods)); fi
    progresso baixar $((15 + 45 * bytes / total)) "Baixando o mundo: $((bytes / 1048576)) de $((total / 1048576)) MB" \
      $((bytes / 1048576)) $((total / 1048576)) "$eta"
  done
  [ ! -t 1 ] || echo
}

# Roda o servidor (comando nos argumentos, dentro de $server) ate ele desligar por stop, Ctrl+C ou janela fechada.
# O java fica em segundo plano com o teclado (pelo FIFO) e o script esperando por ele: assim os sinais chegam no script,
# que repassa SIGTERM ao java, e a JVM salva o mundo antes de sair. Com o java em primeiro plano o bash so trata o
# sinal depois que ele sai, e o macOS manda o SIGHUP da janela fechada so para o bash (issue #7). Processo em
# segundo plano nasce ignorando SIGINT (a JVM respeita), por isso o Ctrl+C tambem vira SIGTERM pelo trap.
# O console do java e um FIFO: o teclado (cat) e a conferencia do jogadores.txt escrevem nele (issue #16). O fd 4
# fica aberto ate o fim, entao o java nunca ve o console fechar.
# Avisos repetidos de mods que nao pedem acao; so somem da janela.
ruido='Detected setBlock in a far chunk|\[jeiworldgen/\]: Missing data|Ignoring unknown attribute|Empty or non-existent pool|Invalid entity rotation|moved too quickly|moved wrongly|Dropping item: [0-9]+ minecraft:air|Load My F\*\*\*ing Tags|Failed to apply tag physics|Couldn.t parse element|Discarding @Unique|Parsing error loading recipe|Loaded [0-9]+ advancements|ExecutionContext/\]: Command execution|Saving sub-levels|araxers_bestiary|Named entity|Tried to load a (DUMMY|block)|There are [0-9]+ of a max'
rodar_servidor() {
  [ -z "${SYNC_DIR:-}" ] || rm -f "$SYNC_DIR/pedido.txt"  # sobra de antes nao vale
  reiniciar=0
  mkdir -p "$server/logs"
  local fifo="$server/logs/console.fifo" n=0 teclado_pid
  rm -f "$fifo"; mkfifo "$fifo"
  # Console sem o ruido repetido de mods (o latest.log continua completo). >(...) mantem o $! no java.
  (cd "$server" && exec "$@") < "$fifo" > >(grep --line-buffered -vE "$ruido") &
  java_pid=$!
  exec 4> "$fifo"
  cat <&0 >&4 &
  teclado_pid=$!
  # Escrever no console depois que o java saiu daria SIGPIPE e mataria o script antes de enviar o mundo.
  trap '' PIPE
  lista_visto="$(modificado "${lista:-}")"; jogo_visto="$(datas_jogo)"
  inicio="$(date +%s)"; pronto=""
  # caffeinate -w (Mac acordado enquanto o java viver) fica ao lado, nao na frente do java: na frente, o SIGTERM
  # matava o caffeinate e o java seguia rodando com a trava presa.
  if command -v caffeinate >/dev/null; then caffeinate -i -w "$java_pid" & fi
  trap 'kill -TERM "$java_pid" 2>/dev/null || true' INT TERM
  # Janela fechada: o terminal sumiu, e escrever nele da erro (com set -e o envio do mundo parava). O resto da
  # saida vai para o registro.
  # O SIGHUP pode chegar mais de uma vez: o trap '' HUP faz o aviso sair uma vez so.
  trap 'trap "" HUP; exec >>"$server/logs/iniciar.log" 2>&1; echo "Janela fechada: desligando o servidor."; kill -TERM "$java_pid" 2>/dev/null || true' HUP
  # Espera com sleep em primeiro plano: o Ctrl+C mata o sleep e o trap roda na hora, em qualquer bash (o do macOS
  # e o 3.2). Testado em scripts/testes/desligar.sh.
  while kill -0 "$java_pid" 2>/dev/null; do
    sleep 1 || true
    # || true: o Ctrl+C tambem mata o $(...) que estiver rodando na conferencia, e com set -e o script saia sem
    # enviar o mundo (o java morria pelo fim da sessao e a trava ficava presa).
    n=$((n + 1)); [ $((n % ${intervalo:-30})) -ne 0 ] || recarregar_whitelist || true
    [ $((n % ${intervalo:-30})) -ne 0 ] || conferir_pedido || true
    durante_sessao "$n" || true
  done
  wait "$java_pid" 2>/dev/null || true
  kill "$teclado_pid" 2>/dev/null || true
  exec 4>&-; rm -f "$fifo"
  trap - INT TERM PIPE
  # Janela fechada durante o envio do mundo: o envio termina, com a saida no registro.
  trap 'exec >>"$server/logs/iniciar.log" 2>&1' HUP
}

# Pedido pela pasta do Drive, para quem nao esta na frente do host: pedido.txt com "reiniciar" ou "desligar".
conferir_pedido() {
  local p
  [ -n "${SYNC_DIR:-}" ] && [ -f "$SYNC_DIR/pedido.txt" ] || return 0
  p="$(tr -d '[:space:]' < "$SYNC_DIR/pedido.txt")"
  case "$p" in reiniciar|desligar) ;; *) return 0 ;; esac
  rm -f "$SYNC_DIR/pedido.txt"
  echo "Pedido pela pasta do Drive: $p."
  [ "$p" != reiniciar ] || reiniciar=1
  echo "stop" >&4 2>/dev/null || true
}

# Com o servidor ligado: avisa o selo quando ele termina de abrir e depois a cada 10 minutos, e a cada 30 minutos
# manda uma foto do mundo para a pagina. Em segundo plano: o laco que espera o java nao pode parar.
# O latest.log da sessao anterior ainda tem o "Done": so conta o log escrito depois do start.
durante_sessao() {
  local n=$1 t mods log="$server/logs/latest.log"
  if [ -z "$pronto" ]; then
    if ! { [ "$(modificado "$log")" -ge "$inicio" ] 2>/dev/null && grep -qs 'Done (' "$log"; }; then
      # Sem porcentagem no NeoForge: compara com o tempo da ultima vez.
      [ $((n % 10)) -eq 0 ] || return 0
      mods="$(tempo_mods)"; t=$(($(date +%s) - inicio)); [ "$t" -le "$mods" ] || t=$mods
      progresso mods $((75 + 24 * t / mods)) "Carregando os mods" 0 0 $((mods - t))
      return 0
    fi
    pronto=$n
    echo $(($(date +%s) - inicio)) > "$server/logs/.tempo-mods"
    progresso pronto 100 "Servidor aberto"
    avisar_selo ligou &
    # Explosao dropa tudo que quebra (creeper, TNT, cama no Nether). Vale no mundo; reaplicado a cada partida.
    { echo "gamerule mobExplosionDropDecay false"; echo "gamerule tntExplosionDropDecay false"; echo "gamerule blockExplosionDropDecay false"; echo "gamerule playersSleepingPercentage 1"; echo "gamerule showDeathMessages true"; } >&4 2>/dev/null || true
    return 0
  fi
  t=$((n - pronto))
  conferir_vazio "$t" || true
  [ $((t % 600)) -ne 0 ] || avisar_selo ligado &
  # foto_pid: o envio do mundo espera a foto acabar (senao a sessao-atual sairia mais nova que o mundo do stop).
  # Uma foto por vez: com a anterior ainda rodando, pula esta.
  [ $((t % ${intervalo_foto:-1800})) -ne 0 ] || [ $t -eq 0 ] || kill -0 "${foto_pid:-x}" 2>/dev/null \
    || { foto_do_mundo & foto_pid=$!; }
  # Copia da sessao logo ao abrir e a cada 10 minutos, longe da foto da pagina (a cada 30).
  if [ $t -eq 30 ] || [ $((t % ${intervalo_espelho:-600})) -eq $((${intervalo_espelho:-600} / 2)) ]; then
    kill -0 "${foto_pid:-x}" 2>/dev/null || { copia_da_sessao & foto_pid=$!; }
  fi
}

# Servidor vazio por VAZIO_MINUTOS (config.env; 0 desliga isso): manda stop, que salva e envia o mundo como sempre.
# Pergunta "list" a cada 2 minutos e le a resposta antes da proxima. So vale resposta nova; o "]: " na frente da
# frase impede que o chat se passe pelo servidor.
conferir_vazio() {
  local t=$1 L=${intervalo_lista:-120} limite=${vazio_seg:-$((${VAZIO_MINUTOS:-30} * 60))} linhas
  [ "$limite" -gt 0 ] || return 0
  if [ $((t % L)) -eq 0 ]; then
    respostas="$(grep -c ']: There are [0-9]* of a max' "$server/logs/latest.log")" || true
    echo "list" >&4 2>/dev/null || true
  elif [ $((t % L)) -eq $((L - 1)) ]; then
    linhas="$(grep ']: There are [0-9]* of a max' "$server/logs/latest.log")" || return 0
    [ "$(printf '%s\n' "$linhas" | wc -l)" -gt "${respostas:-0}" ] || return 0
    case "$(printf '%s\n' "$linhas" | tail -n 1)" in
      *"]: There are 0 of a max"*) vazio_desde="${vazio_desde:-$(date +%s)}" ;;
      *) vazio_desde=""; return 0 ;;
    esac
    [ $(($(date +%s) - vazio_desde)) -ge "$limite" ] || return 0
    echo "Ninguem no servidor ha $((limite / 60)) minutos: desligando."
    vazio_desde=""; echo "stop" >&4 2>/dev/null || true
  fi
}

# Pede a consulta do selo agora (scripts/Selo.java). Sem segredos/dispatch.txt no Drive, nada.
avisar_selo() {
  [ -n "${SYNC_DIR:-}" ] && [ -f "$SYNC_DIR/segredos/dispatch.txt" ] || return 0
  "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/Selo.java" "$SYNC_DIR" "$1" || true
}

# save-off para o jogo nao gravar no meio da copia, save-all flush para o que esta na memoria ir para o disco; sem a
# confirmacao "Saved the game" em um minuto, falha (1). Quem chama manda o save-on.
pausar_gravacao() {
  local log="$server/logs/latest.log" antes
  antes="$(grep -c 'Saved the game' "$log" 2>/dev/null)" || true
  { echo "save-off"; echo "save-all flush"; } >&4 2>/dev/null || return 1
  for _ in $(seq 1 60); do
    [ "$(grep -c 'Saved the game' "$log" 2>/dev/null)" -gt "${antes:-0}" ] && return 0
    # stop no meio da foto: o servidor fechou e nao vai salvar de novo; o envio do mundo nao espera 60 s.
    kill -0 "${java_pid:-x}" 2>/dev/null || return 1
    sleep 1
  done
  return 1
}

# Outro host assumiu (--forcar) enquanto esta maquina estava sem internet: o mundo bom agora e o dele, e o daqui nao pode
# ir por cima. Se ele ja fechou, a trava sumiu, mas o ultimo-host.txt continua com o nome dele. Deixa o nome em $outro;
# falha se ninguem assumiu. Sem echo nem $(): no bash 3.2 do
# macOS, um echo que falhou no console (servidor ja fechado) sai dentro do $() seguinte e estraga o nome.
# Por ultimo confere no remoto, que nao depende de o app do Drive ter sincronizado.
trava_alheia() {
  local f visto=""
  for f in host.lock ultimo-host.txt; do
    outro=""
    { read -r outro < "${SYNC_DIR:-/nada}/$f"; } 2>/dev/null || true
    outro="${outro//[[:space:]]/}"
    [ -z "$outro" ] || [ "$outro" = "$eu" ] || return 0
  done
  outro=""
  { read -r visto < "$server/.dono-visto"; } 2>/dev/null || true
  [ "$visto" != "?" ] && ler_dono && [ -n "$dono_remoto" ] && [ "$dono_remoto" != "$visto" ] || return 1
  [ "${dono_remoto%% *}" != "$eu" ] || return 1
  outro="${dono_remoto%% *}"
}

# Dono do mundo no remoto do rclone, em minezada-mundo-dono.txt: "nome aberto id" ou "nome fechado id". Fica ao lado da
# pasta do mundo porque o rclone nao ve o host.lock (escopo drive.file) e o sync apagaria um arquivo dentro dela.
# server/.dono-visto guarda a linha do remoto quando esta maquina abriu; "?" = nao deu para saber, e ai so vale a pasta do app.
# ler_dono preenche dono_remoto (vazio = ninguem gravou ainda); falha sem rclone ou sem internet. Le por arquivo, nao
# por $(), pelo mesmo motivo do trava_alheia.
ler_dono() {
  local r=0
  dono_remoto=""
  [ ${#rc[@]} -gt 0 ] || return 1
  "${rc[@]}" --contimeout 5s --timeout 10s --retries 1 --low-level-retries 2 \
    cat "${MUNDO_REMOTO:-minezada:minezada-mundo}-dono.txt" > "$server/.dono-lido" 2>/dev/null || r=$?
  # 3 e 4 = o arquivo nao existe.
  case $r in 0) read -r dono_remoto < "$server/.dono-lido" || true ;; 3 | 4) ;; *) return 1 ;; esac
}

# gravar_dono aberto | fechado. O id muda a cada abertura.
gravar_dono() {
  [ ${#rc[@]} -gt 0 ] || return 1
  [ "$1" = fechado ] || sessao="$(date +%s)-$$"
  echo "$eu $1 ${sessao:-0}" > "$server/.dono-novo"
  "${rc[@]}" --contimeout 5s --timeout 10s --ignore-times \
    copyto "$server/.dono-novo" "${MUNDO_REMOTO:-minezada:minezada-mundo}-dono.txt" 2>/dev/null
}

marcar_aberto() {
  if gravar_dono aberto; then cp "$server/.dono-novo" "$server/.dono-visto"; return 0; fi
  [ ${#rc[@]} -eq 0 ] || echo "AVISO: nao gravei no Drive que o servidor abriu aqui." >&2
  if ler_dono; then echo "$dono_remoto" > "$server/.dono-visto"; else echo "?" > "$server/.dono-visto"; fi
}

# Na abertura, corrige $dono (lido do host.lock) pelo remoto: a pasta do app pode estar atrasada.
conferir_dono() {
  local nome estado visto=""
  [ ${#rc[@]} -gt 0 ] || return 0
  if ! ler_dono; then
    echo "AVISO: sem resposta do Drive. Nao conferi se outro host assumiu; uso a trava da pasta do app." >&2; return 0
  fi
  nome="${dono_remoto%% *}"; estado="${dono_remoto#* }"; estado="${estado%% *}"
  [ -n "$nome" ] && [ "$nome" != "$eu" ] || return 0
  if [ "$dono" = "$eu" ]; then
    { read -r visto < "$server/.dono-visto"; } 2>/dev/null || true
    [ "$visto" != "?" ] && [ "$visto" != "$dono_remoto" ] || return 0
    echo "AVISO: '$nome' assumiu o servidor depois da queda daqui. O mundo desta maquina e antigo e nao vai ser usado." >&2
    dono=""
  fi
  [ "$estado" != aberto ] || dono="$nome"
}

# Copia da sessao em server/.espelho: so o que mudou. Com rclone, sobe para o Drive a no maximo 2 MB/s, para nao tomar
# a internet de quem esta jogando. Se a maquina cair, o iniciar recupera daqui o que estragou.
copia_da_sessao() {
  local ok=1
  pausar_gravacao && "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoDrive.java" enviar "$server" "$server/.espelho" > /dev/null && ok=0
  echo "save-on" >&4 2>/dev/null || true
  [ $ok -eq 0 ] && [ ${#rc[@]} -gt 0 ] && ! trava_alheia || return 0
  enviar_rclone --bwlimit 2M > /dev/null 2>&1 || true
}

# Copia do mundo com o servidor ligado, para a pagina (o do Drive so muda no stop). Sai do server/.espelho, que a copia
# da sessao atualizou ha poucos minutos: nao pausa a gravacao. So para o GitHub: copias no Drive enchiam a lixeira dele.
# Se a maquina cair, o proximo host baixa de la. Sem segredos/github.txt no Drive, nada.
foto_do_mundo() {
  [ -n "${SYNC_DIR:-}" ] && [ -f "$SYNC_DIR/segredos/github.txt" ] && [ -f "$server/.espelho/mundo.lista" ] && ! trava_alheia || return 0
  "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoGithub.java" "$server/.espelho" "$SYNC_DIR" > /dev/null || true
}

# Roda o comando e diz quanto durou: "Tempo de ETAPA: N s", tambem no server/logs/iniciar.log.
medir() {
  local etapa=$1 t=$SECONDS r=0; shift
  "$@" || r=$?
  t="$(date '+%d/%m %H:%M') Tempo de $etapa: $((SECONDS - t)) s"
  echo "$t"
  # Janela fechada: a saida ja vai para o registro.
  [ ! -t 1 ] || echo "$t" >> "$server/logs/iniciar.log" || true
  return $r
}

# Logs da sessao no Drive: latest.log, erros.txt, tuneis.txt, logs da virada do dia (.log.gz), crash reports e hs_err da sessao (sem inicio: ultimas 12 h).
guardar_logs() {
  local destino f
  destino="$SYNC_DIR/logs/$(date +%Y%m%d-%H%M)"
  local novo=(-newer "$1"); [ -f "$1" ] || novo=(-mmin -720)
  mkdir -p "$destino" || return 1
  if [ -f "$server/logs/latest.log" ]; then
    cp "$server/logs/latest.log" "$destino/" || true
    grep -E '/(WARN|ERROR|FATAL)\]' "$server/logs/latest.log" > "$destino/erros.txt" || true
  fi
  # Tuneis: so hora, datacenter e queda. O log inteiro tem IP de jogador e token, nao vai para o Drive.
  {
    sed -nE -e 's/^([^ ]+) .*New TCP Client.*data_center_id: ([0-9]+).*/\1 playit jogador pelo datacenter \2/p' \
      -e 's/^([0-9][^ ]+) +(WARN|ERROR) .*/\1 playit \2/p' "$server/logs/playit.log" 2>/dev/null || true
    sed -nE -e 's/.*"location":"([a-z0-9]+)".*"time":"([^"]+)".*Registered tunnel.*/\2 cloudflare ligado em \1/p' \
      -e 's/.*"level":"(warn|error)".*"time":"([^"]+)".*/\2 cloudflare \1/p' "$server/logs/cloudflared.log" 2>/dev/null || true
  } > "$destino/tuneis.txt"
  [ -s "$destino/tuneis.txt" ] || rm -f "$destino/tuneis.txt"
  find "$server/crash-reports" "$server" "$server/logs" -maxdepth 1 -type f \( -path "$server/crash-reports/*" -o -name 'hs_err_pid*.log' -o -path "$server/logs/*.log.gz" \) "${novo[@]}" 2>/dev/null |
    while read -r f; do cp "$f" "$destino/" || true; done
  ls -1d "$SYNC_DIR"/logs/*/ 2>/dev/null | sort -r | tail -n +21 | while read -r f; do rm -rf "$f"; done
  return 0
}

# Espaco antes de pegar a trava: sem ele o stop nao grava o mundo, ou o Drive nao sobe. Cada stop cria o mundo e um
# backup novos; folga de 4 mundos, no minimo 2 GB.
conferir_espaco() {
  local p livre mundo precisa
  mundo="$(wc -c 2>/dev/null < "$SYNC_DIR/mundo.tar.gz" || echo 0)"
  precisa=$((mundo * 4 / 1024)); [ "$precisa" -ge "${minimo_kb:-2097152}" ] || precisa=${minimo_kb:-2097152}
  for p in "$@"; do
    mkdir -p "$p" 2>/dev/null || true
    livre="$(df -Pk "$p" 2>/dev/null | awk 'NR==2 {print $4}')"
    [ -z "$livre" ] || [ "$livre" -ge "$precisa" ] \
      || die "Pouco espaco em $p: $((livre / 1024)) MB livres, preciso de $((precisa / 1024)) MB. Libere espaco (no Drive: lixeira e arquivos grandes) ou deixe outra pessoa hospedar."
  done
}

# Troca de host: esta maquina ja se preparou; espera o outro soltar a trava e o mundo dele chegar inteiro (o
# mundo.sha256 do stop confere se o Drive terminou de sincronizar). Com 1 tambem pede o desligamento.
esperar_entrega() {
  local lock="$SYNC_DIR/host.lock" estado="$SYNC_DIR/mundo.tar.gz" soma="$SYNC_DIR/mundo.sha256" dono="" quer fim
  [ ! -f "$lock" ] || dono="$(tr -d '[:space:]' < "$lock")"
  [ "$dono" != "$eu" ] || return 0
  # Com espelho, o mundo.sha256 e da mundo.lista (os arquivos dela o baixar confere depois).
  [ ! -f "$SYNC_DIR/mundo.lista" ] || estado="$SYNC_DIR/mundo.lista"
  if [ -n "$dono" ] && [ "$1" -eq 1 ]; then echo desligar > "$SYNC_DIR/pedido.txt"; echo "Pedi para '$dono' desligar."; fi
  echo "Esperando o mundo chegar. Pode deixar esta janela aberta."
  fim=$(($(date +%s) + ${limite_entrega:-1200}))
  while [ "$(date +%s)" -lt "$fim" ]; do
    # Sem a trava na pasta do app, o remoto ainda pode dizer que o outro esta aberto (app atrasado).
    if [ ! -f "$lock" ] && ! { ler_dono && [ "${dono_remoto%% *}" != "$eu" ] && [[ "$dono_remoto" = *" aberto "* ]]; }; then
      [ -f "$soma" ] || return 0
      quer="$(tr -d '[:space:]' < "$soma" | tr 'A-F' 'a-f')"
      [ "$(sha256 "$estado" 2>/dev/null)" != "$quer" ] || return 0
    fi
    sleep "${passo_entrega:-5}"
  done
  die "O mundo nao chegou a tempo. Veja se o outro host desligou e se os dois Drives estao sincronizando (e com espaco)."
}

# A pasta do app tem um mundo mais novo que o do rclone? So depois de um stop em que o rclone falhou. mundo.dono diz de
# qual sessao ele e: se o dono no remoto ja e outra, alguem assumiu depois e vale o remoto. O da pasta tambem tem jogo
# novo, entao fica guardado em backups.
pasta_mais_nova() {
  local sessao="" guardado
  [ "$SYNC_DIR/mundo.lista" -nt "$server/.espelho/mundo.lista" ] || return 1
  { read -r sessao < "$SYNC_DIR/mundo.dono"; } 2>/dev/null || true
  case "$sessao" in "" | "?") return 0 ;; esac
  [ "$sessao" != "${dono_remoto%% *} ${dono_remoto##* }" ] || return 0
  guardado="$SYNC_DIR/backups/conflito-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$guardado" && mv "$SYNC_DIR/mundo" "$SYNC_DIR/mundo.lista" "$guardado/" && rm -f "$SYNC_DIR/mundo.dono" "$SYNC_DIR/mundo.sha256" \
    || die "Nao consegui guardar o mundo de '${sessao% *}' em $guardado. Nao abri, para nao apagar."
  echo "AVISO: '${sessao% *}' jogou sem o Drive e outro host assumiu depois. Vale o mundo do Drive; o de '${sessao% *}' ficou em $guardado" >&2
  return 1
}

# Escolhe de onde vem o mundo (preenche origem; vazio = nenhum): mundo.tar.gz, ou a copia da sessao se for mais
# nova (o ultimo host caiu antes do stop); sem mundo.tar.gz, o backup mais novo. A reserva no GitHub ganha se for
# mais nova: pega o caso do host com Drive cheio, cujo envio nunca chega aqui.
escolher_mundo() {
  local estado="$SYNC_DIR/mundo.tar.gz" sessao="$SYNC_DIR/backups/sessao-atual.tar.gz" gh="$server/.mundo-github"
  local depois=0 id reset f
  origem=""
  # Espelho do rclone (ja baixado para server/.espelho) ganha do que esta na pasta do app. So perde para uma mundo.lista
  # mais nova la: o ultimo stop foi sem internet para o rclone e o mundo seguiu pela pasta.
  if [ ${#rc[@]} -gt 0 ] && [ -f "$server/.espelho/mundo.lista" ] && ! pasta_mais_nova; then
    origem="$server/.espelho/mundo.lista"
  # Espelho (mundo.lista) ganha do mundo.tar.gz de antes dele, se for mais novo.
  elif [ -f "$SYNC_DIR/mundo.lista" ] && { [ ! -f "$estado" ] || [ "$SYNC_DIR/mundo.lista" -nt "$estado" ]; }; then
    origem="$SYNC_DIR/mundo.lista"
  elif [ -f "$estado" ]; then
    origem="$estado"
    if [ -f "$sessao" ] && [ "$sessao" -nt "$estado" ]; then origem="$sessao"; fi
  else
    for f in "$SYNC_DIR"/backups/*.tar.gz; do
      [ -f "$f" ] || continue
      if [ -z "$origem" ] || [ "$f" -nt "$origem" ]; then origem="$f"; fi
    done
  fi
  mkdir -p "$server"; rm -rf "$gh"
  [ "${sem_github:-0}" -eq 0 ] || return 0
  [ -z "$origem" ] || depois="$(modificado "$origem")"
  # Copia de antes do ultimo reset nao volta.
  id="$(sed -n 's/^mundo-\([0-9]\{8\}-[0-9]\{4\}\).*/\1/p' "$root/modpack/arquivos/mundo-id.txt" 2>/dev/null | head -n 1)" || true
  if [ -n "$id" ]; then
    reset="$(date -j -f '%Y%m%d-%H%M%S' "${id}00" +%s 2>/dev/null || date -d "${id%-*} ${id#*-}" +%s)"
    [ "$reset" -le "$depois" ] || depois="$reset"
  fi
  command -v zstd > /dev/null || export MUNDO_SO_GZ=1
  "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoGithub.java" --baixar "$SYNC_DIR" "$gh" "$depois" || true
  # Pasta com mundo.lista, como o espelho do Drive; copia antiga (.tar.gz ou .tar.zst) vem como arquivo.
  if [ -f "$gh/mundo.lista" ]; then origem="$gh/mundo.lista"; elif [ -f "$gh" ]; then origem="$gh"; fi
}

# rclone: fala direto com a API do Drive (sem esperar o app sincronizar). Login em segredos/rclone.conf (escopo
# drive.file: so ve a pasta minezada-mundo, que ele mesmo criou). Sem o login, o mundo segue pelo app do Drive.
# Preenche rc (comando com a config local); falha (1) sem o login ou sem o binario.
preparar_rclone() {
  local dir="$tools/rclone" arq sha conf="$SYNC_DIR/segredos/rclone.conf"
  rc=()
  [ -n "$SYNC_DIR" ] && [ -f "$conf" ] && [ "${SEM_RCLONE:-}" != 1 ] || return 1
  # Versao fixa com o SHA-256 do SHA256SUMS oficial. Atualizar: trocar a versao e os hashes.
  case "$(uname -s)-$(uname -m)" in
    Darwin-arm64) arq=osx-arm64; sha=f8a11796fca19cf93e8f2ea9975c63ce976b48975af3f3ccf734441479eac292 ;;
    Darwin-*) arq=osx-amd64; sha=e87e6578a46f1f4fc6c47f06cc998b738c6ef4499ead8409f1a85fef63386213 ;;
    *-aarch64|*-arm64) arq=linux-arm64; sha=3eef4b7ed3f71f9d8c37ab63939caafb35f61441819bb91c53b4ce5c1181c698 ;;
    *) arq=linux-amd64; sha=76e009a1d5d9325eeec3f9e0f6140c48f7b06a8cc66cec4d8ce8f1024ffa6c31 ;;
  esac
  if [ ! -x "$dir/rclone" ] || [ "$(cat "$dir/versao" 2>/dev/null)" != "1.76.1-$arq" ]; then
    echo "Baixando o rclone..."
    mkdir -p "$dir"
    curl -fsSL "https://github.com/rclone/rclone/releases/download/v1.76.1/rclone-v1.76.1-$arq.zip" -o "$dir/rc.zip" || return 1
    if [ "$(sha256 "$dir/rc.zip")" != "$sha" ]; then
      rm -f "$dir/rc.zip"; echo "AVISO: checksum do rclone nao confere; mundo segue pelo app do Drive." >&2; return 1
    fi
    unzip -o -q -j "$dir/rc.zip" "*/rclone" -d "$dir" && chmod +x "$dir/rclone" && rm -f "$dir/rc.zip" \
      && echo "1.76.1-$arq" > "$dir/versao" || return 1
  fi
  # Copia local: o rclone regrava o token ao renovar, e dois hosts nao devem escrever no mesmo arquivo do Drive.
  cat "$conf" > "$dir/rclone.conf" || return 1
  rc=("$dir/rclone" --config "$dir/rclone.conf" --drive-use-trash=false)
}

# Baixa minezada-mundo (rclone) para o espelho local server/.espelho: so os obj/ que faltam, a lista por ultimo.
baixar_rclone() {
  local esp="$server/.espelho" remoto="${MUNDO_REMOTO:-minezada:minezada-mundo}"
  local tem
  mkdir -p "$esp/mundo"; rm -f "$esp/mundo.lista"
  # Pasta ainda vazia (primeiro envio nao aconteceu): nada a baixar, o mundo vem da pasta do app.
  tem="$("${rc[@]}" lsf "${remoto%%:*}:" --dirs-only --include "/${remoto#*:}/" 2>/dev/null)" || return 1
  [ -n "$tem" ] || return 0
  progresso baixar 15 "Baixando o mundo"
  # --check-first: compara tudo antes de baixar, para o total nao crescer no meio.
  "${rc[@]}" sync "$remoto" "$esp/mundo" --exclude /mundo.lista --check-first --use-json-log --stats=2s --stats-log-level=NOTICE 2>&1 \
    | acompanhar_rclone || return 1
  if [ -n "$("${rc[@]}" lsf "$remoto" --files-only --include /mundo.lista)" ]; then
    "${rc[@]}" copyto "$remoto/mundo.lista" "$esp/mundo.lista"
  fi
}

# Sobe o espelho local para minezada-mundo: obj/ novos, depois a lista e so entao apaga os velhos (sem lixeira). Nessa
# ordem, uma queda no meio do envio deixa no Drive o mundo de antes ou o novo, nunca uma lista com arquivo faltando.
# Confere o dono de novo antes da lista: a internet pode ter voltado no meio do envio.
# Argumentos: opcoes a mais do rclone.
enviar_rclone() {
  local esp="$server/.espelho" remoto="${MUNDO_REMOTO:-minezada:minezada-mundo}"
  "${rc[@]}" "$@" copy "$esp/mundo" "$remoto" --exclude /mundo.lista \
    && ! trava_alheia \
    && "${rc[@]}" "$@" copyto "$esp/mundo.lista" "$remoto/mundo.lista" \
    && "${rc[@]}" "$@" sync "$esp/mundo" "$remoto" --exclude /mundo.lista
}

# Outro host assumiu ($outro): o mundo daqui fica guardado, sem envio.
guardar_conflito() {
  local guardado
  guardado="$server/world.conflito-$(date +%Y%m%d-%H%M%S)"
  mv "$server/world" "$guardado"
  echo "AVISO: '$outro' assumiu o servidor. O mundo daqui nao foi enviado, para nao apagar o dele. Guardei em $guardado" >&2
}

# Envia o mundo para o espelho (so o que mudou; MundoDrive.java) e libera a trava. Com rclone, o espelho fica em
# server/.espelho e sobe pela API; sem ele (ou se falhar), vai para a pasta do app do Drive como antes.
enviar_mundo() {
  local ok=0 drive outro
  drive="$(dirname "${BASH_SOURCE[0]}")/MundoDrive.java"
  mkdir -p "$server/logs"
  [ -z "${foto_pid:-}" ] || medir "espera da copia em andamento" wait "$foto_pid" 2>/dev/null || true
  if trava_alheia; then guardar_conflito; return 0; fi
  if [ ${#rc[@]} -gt 0 ]; then
    echo "Enviando mundo para o Drive (rclone)..."
    if medir "copia para o espelho" "${JAVA:-java}" "$drive" enviar "$server" "$server/.espelho" && medir "envio ao Drive" enviar_rclone; then
      ok=1
      # O espelho antigo do app do Drive sai: a copia certa agora e a minezada-mundo.
      rm -rf "$SYNC_DIR/mundo" "$SYNC_DIR/mundo.lista" "$SYNC_DIR/mundo.sha256" "$SYNC_DIR/mundo.dono"
    else
      if trava_alheia; then guardar_conflito; return 0; fi
      echo "AVISO: o rclone falhou; enviando pela pasta do app do Drive." >&2
    fi
  fi
  [ $ok -eq 1 ] || echo "Enviando mundo para a pasta sincronizada..."
  if [ $ok -eq 1 ] || { medir "copia para a pasta do Drive" "${JAVA:-java}" "$drive" enviar "$server" "$SYNC_DIR" \
      && sha256 "$SYNC_DIR/mundo.lista" > "$SYNC_DIR/mundo.sha256"; }; then
    # Nome e id da sessao que gravou na pasta do app (pasta_mais_nova).
    [ $ok -eq 1 ] || awk '{print $1 (NF > 1 ? " " $NF : "")}' "$server/.dono-visto" > "$SYNC_DIR/mundo.dono" 2>/dev/null || true
    # O mundo.tar.gz de antes do espelho vira backup (o Drive so renomeia); sessao-atual e de versoes antigas.
    mkdir -p "$SYNC_DIR/backups"
    [ ! -f "$SYNC_DIR/mundo.tar.gz" ] \
      || mv -f "$SYNC_DIR/mundo.tar.gz" "$SYNC_DIR/backups/mundo-$(date -r "$SYNC_DIR/mundo.tar.gz" +%Y%m%d-%H%M).tar.gz"
    rm -f "$SYNC_DIR/backups/sessao-atual.tar.gz"
    # Antes da trava: quem espera a trava sumir ja encontra o remoto fechado.
    [ ${#rc[@]} -eq 0 ] || gravar_dono fechado \
      || echo "AVISO: nao gravei no Drive que o servidor fechou. Se outro host disser que '$eu' esta ativo, abra nele com --forcar." >&2
    rm -f "$SYNC_DIR/host.lock"
    echo "Pronto. Outro host ja pode iniciar."
    # Depois da trava: ao GitHub vai so o que mudou desde a copia completa do dia. Sem rclone, o server/.espelho ainda
    # nao tem o fim da sessao.
    if [ -f "$SYNC_DIR/segredos/github.txt" ]; then
      [ ${#rc[@]} -gt 0 ] || medir "copia para o espelho" "${JAVA:-java}" "$drive" enviar "$server" "$server/.espelho" || true
      medir "envio ao GitHub" "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/MundoGithub.java" "$server/.espelho" "$SYNC_DIR" || true
    fi
  else
    echo "AVISO: falha ao enviar o mundo. Trava mantida em $eu; rode de novo nesta maquina." >&2
  fi
}

# Tunel da Cloudflare: endereco principal (minezada.dpdns.org). O jogador conecta como HTTPS na 443 (o mod
# Modflared liga o cloudflared nele), entao passa em rede de faculdade e Wi-Fi publico. O host so faz conexao
# de saida (porta 7844). O token fica em segredos/cloudflare.txt na pasta do Drive. Preenche cf_pid; falha (1) se nao conectar.
iniciar_cloudflare() {
  local tok="$SYNC_DIR/segredos/cloudflare.txt" dir="$tools/cloudflared" log="$server/logs/cloudflared.log" arq sha
  if [ -z "$SYNC_DIR" ] || [ ! -f "$tok" ]; then echo "Sem tunel da Cloudflare (precisa de segredos/cloudflare.txt na pasta do Drive)."; return 1; fi
  # Versao fixa com o SHA-256 do release oficial. Atualizar: trocar a versao e os hashes (campo digest da API).
  # Mac: .tgz; Linux: o binario direto.
  case "$(uname -s)-$(uname -m)" in
    Darwin-arm64) arq=darwin-arm64.tgz; sha=3586ccf397e98e5f437e60e7c307ca6ac463e110580503af8bb8e6f9ebf831bd ;;
    Darwin-*) arq=darwin-amd64.tgz; sha=02f3edfd87684dd5b705607688e4eb4b323f6e777b81e7b3a85af556aa356848 ;;
    *-aarch64|*-arm64) arq=linux-arm64; sha=3df43aedc9ff291d1735b5cb576cb97e0b157488796db2e32b28aecabb445775 ;;
    *) arq=linux-amd64; sha=1f99fb518b83dec2ba8d870a7cc991d82a77e6196295a3d2754ba17ab9f91872 ;;
  esac
  if [ ! -x "$dir/cloudflared" ] || [ "$(cat "$dir/versao" 2>/dev/null)" != "2026.10.7-$arq" ]; then
    echo "Baixando o cloudflared..."
    mkdir -p "$dir"
    curl -fsSL "https://github.com/cloudflare/cloudflared/releases/download/2026.10.7/cloudflared-$arq" -o "$dir/cf.baixado"
    if [ "$(sha256 "$dir/cf.baixado")" != "$sha" ]; then
      rm -f "$dir/cf.baixado"; echo "AVISO: checksum do cloudflared nao confere; tunel nao ligado." >&2; return 1
    fi
    case "$arq" in
      *.tgz) tar -xzf "$dir/cf.baixado" -C "$dir" && rm -f "$dir/cf.baixado" ;;
      *) mv -f "$dir/cf.baixado" "$dir/cloudflared" ;;
    esac
    chmod +x "$dir/cloudflared" && echo "2026.10.7-$arq" > "$dir/versao"
  fi
  pkill -f "$dir/cloudflared" 2>/dev/null || true
  mkdir -p "$server/logs"; rm -f "$log"
  # --token-file: o token nao aparece na lista de processos. Opcoes globais antes do "run".
  # So IPv4: o IPv6 do roteador de casa some por 1-2 s e derrubava todos que entraram pela Cloudflare (13/12).
  "$dir/cloudflared" tunnel --no-autoupdate --edge-ip-version 4 --logfile "$log" run --token-file "$tok" >/dev/null 2>&1 &
  cf_pid=$!
  echo "Ligando o tunel da Cloudflare..."
  for _ in $(seq 1 40); do grep -q 'Registered tunnel connection' "$log" 2>/dev/null && break; sleep 0.5; done
  if ! grep -q 'Registered tunnel connection' "$log" 2>/dev/null; then
    kill "$cf_pid" 2>/dev/null || true; cf_pid=""
    echo "AVISO: o tunel da Cloudflare nao conectou (detalhes em $log)." >&2
    return 1
  fi
  echo "Endereco do servidor: minezada.dpdns.org (tunel da Cloudflare)"
}

# Tunel playit.gg: segunda entrada (o jogador entra por ele se a Cloudflare falhar). Sem porta aberta no roteador
# e sem expor o IP do host. O segredo do agente fica em segredos/playit.txt na pasta do Drive: todo host usa o
# mesmo tunel e endereco (anotado em segredos/playit-endereco.txt). Preenche tunel_pid; falha (1) se nao conectar.
iniciar_tunel() {
  local seg="$SYNC_DIR/segredos/playit.txt" dir="$tools/playit" tgz log="$server/logs/playit.log"
  if [ -z "$SYNC_DIR" ] || [ ! -f "$seg" ]; then
    echo "Sem tunel playit.gg (precisa da pasta do Drive)."
    return 1
  fi
  if [ ! -x "$dir/playitd" ]; then
    echo "Baixando o playit.gg..."
    # SHA-256 publicado na release: so roda o binario se bater. Mac: .tar.gz com o playitd; Linux: o playitd direto.
    case "$(uname -s)-$(uname -m)" in
      Darwin-*) arq=macos-universal.tar.gz; sha=d3da262f8c58bfc13797a1bbf2e3fcc6d487e4e6832f54b35c00daeb59e1cce2 ;;
      *-aarch64|*-arm64) arq=linux-aarch64; sha=aed86fc2b82a772ca0e1d5cddec6c3123f96e12a099f7ae45aaa59a9a430a2cd ;;
      *) arq=linux-amd64; sha=9d27a8dbb4d2d8a7107fcabfa33028c789a30a64c97a36447fe4afb94e08dde9 ;;
    esac
    mkdir -p "$dir"; tgz="$dir/playit.baixado"
    curl -fsSL "https://github.com/playit-cloud/playit-agent/releases/download/v2.0.2/playit-$arq" -o "$tgz"
    if [ "$(sha256 "$tgz")" != "$sha" ]; then
      rm -f "$tgz"; echo "AVISO: checksum do playit.gg nao confere; tunel nao ligado." >&2; return 1
    fi
    case "$arq" in
      *.tar.gz) tar -xzf "$tgz" -C "$dir" --strip-components 1; rm -f "$tgz" ;;
      *) mv -f "$tgz" "$dir/playitd"; chmod +x "$dir/playitd" ;;
    esac
  fi
  # Agente que sobrou de uma sessao fechada sem stop (janela fechada).
  pkill -f "$dir/playitd" 2>/dev/null || true
  # Socket em TMPDIR: o macOS limita o caminho de socket a ~104 caracteres.
  mkdir -p "$server/logs"; rm -f "$log"
  # --cert-dir: sem ele o playit cria a pasta certs ao lado do segredo, dentro do Drive.
  "$dir/playitd" --secret-path "$seg" --socket-path "${TMPDIR:-/tmp}/minezada-playit.sock" --cert-dir "$dir/certs" \
    -l "$log" >/dev/null 2>&1 &
  tunel_pid=$!
  echo "Ligando o tunel playit.gg..."
  for _ in $(seq 1 40); do grep -q 'playit connected' "$log" 2>/dev/null && break; sleep 0.5; done
  if ! grep -q 'playit connected' "$log" 2>/dev/null; then
    kill "$tunel_pid" 2>/dev/null || true; tunel_pid=""
    echo "AVISO: o tunel playit.gg nao conectou (detalhes em $log)." >&2
    return 1
  fi
  echo "Endereco do servidor (tunel): $(cat "$SYNC_DIR/segredos/playit-endereco.txt" 2>/dev/null || echo 'veja no painel do playit.gg')"
}

# Link da pasta minezada no Drive: quem nao tem acesso ve o botao "Solicitar acesso".
dono_remoto=""  # dono do mundo no remoto (ler_dono)
drive_url="https://drive.google.com/drive/folders/1Kw45U0B-b906dnDsUH8bLy9nDg7HfWzh"
rc=()  # comando do rclone (preparar_rclone); vazio = mundo pelo app do Drive

# Libera na whitelist os nicks de jogadores.txt: mesma logica no Windows e no Mac (scripts/Whitelist.java).
# Uso: sincronizar_whitelist LISTA PASTA_DO_SERVIDOR (com o servidor rodando, depois: whitelist reload no console)
sincronizar_whitelist() {
  "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/Whitelist.java" "$1" "$2" || echo "AVISO: falha ao atualizar a whitelist." >&2
}

# SHA-256 de um arquivo (shasum no Mac, sha256sum no Linux).
sha256() { { shasum -a 256 "$1" 2>/dev/null || sha256sum "$1"; } | awk '{print $1}'; }

# Data de modificacao em segundos (vazio se o arquivo nao existe). stat do Linux antes: no Linux o "stat -f" e outra
# coisa (sistema de arquivos) e nao falha.
modificado() { stat -c %Y "$1" 2>/dev/null || stat -f %m "$1" 2>/dev/null || true; }

datas_jogo() { echo "$(modificado "$server/whitelist.json") $(modificado "$server/ops.json")"; }

# Com o servidor ligado: se o jogadores.txt mudou, libera os novos e avisa o servidor pelo console (fd 4). Se o
# whitelist.json ou o ops.json mudou (/whitelist add ou /op no jogo), copia o nick para a lista antes.
recarregar_whitelist() {
  local agora saida jogo
  [ -n "${lista:-}" ] || return 0
  jogo="$(datas_jogo)"
  if [ "$jogo" != "$jogo_visto" ]; then
    jogo_visto="$jogo"
    "${JAVA:-java}" "$(dirname "${BASH_SOURCE[0]}")/Whitelist.java" --do-jogo "$lista" "$server" || true
  fi
  agora="$(modificado "$lista")"
  [ -n "$agora" ] && [ "$agora" != "$lista_visto" ] || return 0
  lista_visto="$agora"
  echo "jogadores.txt mudou: atualizando a whitelist."
  saida="$(sincronizar_whitelist "$lista" "$server")"
  [ -z "$saida" ] || echo "$saida"
  jogo_visto="$(datas_jogo)"
  # Sem "op Nick" aqui: o servidor resolve nick offline em minusculas e daria admin a outro UUID.
  case "$saida" in *"Admin (op): "*) echo "Admin novo vale no proximo start (ou /op Nick no jogo com a pessoa online)." ;; esac
  echo "whitelist reload" >&4 2>/dev/null || true
}

achar_drive() {
  local d
  for d in "$HOME"/Library/CloudStorage/GoogleDrive-*/"Meu Drive"/minezada \
           "$HOME"/Library/CloudStorage/GoogleDrive-*/"My Drive"/minezada; do
    [ -d "$d" ] && { echo "$d"; break; }
  done
  true
}

# Instala o Google Drive, abre o login e a pasta, e espera ela aparecer no Mac. Preenche SYNC_DIR.
configurar_drive() {
  local r tmp
  echo
  echo "Recomendado: Google Drive com a pasta 'minezada'. Ele guarda o mundo compartilhado, entao"
  echo "qualquer pessoa pode hospedar e continuar de onde a outra parou. Sem ele o mundo fica so aqui."
  read -rp "Configurar o Google Drive agora? [S/n] " r
  case "$r" in n|N) echo "SEM_DRIVE=1" >> "$root/config.env"; return ;; esac
  if [ "$(uname -s)" != "Darwin" ]; then echo "Instale o Google Drive e rode de novo."; return; fi
  if [ ! -d "/Applications/Google Drive.app" ]; then
    echo "Instalando o Google Drive (o Mac vai pedir a sua senha)..."
    tmp="$(mktemp -d)"
    if curl -fsSL https://dl.google.com/drive-file-stream/GoogleDrive.dmg -o "$tmp/drive.dmg" \
      && hdiutil attach -nobrowse -quiet -mountpoint "$tmp/m" "$tmp/drive.dmg"; then
      # So instala com sudo se o pacote for assinado pela Google (Team ID EQHXZ8M8AV).
      if pkgutil --check-signature "$tmp/m/GoogleDrive.pkg" | grep -q 'Developer ID Installer: Google LLC (EQHXZ8M8AV)'; then
        sudo installer -pkg "$tmp/m/GoogleDrive.pkg" -target / >/dev/null || echo "AVISO: instalacao do Google Drive falhou." >&2
      else
        echo "AVISO: instalador do Google Drive sem a assinatura da Google; nao instalado." >&2
      fi
      hdiutil detach -quiet "$tmp/m" || true
    else
      echo "AVISO: download do Google Drive falhou." >&2
    fi
    rm -rf "$tmp"
  fi
  open -a "Google Drive" 2>/dev/null || true
  open "$drive_url"
  echo
  echo "1. Entre com a sua conta Google no Google Drive que abriu."
  echo "2. No navegador: clique com o botao direito na pasta 'minezada' > Organizar > Adicionar atalho > Meu Drive. Se a pasta e sua, pule este passo."
  echo "   Sem acesso? Clique em 'Solicitar acesso' e avise o Enzo."
  echo "Esperando a pasta aparecer neste Mac (Enter para pular e jogar com o mundo so aqui)..."
  while :; do
    SYNC_DIR="$(achar_drive)"
    [ -n "$SYNC_DIR" ] && return
    if read -rt 5; then echo "Pulado: na proxima vez o script pergunta de novo."; return; fi
  done
}

# Java >= 21 (NeoForge 1.21.1; "1.8.0" vira 1) e JDK (jdk.compiler roda o Whitelist.java).
java_ok() {
  local v
  v="$("$1" -version 2>&1 | sed -n 's/.*version "\([0-9]*\).*/\1/p' | head -n 1)"
  [ "${v:-0}" -ge 21 ] && "$1" --list-modules 2>/dev/null | grep '^jdk.compiler' >/dev/null  # sem -q: o java nao leva SIGPIPE (pipefail)
}

# MINEZADA_TESTE=1: so carrega as funcoes, para os testes (scripts/testes/).
[ -n "${MINEZADA_TESTE:-}" ] || { main "$@"; exit; }
