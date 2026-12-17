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

# Troca de host: so com ASSUMIR=1 e memoria; na queda, so com o tunel sem servidor.
confere "memoria livre lida de verdade" sim "$([ "$(memoria_livre_mb)" -gt 100 ] && echo sim)"
# shellcheck disable=SC2329
memoria_livre_mb() { echo "$livre"; }
# shellcheck disable=SC2329
codigo_tunel() { echo "$codigo"; }
livre=8192; RAM=6G; ASSUMIR=""; confere "sem ASSUMIR nao se oferece" 0 "$(pode_assumir)"
ASSUMIR=1; confere "com memoria se oferece" 1 "$(pode_assumir)"
livre=8191; confere "sem memoria nao se oferece" 0 "$(pode_assumir)"
RAM=4096M; confere "RAM em MB" 1 "$(pode_assumir)"
confere "fechou: espera o mundo" --esperar "$(opcao_troca assumir)"
codigo=530; confere "caiu: resgata" --resgatar "$(opcao_troca resgatar)"
codigo=101; confere "host antigo voltou: nao abre" "" "$(opcao_troca resgatar)"
codigo=000; confere "sem internet: nao abre" "" "$(opcao_troca resgatar)"

# Mac em casa: tomada e tampa.
# shellcheck disable=SC2329
pmset() { echo "Now drawing from '$fonte'"; }
# shellcheck disable=SC2329
ioreg() { echo "  \"AppleClamshellState\" = $tampa"; }
# shellcheck disable=SC2329
parado_s() { echo "$parado"; }
parado=10; fonte='AC Power'; tampa=Yes; confere "tomada e tampa fechada" 2 "$(em_casa)"
tampa=No; confere "em uso" 1 "$(em_casa)"
parado=300; confere "tampa aberta, parado 5 min" 2 "$(em_casa)"
fonte='Battery Power'; tampa=Yes; confere "na bateria nao conta" 0 "$(em_casa)"
exit $falhou
