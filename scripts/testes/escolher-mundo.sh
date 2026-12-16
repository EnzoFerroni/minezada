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
touch -t 202601050000 "$SYNC_DIR/mundo.lista"
espera mundo.lista "espelho mais novo que o mundo.tar.gz"
touch -t 202601060000 "$SYNC_DIR/mundo.tar.gz"
espera mundo.tar.gz "mundo.tar.gz mais novo que o espelho"
# Com rclone: vale o espelho do remoto, menos quando o ultimo stop so conseguiu gravar na pasta do app.
rc=(rclone); rm "$SYNC_DIR/mundo.tar.gz"; mkdir -p "$server/.espelho"
touch -t 202601070000 "$server/.espelho/mundo.lista"; escolher_mundo
[ "$origem" = "$server/.espelho/mundo.lista" ] || { echo "FALHA remoto mais novo: veio $origem"; falhou=1; }
touch -t 202601080000 "$SYNC_DIR/mundo.lista"; escolher_mundo
[ "$origem" = "$SYNC_DIR/mundo.lista" ] || { echo "FALHA pasta do app mais nova que o remoto: veio $origem"; falhou=1; }
rc=(); rm -r "$server/.espelho"; touch -t 202601090000 "$SYNC_DIR/mundo.tar.gz"
# GitHub falso: copia nova vem como pasta com mundo.lista; copia de antes do zip, como arquivo.
printf '#!/bin/sh\nmkdir -p "$4"; touch "$4/mundo.lista"\n' > "$t/java"; chmod +x "$t/java"
JAVA="$t/java"; sem_github=0
espera mundo.lista "copia do GitHub mais nova"
[ "$origem" = "$server/.mundo-github/mundo.lista" ] || { echo "FALHA copia do GitHub: veio $origem"; falhou=1; }
printf '#!/bin/sh\ntouch "$4"\n' > "$t/java"
espera .mundo-github "copia antiga do GitHub"
unset JAVA; sem_github=1
rm "$SYNC_DIR/mundo.lista"
(minimo_kb=1; conferir_espaco "$server" "$SYNC_DIR") || { echo "FALHA espaco: recusou com disco livre"; falhou=1; }
if (minimo_kb=999999999999; conferir_espaco "$server") 2>/dev/null; then echo "FALHA espaco: aceitou sem espaco"; falhou=1; fi
# Troca de host: so assume com a trava solta e o mundo igual ao mundo.sha256.
eu=teste; limite_entrega=3; passo_entrega=1
echo outro > "$SYNC_DIR/host.lock"
if (esperar_entrega 1) >/dev/null 2>&1; then echo "FALHA entrega: assumiu com a trava presa"; falhou=1; fi
[ "$(cat "$SYNC_DIR/pedido.txt")" = desligar ] || { echo "FALHA entrega: nao pediu para desligar"; falhou=1; }
rm "$SYNC_DIR/host.lock"; echo mundo > "$SYNC_DIR/mundo.tar.gz"; echo 0000 > "$SYNC_DIR/mundo.sha256"
if (esperar_entrega 0) >/dev/null 2>&1; then echo "FALHA entrega: aceitou mundo pela metade"; falhou=1; fi
sha256 "$SYNC_DIR/mundo.tar.gz" | tr 'a-f' 'A-F' > "$SYNC_DIR/mundo.sha256"
(esperar_entrega 0) >/dev/null || { echo "FALHA entrega: recusou o mundo completo"; falhou=1; }
[ $falhou -eq 0 ] && echo "ok    escolher mundo"
exit $falhou
