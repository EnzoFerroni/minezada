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
bota|item/iron_boots
caveira|item/bone
coracao|gui/sprites/hud/heart/full
coracaoVazio|gui/sprites/hud/heart/container
coxa|gui/sprites/hud/food_full
coxaVazia|gui/sprites/hud/food_empty
diamante|item/diamond
disco|item/music_disc_cat
bolo|item/cake
funil|item/hopper
livro|item/enchanted_book
totem|item/totem_of_undying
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
# Bau e cama no jogo sao modelos 3D: monta a frente do bau e a cama de lado com as texturas deles.
e="$t/entity"
convert \( "$e/chest/normal.png" -crop 14x5+42+14 +repage \) \( "$e/chest/normal.png" -crop 14x10+42+33 +repage \) -append \
  \( "$e/chest/normal.png" -crop 2x4+1+1 +repage \) -geometry +6+2 -composite -background none -gravity center -extent 16x16 "$saida/bau.png"
convert \( "$e/bed/red.png" -crop 16x16+6+6 +repage \) \( "$e/bed/red.png" -crop 16x16+6+28 +repage \) -append -rotate -90 \
  -filter point -resize '16x7!' "$tmp/topo.png"
convert -size 16x16 xc:none "$tmp/topo.png" -geometry +0+3 -composite \
  \( "$e/bed/red.png" -crop 16x3+22+22 +repage \) -geometry +0+10 -composite \
  \( "$e/bed/red.png" -crop 2x3+50+3 +repage \) -geometry +0+13 -composite \
  \( "$e/bed/red.png" -crop 2x3+50+3 +repage \) -geometry +14+13 -composite "$saida/cama.png"
# Marcadores do mapa: icone de 32 px em um circulo escuro com borda dourada e sombra, para nao sumir no terreno.
for n in bandeira caveira navio pata portal ruina templo torre vila waystone; do
  convert -size 48x48 xc:none -fill '#00000066' -draw 'circle 25,26 25,5' -blur 0x1.5 \
    -fill '#1e1e1e' -stroke '#ffd84a' -strokewidth 3 -draw 'circle 24,24 24,4' \
    \( "$saida/$n.png" -filter point -resize 32x32 \) -gravity center -composite "$saida/mapa/$n.png"
done
