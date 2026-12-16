#!/usr/bin/env bash
# Testa o minezada.sh (roda antes de abrir o jogo) em uma .minecraft falsa, sem o packwiz: teclas, pacotes de
# recursos, avisos dos mods, perfis antigos, Distant Horizons no Mac e troca do shader que saiu do pack.
set -euo pipefail
raiz="$(cd "$(dirname "$0")/../.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
falhou=0
confere() { if eval "$2"; then echo "ok: $1"; else echo "FALHOU: $1"; falhou=1; fi; }

mc="$tmp/inst/.minecraft"
mkdir -p "$mc/config/xaero/minimap" "$mc/shaderpacks" "$mc/mods" \
  "$mc/options-profiles/8 - FPS Maximo" "$mc/options-profiles/6 - Shader"
cp "$raiz/modpack/arquivos/minezada.sh" "$mc/"
cat > "$mc/options.txt" <<'FIM'
key_key.pickItem:key.mouse.middle
key_gui.xaero_new_waypoint:key.keyboard.x
resourcePacks:["vanilla","file/minezada-pt-br","file/x.zip"]
incompatibleResourcePacks:["file/minezada-pt-br"]
FIM
printf '{"cachedFiles":{"resourcepacks/3d-crops.pw.toml":{"cachedLocation":"resourcepacks/crops-3d(2).zip"},"mods/distanthorizons.pw.toml":{"isOptional":true,"optionValue":true}}}' > "$mc/packwiz.json"
printf 'showGarbageCollectorWarning = true\n' > "$mc/config/DistantHorizons.toml"
printf '{\n  "giveBookOnStartup": true,\n  "outra": 1\n}\n' > "$mc/config/amc.json"
printf '[geral]\n\t"Show Patreon message" = true\n' > "$mc/config/aether-common.toml"
printf 'update_notifications = true\n' > "$mc/config/xaero/minimap/client.cfg"
touch "$mc/mods/DistantHorizons-2.0.jar" "$mc/shaderpacks/ComplementaryReimagined_r5.10.zip" "$mc/shaderpacks/BSL_v8.4.zip" \
  "$mc/shaderpacks/BSL_v10.0.zip"
printf 'enableShaders=true\nshaderPack=ComplementaryUnbound_r5.9.3.zip\n' > "$mc/config/iris.properties"
printf 'shaderPack=BSL_v8.2.zip\n' > "$mc/options-profiles/6 - Shader/iris.properties"

mkdir -p "$mc/xaero/world-map/Multiplayer_minezada.dpdns.org" "$mc/xaero/minimap/Multiplayer_minezada.dpdns.org" "$mc/xaero/world-map/Novo mundo"
printf 'mundo-1\n' > "$mc/mundo-id.txt"
mkdir -p "$mc/config/xaero/minimap/profiles/entity_radar_categories"
printf '{"name": "gui.xaero_entity_category_hostile", "displayed": false}' > "$mc/config/xaero/minimap/default_radar_categories_client.json"
printf tudo > "$mc/config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json"
(cd "$mc" && MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh) || { echo "FALHOU: minezada.sh saiu com erro"; exit 1; }

# shellcheck disable=SC2034 # usado dentro do eval do confere
o="$mc/options.txt"
confere "idioma pt_br por padrao" 'grep -qx "lang:pt_br" "$o"'
confere "tecla nova onde estava sem tecla" 'grep -qx "key_key.pingwheel.ping_location:key.mouse.middle" "$o"'
confere "tecla no padrao do mod trocada" 'grep -qx "key_key.pickItem:key.mouse.5" "$o"'
confere "tecla escolhida pelo jogador mantida" 'grep -qx "key_gui.xaero_new_waypoint:key.keyboard.x" "$o"'
confere "3D Crops nas duas listas" '[ "$(grep -c "\"file/crops-3d(2).zip\"" "$o")" = 2 ]'
confere "pacotes embutidos ligados antes do pt-br" 'grep -q "^resourcePacks:.*\"vinery:bushy_leaves\",\"betterbeds:fancyconnectedbeds\".*\"file/minezada-pt-br\"]$" "$o" && ! grep -q "^incompatibleResourcePacks:.*vinery" "$o" && [ -e "$mc/.minezada-pacotes-1" ]'
confere "padroes: brilho maximo e sem pulo automatico" 'grep -qx "gamma:1.0" "$o" && grep -qx "autoJump:false" "$o" && [ -e "$mc/.minezada-padroes-1" ]'
confere "pt-br so no fim de resourcePacks" 'grep -q "^resourcePacks:.*\"file/x.zip\".*\"file/minezada-pt-br\"]$" "$o" && ! grep -q "^incompatibleResourcePacks:.*minezada-pt-br" "$o"'
confere "Distant Horizons: aviso desligado" 'grep -qx "showGarbageCollectorWarning = false" "$mc/config/DistantHorizons.toml"'
confere "JSON: livro do Alex desligado e resto intacto" 'grep -q "\"giveBookOnStartup\": false,$" "$mc/config/amc.json" && grep -q "\"outra\": 1" "$mc/config/amc.json"'
confere "TOML com espaco no nome" 'grep -q "\"Show Patreon message\" = false" "$mc/config/aether-common.toml"'
confere "Xaero sem aviso de versao" 'grep -qx "update_notifications = false" "$mc/config/xaero/minimap/client.cfg"'
confere "perfil antigo apagado" '[ ! -e "$mc/options-profiles/8 - FPS Maximo" ]'
confere "perfil novo mantido" '[ -d "$mc/options-profiles/6 - Shader" ]'
confere "shader que saiu vai para o Complementary" 'grep -qx "shaderPack=ComplementaryReimagined_r5.10.zip" "$mc/config/iris.properties"'
confere "perfil com dois zips do mesmo shader vai para o Complementary" 'grep -qx "shaderPack=ComplementaryReimagined_r5.10.zip" "$mc/options-profiles/6 - Shader/iris.properties"'
if [ "$(uname -s)" = "Darwin" ]; then
  confere "Mac: Distant Horizons desmarcado e jar apagado" 'grep -q "\"optionValue\":false" "$mc/packwiz.json" && [ ! -e "$mc/mods/DistantHorizons-2.0.jar" ]'
fi

# Rodar de novo nao duplica nada.
(cd "$mc" && MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh)
confere "segunda vez nao duplica o 3D Crops" '[ "$(grep -o "crops-3d(2).zip" "$o" | wc -l | tr -d " ")" = 2 ]'
confere "segunda vez nao duplica teclas" '[ "$(grep -c "^key_key.pingwheel.ping_location:" "$o")" = 1 ]'

confere "primeira vez: mapas do Xaero mantidos e id gravado" '[ -d "$mc/xaero/world-map/Multiplayer_minezada.dpdns.org" ] && grep -qx mundo-1 "$mc/.minezada-mundo-id"'
confere "radar do perfil vira o do pack, com monstros" 'grep -q "hostile.*true" "$mc/config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json"'
printf meu > "$mc/config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json"

# Mundo novo (resetar troca o mundo-id.txt): mapas de servidor saem, mundo sozinho fica.
mkdir -p "$mc/Distant_Horizons_server_data/x"
printf 'mundo-2\n' > "$mc/mundo-id.txt"
(cd "$mc" && MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh)
confere "mundo novo: mapas e marcadores do servidor apagados" '[ ! -e "$mc/xaero/world-map/Multiplayer_minezada.dpdns.org" ] && [ ! -e "$mc/xaero/minimap/Multiplayer_minezada.dpdns.org" ] && [ ! -e "$mc/Distant_Horizons_server_data" ]'
confere "mundo novo: mapa de mundo sozinho mantido e id novo" '[ -d "$mc/xaero/world-map/Novo mundo" ] && grep -qx mundo-2 "$mc/.minezada-mundo-id"'
confere "radar do jogador mantido na segunda vez" '[ "$(cat "$mc/config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json")" = meu ]'

# Pacote em zip vira pasta ligada; pasta do jogador fica; pasta de zip que saiu do pack some.
mkdir -p "$tmp/zipfonte" "$mc/resourcepacks/meu" "$mc/resourcepacks/velho"
printf '{}' > "$tmp/zipfonte/pack.mcmeta"
(cd "$tmp/zipfonte" && { zip -q "$mc/resourcepacks/p.zip" pack.mcmeta 2> /dev/null || jar cfM "$mc/resourcepacks/p.zip" pack.mcmeta; })
: > "$mc/resourcepacks/meu.zip"
printf '1 1\n' > "$mc/resourcepacks/velho/.minezada-zip"
# Pastas so leitura, como as de um zip do pack: a extraida antiga e atualizada e a que saiu e apagada.
mkdir -p "$mc/resourcepacks/p/trava" "$mc/resourcepacks/velho/trava"
printf '1 1\n' > "$mc/resourcepacks/p/.minezada-zip"
touch "$mc/resourcepacks/p/trava/antigo" "$mc/resourcepacks/velho/trava/antigo"
chmod 555 "$mc/resourcepacks/p/trava" "$mc/resourcepacks/velho/trava"
perl -pi -e 's/^resourcePacks:\[/resourcePacks:["file\/p.zip","file\/p",/; s/^incompatibleResourcePacks:\[/incompatibleResourcePacks:["file\/p.zip",/' "$o"
(cd "$mc" && MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh)
confere "zip extraido em pasta" '[ -f "$mc/resourcepacks/p/pack.mcmeta" ] && [ -f "$mc/resourcepacks/p/.minezada-zip" ]'
confere "pasta so leitura trocada na atualizacao" '[ ! -e "$mc/resourcepacks/p/trava" ]'
confere "opcoes apontam para a pasta, sem repetir" 'grep -q "^resourcePacks:\[\"file/p\"," "$o" && grep -q "^incompatibleResourcePacks:\[\"file/p\"," "$o" && ! grep -q "file/p.zip" "$o"'
confere "pasta do jogador mantida" '[ -d "$mc/resourcepacks/meu" ] && [ ! -e "$mc/resourcepacks/meu/.minezada-zip" ]'
confere "pasta de zip que saiu apagada" '[ ! -e "$mc/resourcepacks/velho" ]'

# Perfil pela memoria, so na primeira abertura.
primeira() { # memoria em MB, log de partida antiga (s/n)
  n="$tmp/novo-$1-$2/.minecraft"; mkdir -p "$n/logs"; cp -R "$raiz/modpack/arquivos/options-profiles" "$raiz/modpack/arquivos/minezada.sh" "$n/"
  printf 'lang:pt_br\nrenderDistance:10\n' > "$n/options.txt"; [ "$2" = n ] || : > "$n/logs/latest.log"
  (cd "$n" && MINEZADA_RAM_MB="$1" MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh)
  grep '^renderDistance:' "$n/options.txt" | tr '\n' ' '
}
confere "8 GB comeca no Minimo" '[ "$(primeira 8192 n)" = "renderDistance:4 " ]'
confere "12 GB comeca no Leve" '[ "$(primeira 12288 n)" = "renderDistance:6 " ]'
# BoccHUD: teclas de fabrica mudam uma vez; a que o jogador escolheu fica; sem config, nasce com as novas.
hud() { # nome, config inicial
  n="$tmp/hud-$1/.minecraft"; mkdir -p "$n/config"; cp "$raiz/modpack/arquivos/minezada.sh" "$n/"; echo 'lang:pt_br' > "$n/options.txt"
  [ -z "$2" ] || printf '%s\n' "$2" > "$n/config/minihud.json"
  (cd "$n" && MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh) > /dev/null
  grep -o '"keys": *"[^"]*"' "$n/config/minihud.json" | cut -d'"' -f4 | tr '\n' ' '
}
# shellcheck disable=SC2034  # usada dentro do confere
fab='{ "Generic": { "mainRenderingToggle": { "enabled": false, "hotkey": { "keys": "H" } }, "openConfigGui": { "keys": "H,C" } } }'
confere "BoccHUD: tecla de fabrica muda" '[ "$(hud fabrica "$fab")" = "F6 F8 " ]'
confere "BoccHUD: tecla escolhida fica" '[ "$(hud escolhida "$(printf %s "$fab" | sed s/\"H\"/\"J\"/)")" = "J F8 " ]'
confere "BoccHUD: sem config nasce com as novas" '[ "$(hud nova "")" = "F6 F8 " ]'
confere "16 GB fica como vem no pack" '[ "$(primeira 16384 n)" = "renderDistance:10 " ]'
confere "quem ja jogou fica com o que escolheu" '[ "$(primeira 8192 s)" = "renderDistance:10 " ]'

# Pecas do computador: envio em segundo plano para o worker.js de verdade, com o KV na memoria.
node "$raiz/scripts/testes/bot-pecas.mjs" "$tmp" &
no=$!
trap 'kill $no 2>/dev/null; rm -rf "$tmp"' EXIT
espera() { for _ in $(seq 1 100); do if eval "$1"; then return 0; fi; sleep 0.1; done; return 1; }
espera '[ -s "$tmp/porta" ]' || { echo "FALHOU: bot falso nao abriu"; exit 1; }
base="http://127.0.0.1:$(cat "$tmp/porta")"
abre() { (cd "$mc" && MINEZADA_BOT="$1" MINEZADA_SEM_PACKWIZ=1 INST_JAVA=/nada /bin/bash minezada.sh); }
confere "sem MINEZADA_BOT o teste nao envia" '[ ! -e "$mc/.minezada-enviado" ] && [ ! -e "$mc/.minezada-id" ]'

: > "$mc/sem-envio.txt"
abre "$base/computador"; sleep 1
confere "sem-envio.txt desliga" '[ ! -e "$tmp/pedidos" ] && [ ! -e "$mc/.minezada-id" ]'
rm "$mc/sem-envio.txt"
confere "internet desligada: abre igual" 'abre http://127.0.0.1:1/computador'
abre "$base/portal"; espera '[ -e "$tmp/pedidos" ]'; sleep 0.5
confere "resposta que nao e do bot nao conta como enviado" '[ ! -e "$mc/.minezada-enviado" ]'
SECONDS=0
abre "$base/preso"
confere "bot preso nao segura o jogo" '[ $SECONDS -lt 5 ]'

mkdir -p "$mc/logs" "$mc/options-profiles/2 - Leve"
printf 'renderDistance:6\r\nao:true\r\n' > "$mc/options-profiles/2 - Leve/options.txt"
printf 'enableShaders=false\nshaderPack=\n' > "$mc/options-profiles/2 - Leve/iris.properties"
printf 'enableShaders=false\nshaderPack=outro.zip\n' > "$mc/config/iris.properties"
printf 'renderDistance:6\nao:true\n' >> "$o"
printf "Can't keep up! 1\nCan't keep up! 2\n" > "$mc/logs/latest.log"
printf 'modpackVersion = "2026.1.2.3"\n' > "$mc/config/bcc-common.toml"
printf 'MaxMemAlloc=6144\n' > "$tmp/inst/instance.cfg"
abre "$base/computador"
confere "pecas aceitas pelo bot" 'espera "[ -s \"$mc/.minezada-enviado\" ]"'
cat "$mc/.minezada-enviado" || true
confere "perfil, memoria, pack, erro e atrasos" 'grep -q "\"jogo_mb\":6144,\"perfil\":\"2 - Leve\",\"pack\":\"2026.1.2.3\",\"erro\":true,\"atrasos\":2}" "$mc/.minezada-enviado"'
confere "processador, nucleos e memoria lidos" 'grep -qE "\"processador\":\"[^\"]+\",\"nucleos\":[1-9][0-9]*,\"ram_mb\":[1-9]" "$mc/.minezada-enviado"'
confere "sem nome do usuario nem do computador" '! grep -qiwF -e "$(id -un)" -e "$(hostname -s)" "$mc/.minezada-enviado"'
# shellcheck disable=SC2034 # usado dentro do eval do confere
antes="$(grep -c computador "$tmp/pedidos")"
abre "$base/computador"; sleep 2
confere "igual nao envia de novo" '[ "$(grep -c computador "$tmp/pedidos")" = "$antes" ]'
printf 'Stopping!\n' >> "$mc/logs/latest.log"
abre "$base/computador"
confere "mudou: envia de novo com o mesmo id" 'espera "grep -q erro.:false \"$mc/.minezada-enviado\"" && [ "$(cut -d" " -f1 "$tmp/gravado" | sort -u | wc -l | tr -d " ")" = 1 ]'

exit $falhou
