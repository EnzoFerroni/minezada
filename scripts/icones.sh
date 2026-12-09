#!/usr/bin/env bash
# Icones da pagina tirados das texturas do jogo (client.jar da 1.21.1).
# Nao ficam no repo: as texturas sao da Mojang. A Action gera na hora de publicar.
# Uso: scripts/icones.sh <client.jar> <pasta de saida>
set -euo pipefail
jar="$1"; saida="$2"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
unzip -q -o "$jar" 'assets/minecraft/textures/*' -d "$tmp"
t="$tmp/assets/minecraft/textures"
mkdir -p "$saida/mapa"
# nome na pagina | textura do jogo
while IFS='|' read -r nome tex; do
  # Texturas animadas sao uma tira vertical: fica o primeiro quadro.
  convert "$t/$tex.png" -crop 16x16+0+0 +repage "$saida/$nome.png"
done <<'L'
bandeira|item/map
barco|item/oak_boat
bau|block/barrel_side
bota|item/iron_boots
cama|block/red_wool
caveira|item/bone
coracao|gui/sprites/hud/heart/full
coracaoVazio|gui/sprites/hud/heart/container
coxa|gui/sprites/hud/food_full
coxaVazia|gui/sprites/hud/food_empty
diamante|item/diamond
esmeralda|item/emerald
espada|item/iron_sword
grama|block/grass_block_side
mesa|block/crafting_table_front
navio|item/oak_chest_boat
pata|item/lead
peixe|item/cod
pena|item/feather
picareta|item/iron_pickaxe
portal|block/nether_portal
relogio|item/clock_00
ruina|block/cracked_stone_bricks
templo|block/chiseled_sandstone
torre|item/crossbow_standby
vila|item/bell
waystone|block/lodestone_top
L
# Marcadores do mapa: icone de 24 px em um circulo escuro com borda clara, para nao sumir no terreno.
for n in bandeira caveira navio pata portal ruina templo torre vila waystone; do
  convert -size 36x36 xc:none -fill '#000000cc' -stroke '#ffffff' -strokewidth 2 -draw 'circle 18,18 18,2' \
    \( "$saida/$n.png" -filter point -resize 24x24 \) -gravity center -composite "$saida/mapa/$n.png"
done
