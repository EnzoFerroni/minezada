#!/bin/bash
# Liga o host ao bot do Discord: a cada 30 s pergunta ao Worker se ha pedido para esta maquina.
# "ligar" abre o iniciar.sh --auto no Terminal; "desligar" (so com 0 jogadores) ou "forcar" (dono) grava pedido.txt no Drive.
# Roda pelo LaunchAgent org.minezada.bot. Le URL e HOST_TOKEN de segredos/bot-host.txt.
set -u
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
porta="${1:-25565}"
SYNC_DIR=""
# shellcheck disable=SC1091
. "$root/config.env"
[ -n "$SYNC_DIR" ] || { echo "config.env sem SYNC_DIR." >&2; exit 1; }
log="$root/server/logs/bot.log"
mkdir -p "$(dirname "$log")"

# Nicks recusados pela whitelist nesta sessao do servidor e que nao estao no jogadores.txt (os 5 ultimos, com virgula).
recusados() {
  local lista="$SYNC_DIR/jogadores.txt"
  [ -f "$lista" ] || return 0
  sed -nE 's/^\[[^]]*\] \[[^]]*\] \[[^]]*ServerLoginPacketListenerImpl[^]]*\]: Disconnecting ([A-Za-z0-9_]{3,16}) \(.*\): You are not white-listed on this server!.*/\1/p' "$1" 2>/dev/null \
    | awk '{ a[NR] = $0 } END { for (i = NR; i > 0; i--) if (!v[tolower(a[i])]++) print a[i] }' \
    | while read -r nick; do grep -qiE "^[^A-Za-z0-9_#]*$nick([[:space:]#]|\$)" "$lista" || echo "$nick"; done | head -5 | paste -sd, -
}

# Grava no jogadores.txt quem o dono aprovou no Discord ("Nick" ou "Nick sem-original"). Nick que ja esta la nao muda.
liberar() {
  local lista="$SYNC_DIR/jogadores.txt" linha
  [ -f "$lista" ] || return 0
  printf '%s\n' "$1" | tr ',' '\n' | grep -E '^[A-Za-z0-9_]{3,16}( sem-original)?$' | while read -r linha; do
    grep -qiE "^[^A-Za-z0-9_#]*${linha%% *}([[:space:]#]|\$)" "$lista" && continue
    # Arquivo sem quebra no fim: o nick novo grudaria no ultimo.
    [ -z "$(tail -c 1 "$lista")" ] || echo >> "$lista"
    echo "$linha" >> "$lista"
    echo "$(date +%FT%T) aprovado no Discord: $linha" >> "$log"
  done
}
memoria_livre_mb() {
  if [ -r /proc/meminfo ]; then awk '/^MemAvailable/ { print int($2 / 1024) }' /proc/meminfo; return; fi
  vm_stat | awk '/page size of/ { p = $8 } /^Pages (free|inactive|speculative|purgeable)/ { gsub(/\./, "", $NF); n += $NF } END { print int(n * p / 1048576) }'
}

# Esta maquina pode receber o servidor de outro host: ASSUMIR=1 no config.env e memoria para o servidor mais 2 GB.
pode_assumir() {
  local mb="${RAM:-6G}"
  case "$mb" in *[Gg]) mb=$((${mb%?} * 1024)) ;; *[Mm]) mb="${mb%?}" ;; esac
  if [ "${ASSUMIR:-0}" = 1 ] && [ "$(memoria_livre_mb)" -ge $((mb + 2048)) ]; then echo 1; else echo 0; fi
}

# Segundos sem teclado nem mouse.
parado_s() { ioreg -r -c IOHIDSystem -d 1 | awk '/"HIDIdleTime" =/ { print int($NF / 1000000000); exit }'; }

# Mac em casa: 2 = na tomada e sem ninguem usando (tampa fechada ou 5 min parado), 1 = na tomada e em uso, 0 = na bateria ou sem pmset.
em_casa() {
  pmset -g ps 2>/dev/null | grep -q "'AC Power'" || { echo 0; return; }
  if ioreg -r -k AppleClamshellState -d 1 | grep -q '"AppleClamshellState" = Yes' || [ "$(parado_s)" -ge 300 ]; then echo 2; else echo 1; fi
}

# 101 = servidor aberto em algum lugar; 5xx = tunel sem servidor; outro = sem internet aqui.
codigo_tunel() {
  curl -s -o /dev/null -m 8 --http1.1 -w '%{http_code}' -H 'Connection: Upgrade' -H 'Upgrade: websocket' \
    -H 'Sec-WebSocket-Version: 13' -H "Sec-WebSocket-Key: $(head -c 16 /dev/urandom | base64)" https://mc.minezada.dpdns.org
}

# Opcao do iniciar.sh para a troca de host pedida no Discord; vazio = nao abre. Na queda, so com o tunel sem servidor:
# o host antigo pode ter voltado depois da pergunta.
opcao_troca() {
  case "$1" in
    assumir) echo --esperar ;;
    resgatar) case "$(codigo_tunel)" in 5??) echo --resgatar ;; esac ;;
  esac
}

# Progresso da abertura que o iniciar.sh grava, pronto para a URL. Vazio se nao ha abertura nos ultimos 3 min.
ler_progresso() {
  local a="$root/server/logs/.progresso" l
  [ -n "$(find "$a" -mmin -3 2>/dev/null)" ] || return 0
  l="$(cat "$a" 2>/dev/null)"
  [[ "$l" =~ ^([a-z]+)\ ([0-9]+)\ ([0-9]+)\ ([0-9]+)\ ([0-9]+)$ ]] || return 0
  echo "&etapa=${BASH_REMATCH[1]}&pct=${BASH_REMATCH[2]}&feito=${BASH_REMATCH[3]}&total=${BASH_REMATCH[4]}&falta=${BASH_REMATCH[5]}"
}
[ "${BOT_TESTE:-}" != 1 ] || return 0

mandado=""

while true; do
  url="$(sed -n 's/^[[:space:]]*URL[[:space:]]*=[[:space:]]*//p' "$SYNC_DIR/segredos/bot-host.txt" 2>/dev/null | tr -d '\r')"
  token="$(sed -n 's/^[[:space:]]*HOST_TOKEN[[:space:]]*=[[:space:]]*//p' "$SYNC_DIR/segredos/bot-host.txt" 2>/dev/null | tr -d '\r')"
  rodando=0
  lsof -nP -iTCP:"$porta" -sTCP:LISTEN > /dev/null 2>&1 && rodando=1
  # Jogadores online pela ultima resposta do 'list' que o iniciar manda a cada 2 min (-1 = nao sei).
  jogadores=-1
  # Pronto = o servidor terminou de abrir (a porta abre antes do mundo carregar).
  pronto=0
  fora=""
  if [ "$rodando" -eq 1 ]; then
    grep -q ']: Done (' "$root/server/logs/latest.log" 2>/dev/null && pronto=1
    fora="$(recusados "$root/server/logs/latest.log")"
    linha="$(grep ']: There are [0-9]* of a max' "$root/server/logs/latest.log" 2>/dev/null | tail -1)"
    n="$(printf '%s' "$linha" | sed -n 's/.*]: There are \([0-9]*\) of a max.*/\1/p')"
    hora="$(printf '%s' "$linha" | sed -n 's/^[^ ]* \([0-9][0-9]:[0-9][0-9]:[0-9][0-9]\).*/\1/p')"
    # So vale resposta de ate 200 s (o list vem a cada 2 min; sem ele a contagem velha nao serve).
    if [ -n "$n" ] && [ -n "$hora" ]; then
      idade=$(( $(date +%s) - $(date -j -f '%H:%M:%S' "$hora" +%s 2>/dev/null || date -d "$hora" +%s) ))
      [ "$idade" -lt 0 ] || [ "$idade" -gt 200 ] || jogadores="$n"
    fi
  fi
  # So o que mudou: cada envio edita a mensagem do Discord.
  prog="$(ler_progresso)"; novo="$prog"; [ "$prog" != "$mandado" ] || novo=""
  # Token pelo stdin do curl (-H @-): nunca aparece no ps.
  if r="$(printf 'Authorization: Bearer %s\n' "$token" | curl -fsS -m 20 -H @- "$url/host?nome=mac&rodando=$rodando&pronto=$pronto&jogadores=$jogadores&fora=$fora&assumir=$(pode_assumir)&casa=$(em_casa)$novo" 2>&1)"; then
    mandado="$prog"
    acao="$(printf '%s' "$r" | sed -n 's/.*"acao"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p')"
    quem="$(printf '%s' "$r" | sed -n 's/.*"quem"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"
    liberar "$(printf '%s' "$r" | sed -n 's/.*"liberar"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"
    [ -z "$acao" ] || echo "$(date +%FT%T) $acao pedido por $quem" >> "$log"
    if [ "$acao" = ligar ] && [ "$rodando" -eq 0 ]; then
      osascript -e "tell application \"Terminal\" to do script quoted form of \"$root/scripts/iniciar.sh\" & \" --auto\"" > /dev/null
    elif [ "$rodando" -eq 0 ] && { [ "$acao" = assumir ] || [ "$acao" = resgatar ]; }; then
      opcao="$(opcao_troca "$acao")"
      if [ -z "$opcao" ] || pgrep -f 'scripts/iniciar\.sh' > /dev/null; then
        echo "$(date +%FT%T) $acao: nao abri (servidor ja aberto, abrindo ou sem internet)" >> "$log"
      else
        osascript -e "tell application \"Terminal\" to do script quoted form of \"$root/scripts/iniciar.sh\" & \" --auto $opcao\"" > /dev/null
      fi
    elif [ "$rodando" -eq 1 ] && { [ "$acao" = forcar ] || { [ "$acao" = desligar ] && [ "$jogadores" = 0 ]; }; }; then
      echo desligar > "$SYNC_DIR/pedido.txt"
    fi
  else
    echo "$(date +%FT%T) erro: $r" >> "$log"
  fi
  # Abrindo: mais rapido, para a barra andar.
  case "$prog" in "" | *etapa=pronto* | *etapa=erro*) sleep 30 ;; *) sleep 10 ;; esac
done
