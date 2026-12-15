#!/usr/bin/env bash
# Testa o passo do Java 25 do jogar.sh (trecho entre 3b e 3c) em uma pasta falsa, no Mac e no Linux: baixa e liga,
# nao baixa de novo, e volta ao Java do Prism sem internet, com arquivo trocado ou com o Java quebrado.
set -euo pipefail
raiz="$(cd "$(dirname "$0")/../.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
falhou=0
confere() { if eval "$2"; then echo "ok: $1"; else echo "FALHOU: $1"; falhou=1; fi; }
sed -n '/^# 3b\./,/^# 3c\./p' "$raiz/jogar.sh" > "$tmp/passo.sh"
[ -s "$tmp/passo.sh" ] || { echo "FALHOU: trecho 3b a 3c nao achado no jogar.sh"; exit 1; }

# curl falso: sem internet (sai com erro) ou arquivo trocado (grava lixo).
mkdir -p "$tmp/sem" "$tmp/lixo"
printf '#!/bin/sh\necho x >> "%s/chamou.txt"; exit 6\n' "$tmp" > "$tmp/sem/curl"
printf '#!/bin/sh\nwhile [ $# -gt 0 ]; do [ "$1" = -o ] && echo lixo > "$2"; shift; done\n' > "$tmp/lixo/curl"
chmod +x "$tmp/sem/curl" "$tmp/lixo/curl"

dados="$tmp/com espaco/PrismLauncher"; inst="$dados/instances/Minezada"; c="$inst/instance.cfg"
mkdir -p "$inst"
novo_cfg() { printf '[General]\nInstanceType=OneSix\nname=Minezada\nMaxMemAlloc=4096\n\n[UI]\nx=1\n' > "$c"; }
roda() { ( PATH="${1:+$1:}$PATH"; export dados inst; bash -euo pipefail "$tmp/passo.sh" ) > "$tmp/saida.txt" 2>&1 || { cat "$tmp/saida.txt"; echo "FALHOU: o passo saiu com erro"; falhou=1; }; }
limpo() { ! grep -qE '^(JavaPath|JvmArgs|IgnoreJavaCompatibility)=' "$c"; }
geral() { sed -n '/^\[General\]/,/^\[UI\]/p' "$c"; }

novo_cfg; roda "$tmp/sem"
confere "sem internet: nenhuma chave do Java" limpo
confere "sem internet: avisa e segue" 'grep -q "AVISO: sem o Java 25" "$tmp/saida.txt"'
roda "$tmp/lixo"
confere "arquivo trocado: nao instala nem liga" '[ ! -e "$dados/java/minezada-25" ] && limpo'
confere "sem sobra de download" '[ -z "$(ls -A "$dados/java")" ]'

roda ""
confere "baixou e liga o Java 25" 'geral | grep -q "^JavaPath=.*/minezada-25/.*bin/java$"'
confere "opcoes de memoria em [General]" 'geral | grep -qx "JvmArgs=-XX:+UseCompactObjectHeaders -XX:+UseStringDeduplication"'
confere "o Java ligado roda e e o 25" '"$(sed -n "s/^JavaPath=//p" "$c")" -version 2>&1 | grep "version \"25" > /dev/null'
confere "o resto do instance.cfg ficou" 'grep -qx "MaxMemAlloc=4096" "$c" && grep -qx "x=1" "$c"'

rm -f "$tmp/chamou.txt"; cp "$c" "$tmp/antes.cfg"; roda "$tmp/sem"
confere "segunda vez nao baixa nem muda nada" '[ ! -e "$tmp/chamou.txt" ] && cmp -s "$c" "$tmp/antes.cfg"'
echo velha > "$dados/java/minezada-25/minezada-versao.txt"; roda "$tmp/sem"
confere "versao nova sem internet: fica o Java 25 que ja tinha" 'cmp -s "$c" "$tmp/antes.cfg"'

j="$(sed -n 's/^JavaPath=//p' "$c")"
printf '#!/bin/sh\necho "openjdk version \\"21.0.7\\""\n' > "$tmp/java21"; chmod +x "$tmp/java21"; rm -f "$j"; cp "$tmp/java21" "$j"
roda "$tmp/sem"
confere "Java que nao e o 25: tira as chaves" limpo
confere "e baixa de novo na proxima" '[ ! -e "$dados/java/minezada-25/minezada-versao.txt" ]'

novo_cfg; sed -i.bak 's|^name=.*|&\nJavaPath=/opt/meu/java|' "$c" && rm -f "$c.bak"; roda "$tmp/sem"
confere "falha nao mexe no Java que o jogador escolheu" 'grep -qx "JavaPath=/opt/meu/java" "$c"'
exit $falhou
