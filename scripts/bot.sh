#!/bin/bash
# Liga o host ao bot do Discord: a cada 30 s pergunta ao Worker se ha pedido para esta maquina.
# "ligar" abre o iniciar.sh --auto no Terminal; "desligar" (so com 0 jogadores) ou "forcar" (dono) grava pedido.txt no Drive.
# Roda pelo LaunchAgent org.minezada.bot. Le URL e HOST_TOKEN de segredos/bot-host.txt.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
porta="${1:-25565}"
SYNC_DIR=""
# shellcheck disable=SC1091
. "$root/config.env"
[ -n "$SYNC_DIR" ] || { echo "config.env sem SYNC_DIR." >&2; exit 1; }
log="$root/server/logs/bot.log"
mkdir -p "$(dirname "$log")"

while true; do
  url="$(sed -n 's/^[[:space:]]*URL[[:space:]]*=[[:space:]]*//p' "$SYNC_DIR/segredos/bot-host.txt" 2>/dev/null | tr -d '\r')"
  token="$(sed -n 's/^[[:space:]]*HOST_TOKEN[[:space:]]*=[[:space:]]*//p' "$SYNC_DIR/segredos/bot-host.txt" 2>/dev/null | tr -d '\r')"
  rodando=0
  lsof -nP -iTCP:"$porta" -sTCP:LISTEN > /dev/null 2>&1 && rodando=1
  # Jogadores online pela ultima resposta do 'list' que o iniciar manda a cada 2 min (-1 = nao sei).
  jogadores=-1
  # Pronto = o servidor terminou de abrir (a porta abre antes do mundo carregar).
  pronto=0
  if [ "$rodando" -eq 1 ]; then
    grep -q ']: Done (' "$root/server/logs/latest.log" 2>/dev/null && pronto=1
    linha="$(grep ']: There are [0-9]* of a max' "$root/server/logs/latest.log" 2>/dev/null | tail -1)"
    n="$(printf '%s' "$linha" | sed -n 's/.*]: There are \([0-9]*\) of a max.*/\1/p')"
    hora="$(printf '%s' "$linha" | sed -n 's/^[^ ]* \([0-9][0-9]:[0-9][0-9]:[0-9][0-9]\).*/\1/p')"
    # So vale resposta de ate 200 s (o list vem a cada 2 min; sem ele a contagem velha nao serve).
    if [ -n "$n" ] && [ -n "$hora" ]; then
      idade=$(( $(date +%s) - $(date -j -f '%H:%M:%S' "$hora" +%s 2>/dev/null || date -d "$hora" +%s) ))
      [ "$idade" -lt 0 ] || [ "$idade" -gt 200 ] || jogadores="$n"
    fi
  fi
  # Token pelo stdin do curl (-H @-): nunca aparece no ps.
  if r="$(printf 'Authorization: Bearer %s\n' "$token" | curl -fsS -m 20 -H @- "$url/host?nome=mac&rodando=$rodando&pronto=$pronto&jogadores=$jogadores" 2>&1)"; then
    acao="$(printf '%s' "$r" | sed -n 's/.*"acao"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p')"
    quem="$(printf '%s' "$r" | sed -n 's/.*"quem"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"
    [ -z "$acao" ] || echo "$(date +%FT%T) $acao pedido por $quem" >> "$log"
    if [ "$acao" = ligar ] && [ "$rodando" -eq 0 ]; then
      osascript -e "tell application \"Terminal\" to do script quoted form of \"$root/scripts/iniciar.sh\" & \" --auto\"" > /dev/null
    elif [ "$rodando" -eq 1 ] && { [ "$acao" = forcar ] || { [ "$acao" = desligar ] && [ "$jogadores" = 0 ]; }; }; then
      echo desligar > "$SYNC_DIR/pedido.txt"
    fi
  else
    echo "$(date +%FT%T) erro: $r" >> "$log"
  fi
  sleep 30
done
