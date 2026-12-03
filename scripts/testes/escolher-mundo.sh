#!/usr/bin/env bash
# Testa o escolher_mundo do iniciar.sh: de onde vem o mundo. Uso, da raiz do repo: scripts/testes/escolher-mundo.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
MINEZADA_TESTE=1 source "$repo/scripts/iniciar.sh"
t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
SYNC_DIR="$t/drive"; server="$t/server"; root="$t/root"; sem_github=1
mkdir -p "$SYNC_DIR/backups" "$server"
falhou=0
espera() { escolher_mundo; [ "$(basename "${origem:-nenhum}")" = "$1" ] || { echo "FALHA $2: veio '${origem:-}', esperado $1"; falhou=1; }; }
espera nenhum "drive vazio"
touch -t 202601010000 "$SYNC_DIR/backups/mundo-20260101-0000.tar.gz"
touch -t 202601020000 "$SYNC_DIR/backups/sessao-atual.tar.gz"
espera sessao-atual.tar.gz "sem mundo.tar.gz vale o backup mais novo"
touch -t 202601030000 "$SYNC_DIR/mundo.tar.gz"
espera mundo.tar.gz "mundo.tar.gz mais novo"
touch -t 202601040000 "$SYNC_DIR/backups/sessao-atual.tar.gz"
espera sessao-atual.tar.gz "host caiu: copia da sessao mais nova"
(minimo_kb=1; conferir_espaco "$server" "$SYNC_DIR") || { echo "FALHA espaco: recusou com disco livre"; falhou=1; }
if (minimo_kb=999999999999; conferir_espaco "$server") 2>/dev/null; then echo "FALHA espaco: aceitou sem espaco"; falhou=1; fi
[ $falhou -eq 0 ] && echo "ok    escolher mundo"
exit $falhou
