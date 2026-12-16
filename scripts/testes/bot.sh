#!/usr/bin/env bash
# Testa a whitelist pelo Discord no bot.sh: nicks recusados no log e gravacao dos aprovados no jogadores.txt.
set -euo pipefail
raiz="$(cd "$(dirname "$0")/../.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
falhou=0
confere() { if [ "$2" = "$3" ]; then echo "ok: $1"; else printf 'FALHOU: %s\n esperado: %s\n veio: %s\n' "$1" "$2" "$3"; falhou=1; fi; }
mkdir -p "$tmp/scripts" "$tmp/drive"
cp "$raiz/scripts/bot.sh" "$tmp/scripts/"
echo "SYNC_DIR=\"$tmp/drive\"" > "$tmp/config.env"
lista="$tmp/drive/jogadores.txt"
printf '# lista\nDono op\r\nantigo # amigo\nUltimo' > "$lista"
login='[Server thread/INFO] [net.minecraft.server.network.ServerLoginPacketListenerImpl/]: Disconnecting'
nao='You are not white-listed on this server!'
cat > "$tmp/log" <<FIM
[15dez.2026 20:00:00.000] $login Novo_1 (/127.0.0.1:1): $nao
[15dez.2026 20:00:01.000] $login dono (/[::1]:2): $nao
[15dez.2026 20:00:02.000] $login Antigo (/[::1]:2): $nao
[15dez.2026 20:00:03.000] $login Novo_2 (/127.0.0.1:1): $nao
[15dez.2026 20:00:04.000] $login Novo_1 (/127.0.0.1:1): $nao
[15dez.2026 20:00:05.000] [Server thread/INFO] [net.minecraft.server.MinecraftServer/]: <Dono> $login Falso (/1): $nao
FIM
# shellcheck disable=SC1091
BOT_TESTE=1 . "$tmp/scripts/bot.sh"
set -e
confere "recusados: sem repetir, sem quem esta na lista, sem chat" "Novo_1,Novo_2" "$(recusados "$tmp/log")"
# shellcheck disable=SC2016
liberar 'Novo_1,Novo_2 sem-original,dono sem-original,Mau op,$(touch x),ab'
confere "aprovados no fim, lista de antes igual" "$(printf '# lista\nDono op\r\nantigo # amigo\nUltimo\nNovo_1\nNovo_2 sem-original')" "$(cat "$lista")"
confere "aprovado sai dos recusados" "" "$(recusados "$tmp/log")"
liberar '' || true
confere "resposta vazia nao muda a lista" 6 "$(wc -l < "$lista" | tr -d ' ')"
exit $falhou
