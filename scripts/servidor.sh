#!/bin/bash
# Manda um comando ao console do servidor ligado (Mac/Linux) e mostra a resposta do log.
# Uso: scripts/servidor.sh "gamerule showDeathMessages true" [segundos]
set -euo pipefail

pasta="${SERVIDOR_DIR:-$HOME/Minezada-servidor/server}"
fifo="$pasta/logs/console.fifo"
log="$pasta/logs/latest.log"
espera="${2:-3}"

if [ -z "${1:-}" ]; then
    echo "Uso: $0 \"comando\" [segundos]" >&2
    exit 1
fi
if [ ! -p "$fifo" ]; then
    echo "Servidor desligado: $fifo nao existe." >&2
    exit 1
fi

antes=$(wc -l < "$log")
printf '%s\n' "$1" > "$fifo"
sleep "$espera"
tail -n "+$((antes + 1))" "$log"
