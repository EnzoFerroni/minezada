#!/bin/bash
# Roda antes de cada abertura do jogo (PreLaunchCommand da instancia, na pasta .minecraft).
# Vem pelo pack: uma mudanca aqui chega em todos sem rodar o comando de jogar de novo (vale a partir da
# abertura seguinte). Tudo entre chaves: o bash le o bloco inteiro antes de rodar, e o packwiz pode trocar
# este arquivo no meio. --cloudflared: so o passo do cloudflared (o jogar.sh usa na instalacao).
{
set -e
inst="$(cd .. && pwd)"
# Mac Apple Silicon: o Modflared so baixa o cloudflared Intel, que sem Rosetta da "Bad CPU type". Ele prefere
# o "cloudflared" do PATH, e o jogar.sh poe esta pasta no PATH do Prism (Env da instancia). Versao fixa com o
# SHA-256 do release oficial (a mesma do scripts/iniciar.sh).
if [ "$(uname -s)" = "Darwin" ] && [ "$(uname -m)" = "arm64" ] && [ "$(cat "$inst/bin/versao" 2>/dev/null)" != "2026.10.7" ]; then
  t="$(mktemp -d)"
  if curl -fsSL "https://github.com/cloudflare/cloudflared/releases/download/2026.10.7/cloudflared-darwin-arm64.tgz" -o "$t/cf.tgz" \
    && [ "$(shasum -a 256 "$t/cf.tgz" | awk '{print $1}')" = "3586ccf397e98e5f437e60e7c307ca6ac463e110580503af8bb8e6f9ebf831bd" ]; then
    mkdir -p "$inst/bin"
    tar -xzf "$t/cf.tgz" -C "$inst/bin" && chmod +x "$inst/bin/cloudflared" && echo 2026.10.7 > "$inst/bin/versao"
  fi
  rm -rf "$t"
fi
[ "${1:-}" != "--cloudflared" ] || exit 0
# Jogo em portugues por padrao: so quando ainda nao tem idioma (quem trocou para ingles continua em ingles).
grep -q "^lang:" options.txt 2>/dev/null || echo "lang:pt_br" >> options.txt
# Teclas do pack, trocadas so em quem ainda esta sem a tecla salva ou no padrao do mod (tecla padrao nova):
# Ping Wheel no botao do meio (o padrao e o lateral, que o trackpad nao tem) e o pegar bloco no lateral;
# shortcut: quem escolher de volta um padrao do mod perde a escolha na abertura seguinte; marcar a troca se alguem reclamar.
if [ -f options.txt ]; then
  while read -r k padrao nova; do
    atual="$(grep -m 1 "^$k:" options.txt || true)"
    if [ -z "$atual" ]; then
      echo "$k:$nova" >> options.txt
    elif [ "$atual" = "$k:$padrao" ]; then
      grep -v "^$k:" options.txt > options.txt.novo || true
      echo "$k:$nova" >> options.txt.novo
      mv options.txt.novo options.txt
    fi
  done <<'FIM'
key_key.pingwheel.ping_location key.mouse.5 key.mouse.middle
key_key.pickItem key.mouse.middle key.mouse.5
key_gui.xaero_new_waypoint key.keyboard.b key.keyboard.n
key_key.toms_storage.open_terminal key.keyboard.b key.keyboard.b:ALT
key_key.map_atlases.place_pin key.keyboard.b key.keyboard.b:SHIFT
key_key.map_atlases.open_minimap key.keyboard.m key.keyboard.m:ALT
key_key.jetpack.toggle_active.description key.keyboard.g key.keyboard.g:ALT
key_key.jetpack.toggle_hover.description key.keyboard.h key.keyboard.h:ALT
key_key.ad_astra.open_radio key.keyboard.r key.keyboard.r:ALT
key_iris.keybind.reload key.keyboard.r key.keyboard.unknown
key_supplementaries.keybind.quiver key.keyboard.v key.keyboard.v:ALT
key_key.bestinpack.open key.keyboard.b key.keyboard.i:ALT
key_key.ad_astra.toggle_suit_flight key.keyboard.v key.keyboard.v:SHIFT
key_key.aether.invisibility_toggle.desc key.keyboard.v key.keyboard.j
key_key.deep_aether.toggle_skyjade_transparency key.keyboard.v key.keyboard.unknown
key_key.corpse.death_history key.keyboard.u key.keyboard.u:ALT
key_iris.keybind.toggleShaders key.keyboard.k:ALT key.keyboard.k
key_key.emotecraft.fastchoose key.keyboard.b key.keyboard.period
key_gui.xaero_pac_key_open_menu key.keyboard.apostrophe key.keyboard.comma
key_key.mekanism.chest_mode key.keyboard.g key.keyboard.g:SHIFT
key_gui.xaero_pac_key_open_party_screen key.keyboard.g key.keyboard.comma:SHIFT
key_key.adorablehamsterpets.throw_hamster key.keyboard.g key.keyboard.semicolon
key_key.buildinggadgets2.settings_menu key.keyboard.g key.keyboard.y:SHIFT
key_aperture_innovations.portal_gun.pick_up key.keyboard.g key.keyboard.o:SHIFT
key_key.fieldguide.open key.keyboard.b key.keyboard.f:ALT
key_key.bestiary.open key.keyboard.b key.keyboard.unknown
key_key.mekanism.feet_mode key.keyboard.b key.keyboard.unknown
key_key.buildprint.open key.keyboard.b key.keyboard.p:ALT
key_key.deeperdarker.boost key.keyboard.b key.keyboard.x:SHIFT
key_key.camping.open key.keyboard.b key.keyboard.c:ALT
key_key.buildinggadgets2.anchor key.keyboard.h key.keyboard.h:SHIFT
key_key.mekanism.key_hud key.keyboard.h key.keyboard.unknown
key_key.buildprint.editor_card key.keyboard.h key.keyboard.unknown
key_key.tobacconistmod.smoke_mouth_item key.keyboard.h key.keyboard.unknown
key_key.hats.open_menu key.keyboard.h key.keyboard.apostrophe
key_key.saveToolbarActivator key.keyboard.c key.keyboard.unknown
key_key.easy_villagers.cycle_trades key.keyboard.c key.keyboard.unknown
key_key.sophisticatedbackpacks.inventory_interaction key.keyboard.c key.keyboard.unknown
key_key.twilightforest.item_display_map_cycle key.keyboard.c key.keyboard.unknown
key_key.easy_villagers.pick_up key.keyboard.v key.keyboard.unknown
key_key.mekanism.head_mode key.keyboard.v key.keyboard.unknown
key_key.twilightforest.swap_hotbar key.keyboard.v key.keyboard.unknown
key_key.deeperdarker.transmit key.keyboard.v key.keyboard.unknown
key_key.dungeonconfig.open key.keyboard.k key.keyboard.unknown
key_key.justenoughstructures.open key.keyboard.k key.keyboard.unknown
key_key.buildprint.focus_held key.keyboard.k key.keyboard.unknown
key_aperture_innovations.portal_gun.reset key.keyboard.r key.keyboard.unknown
key_key.buildinggadgets2.range key.keyboard.r key.keyboard.r:SHIFT
key_key.createrailwaysnavigator.route_overlay_options key.keyboard.r key.keyboard.unknown
key_key.buildprint.editor key.keyboard.g key.keyboard.unknown
key_key.mekanism.legs_mode key.keyboard.j key.keyboard.unknown
key_key.buildprint.materials key.keyboard.j key.keyboard.unknown
key_key.mekanism.mode key.keyboard.n key.keyboard.n:ALT
key_key.buildprint.assist key.keyboard.n key.keyboard.unknown
key_key.shouldersurfing.swap_shoulder key.keyboard.u key.keyboard.unknown
key_key.buildinggadgets2.undo key.keyboard.u key.keyboard.u:SHIFT
key_ec_ad.armor key.keyboard.i key.keyboard.i:SHIFT
key_key.buildprint.slice_up key.keyboard.period key.keyboard.unknown
key_key.buildprint.slice_down key.keyboard.comma key.keyboard.unknown
key_key.twilightforest.zoom key.keyboard.z key.keyboard.unknown
key_key.shouldersurfing.free_look key.keyboard.left.alt key.keyboard.unknown
key_key.tconstruct.helmet_interact key.keyboard.z key.keyboard.z:ALT
key_key.tconstruct.leggings_interact key.keyboard.i key.keyboard.z:SHIFT
key_key.create_sa.increase_reach key.keyboard.up key.keyboard.up:SHIFT
key_key.create_sa.decrease_reach key.keyboard.down key.keyboard.down:SHIFT
FIM
  # Padroes recomendados, uma vez so por jogador (marcador): brilho no maximo, sem pulo automatico, dica avancada nos itens.
  # Depois disso o jogador muda e fica como ele deixou.
  if [ ! -e .minezada-padroes-1 ]; then
    for p in gamma:1.0 autoJump:false advancedItemTooltips:true; do
      grep -v "^${p%%:*}:" options.txt > options.txt.novo || true
      echo "$p" >> options.txt.novo
      mv options.txt.novo options.txt
    done
    : > .minezada-padroes-1
  fi
  # Pacote de traducao minezada-pt-br sempre ligado. Pacotes feitos para outra versao (3D Crops, pack_format 55; Deep Aether Tooltips): o jogo tira da
  # lista a cada abertura, a menos que o nome conste tambem em incompatibleResourcePacks. Garante nas duas listas.
  # Nome do zip do 3D Crops pelo packwiz.json, porque ele muda quando o mod atualiza.
  # shortcut: o packwiz.json e da abertura anterior; quando o nome muda, o pacote volta so na abertura seguinte.
  crops="$(sed -nE 's#.*"resourcepacks/3d-crops\.pw\.toml":\{([^{}]|\{[^}]*\})*"cachedLocation":"resourcepacks/([^"]*)".*#\2#p' packwiz.json 2>/dev/null)" || true
  # minezada-pt-br sai das duas listas e o laco poe de volta so no fim de resourcePacks (o ultimo da lista vence os outros pacotes
  # de traducao). Pacote compativel nas duas listas: o jogo tira de incompatibleResourcePacks e NAO liga naquela sessao.
  sed -E '/^(resourcePacks|incompatibleResourcePacks):/{s/,"file\/minezada-pt-br"//;s/"file\/minezada-pt-br",?//;}' options.txt > options.txt.novo && mv options.txt.novo options.txt
  # Pacotes embutidos em mods, ligados uma vez so por jogador (marcador): folhas cheias do Vinery e camas que se juntam.
  embutidos=""; [ -e .minezada-pacotes-1 ] || { embutidos='vinery:bushy_leaves betterbeds:fancyconnectedbeds'; : > .minezada-pacotes-1; }
  for k in resourcePacks incompatibleResourcePacks; do
    # shellcheck disable=SC2086 # a lista de embutidos e separada por espaco de proposito
    for p in ${crops:+"file/$crops"} 'builtin/client/deep_aether_tooltips' $embutidos 'file/minezada-pt-br'; do
      if [ "$k" != resourcePacks ]; then case "$p" in file/minezada-pt-br|vinery:*|betterbeds:*) continue ;; esac; fi
      atual="$(grep -m 1 "^$k:" options.txt || true)"
      if [ -z "$atual" ]; then
        echo "$k:[\"$p\"]" >> options.txt
      else
        case "$atual" in
          *"\"$p\""*) ;;
          *) grep -v "^$k:" options.txt > options.txt.novo || true
             echo "$atual" | sed -e '/\[\]$/!s|\]$|,"'"$p"'"]|' -e 's|\[\]$|["'"$p"'"]|' >> options.txt.novo
             mv options.txt.novo options.txt ;;
        esac
      fi
    done
  done
fi
# Avisos dos mods que so atrapalham (arquivo, opcao, valor). O servidor tem os mesmos em server-config.
# Distant Horizons: avisos no chat de garbage collector (o ZGC que ele sugere gasta mais memoria nos PCs fracos),
# distancia de renderizacao alta e pouca memoria. Terralith: mensagem de boas-vindas.
# Hamster: sino de novidades e livro entregue na mao; o aviso de "sem livro" vem uma vez, no tempo maximo (5 min).
# Alex's Mobs: livro na mao ao entrar. Aether: Patreon. CodxLib, Xaero: versao nova. Supplementaries: avisos ao abrir.
# BestInPack: dentro de telas o mod ignora o Alt, e digitar "i" em uma busca abria ele. Alt+I fora delas continua.
# Vale para TOML (opcao = valor) e JSON ("opcao": valor).
while IFS='|' read -r arq opcao valor; do
  [ ! -f "$arq" ] || OPCAO="$opcao" VALOR="$valor" perl -pi -e 's/^(\s*"?\Q$ENV{OPCAO}\E"?\s*[=:]\s*)[^\r\n,]*/$1$ENV{VALOR}/' "$arq"
done <<'FIM'
config/DistantHorizons.toml|showGarbageCollectorWarning|false
config/DistantHorizons.toml|showHighVanillaRenderDistanceWarning|false
config/DistantHorizons.toml|showLowMemoryWarningOnStartup|false
config/DistantHorizons.toml|showPoolInsufficientMemoryWarning|false
config/terralith.json|intro_message|false
config/spark/config.json|backgroundProfiler|false
config/jei/client/jei-client.ini|tooltipSearchMode|DISABLED
config/jei/client/default/jei-client.ini|tooltipSearchMode|DISABLED
config/minihud.json|hudAlignment|"top_right"
config/bestinpack/bestinpack.json|keyConflictWarning|false
config/bestinpack/bestinpack.json|welcomeMessage|false
config/bestinpack/bestinpack.json|openKeyInMenus|false
config/adorablehamsterpets/ui.toml|enableNotificationIcons|false
config/adorablehamsterpets/ui.toml|serverDisableAnnouncements|true
config/adorablehamsterpets/ui.toml|enableAutoGuidebookDelivery|false
config/adorablehamsterpets/ui.toml|enableAutoGuidebookDeliveryFallback|false
config/amc.json|giveBookOnStartup|false
config/tconstruct-common.toml|shouldSpawnWithTinkersBook|false
config/aether-common.toml|Show Patreon message|false
config/codxlib.json|updateNotifications|false
config/supplementaries-common.toml|sanity_checks_messages|false
config/xaero/minimap/client.cfg|update_notifications|false
config/xaero/world-map/client.cfg|update_notifications|false
config/xaero/minimap/client.cfg|differentiate_by_server_address|false
config/xaero/world-map/client.cfg|differentiate_by_server_address|false
config/xaero/minimap/profiles/default.cfg|discovered_waystone_waypoints|true
config/xaero/minimap/profiles/default.cfg|other_waystone_waypoints|true
FIM
# Hamster: com este nome na lista, o mod nunca avisa que falta o livro. Fora da tabela: a lista pode ter virgula.
[ ! -f config/adorablehamsterpets/ui.toml ] || perl -pi -e 's/^(playersWhoHaveSeenGuidebookWarning\s*=\s*)\[[^\]\r\n]*\]/$1\[ "john_wayne" ]/' config/adorablehamsterpets/ui.toml
# Xaero sem separar por endereco: mapa e pontos iguais pelo Cloudflare, playit ou IP local (pasta "Multiplayer_Any Address";
# cada mundo continua separado la dentro). Uma vez por jogador, junta la o que ele tinha por qualquer endereco antigo,
# sem sobrescrever o que ja existe (quem entrou pelo playit ou IP local perdia o mapa).
if [ ! -f .minezada-xaero-2 ]; then
  for d in minimap world-map; do
    for velho in "xaero/$d"/Multiplayer_*; do
      [ -d "$velho" ] && [ "$velho" != "xaero/$d/Multiplayer_Any Address" ] || continue
      mkdir -p "xaero/$d/Multiplayer_Any Address"
      cp -Rn "$velho/." "xaero/$d/Multiplayer_Any Address/" 2>/dev/null || true
    done
  done
  : > .minezada-xaero-2
fi
# Uma vez por jogador: tira pontos repetidos (mesma posicao no mesmo conjunto). O mod de compatibilidade das
# waystones, que saiu, mandava o mesmo ponto de novo a cada ativacao.
if [ ! -f .minezada-pontos-1 ]; then
  find xaero/minimap -name '*.txt' -path '*dim%*' 2>/dev/null | while IFS= read -r f; do
    awk -F: '!/^waypoint:/ { print; next } { k = $4 ":" $5 ":" $6 ":" $10; if (!(k in visto)) { visto[k] = 1; print } }' "$f" > "$f.novo" \
      && mv -f "$f.novo" "$f"
  done
  : > .minezada-pontos-1
fi
# Mac: a janela de carregamento do NeoForge deixa o jogo desenhado em 1/4 da janela (tela Retina). Sem ela fica certo.
# Na primeira abertura o arquivo ainda nao existe: o NeoForge completa o resto das opcoes.
if [ "$(uname -s)" = "Darwin" ]; then
  if [ -f config/fml.toml ]; then
    perl -pi -e 's/^(\s*earlyWindowControl\s*=\s*).*/${1}false/' config/fml.toml
  else
    mkdir -p config && echo 'earlyWindowControl = false' > config/fml.toml
  fi
fi
# ModernFix carrega texturas e modelos so quando precisa: ~0,6 GB a menos de memoria, mesmo FPS. Linha do jogador vale.
if ! grep -q '^[[:space:]]*mixin\.perf\.dynamic_resources' config/modernfix-mixins.properties 2>/dev/null; then
  mkdir -p config
  f=config/modernfix-mixins.properties
  [ -s "$f" ] && [ -n "$(tail -c1 "$f")" ] && echo >> "$f"
  echo 'mixin.perf.dynamic_resources=true' >> "$f"
fi
# Primeira abertura em computador com pouca memoria: comeca no perfil que cabe nele. Mesmos limites do jogar.sh.
# Quem ja abriu o jogo fica com o que escolheu.
if [ ! -e .minezada-perfil-1 ]; then
  mb="${MINEZADA_RAM_MB:-$(($(sysctl -n hw.memsize 2>/dev/null || echo 0) / 1048576))}"
  [ "$mb" -gt 0 ] || mb="$(awk '/^MemTotal:/ { print int($2 / 1024) }' /proc/meminfo 2>/dev/null || echo 0)"
  p=''
  if [ "${mb:-0}" -gt 0 ] && [ "$mb" -lt 11264 ]; then p='1 - Minimo'; elif [ "${mb:-0}" -gt 0 ] && [ "$mb" -lt 15360 ]; then p='2 - Leve'; fi
  if [ -n "$p" ] && [ ! -e logs/latest.log ] && [ ! -e config/iris.properties ] && [ -f "options-profiles/$p/options.txt" ]; then
    { tr -d '\r' < "options-profiles/$p/options.txt"; echo; tr -d '\r' < options.txt; } | awk -F: 'NF && !($1 in visto) { visto[$1] = 1; print }' > options.novo \
      && mv -f options.novo options.txt
  fi
  : > .minezada-perfil-1
fi
# Na primeira abertura (instancia sem Java escolhido) o Prism passa a pasta de dados dele em INST_JAVA: usa o Java
# que ele baixou la dentro.
java="${INST_JAVA:-}"
[ -f "$java" ] || java="$(ls "${INST_JAVA:-/nada}"/java/*/bin/java "${INST_JAVA:-/nada}"/java/*/*/Contents/Home/bin/java 2>/dev/null | head -n 1)"
[ -n "$java" ] || java=java
# Pack pelo link do commit mais novo: o link do main fica ate 5 min velho no cache do GitHub depois de um push.
ref="$(curl -fsSL --max-time 10 -H 'Accept: application/vnd.github.sha' https://api.github.com/repos/EnzoFerroni/minezada/commits/main 2>/dev/null || true)"
case "$ref" in *[!0-9a-f]* | "") ref=main ;; esac
[ ${#ref} -eq 40 ] || ref=main
pack="https://raw.githubusercontent.com/EnzoFerroni/minezada/$ref/modpack/pack/pack.toml"
# -t 0: sem a espera de 10 s do "Reconfigure optional mods?". Opcional novo continua abrindo a lista.
# Sem internet o jogo abre com os mods que ja tem (com erro aqui o Prism cancelaria a abertura).
# pack.toml igual ao da ultima atualizacao (hash no packwiz.json): pula o Java do packwiz (~8 s).
# shortcut: arquivo de mod apagado a mao so volta quando o pack mudar; o jogar.sh reinstala se precisar.
h="$(curl -fsSL --max-time 10 "$pack" 2>/dev/null | shasum -a 256 2>/dev/null | awk '{print $1}')" || h=
salvo="$(sed -nE 's/.*"packFileHash":\{"type":"sha256","value":"([0-9a-f]{64})".*/\1/p' packwiz.json 2>/dev/null)" || salvo=
antes="$(cksum < "$0")"
[ -n "${MINEZADA_SEM_PACKWIZ:-}" ] || { [ -n "$h" ] && [ "$h" = "$salvo" ]; } || "$java" -jar packwiz-installer-bootstrap.jar --bootstrap-no-update --bootstrap-main-jar packwiz-installer.jar -t 0 "$pack" \
  || echo "AVISO: pack nao atualizado (sem internet?). Abrindo com os mods atuais." >&2
# O packwiz trouxe uma versao nova deste script: roda ela agora (teclas e ajustes novos ja nesta abertura). Uma vez so.
if [ -z "${MINEZADA_DE_NOVO:-}" ] && [ "$(cksum < "$0")" != "$antes" ]; then MINEZADA_DE_NOVO=1 exec bash "$0" "$@"; fi
# Mundo novo no servidor (scripts/resetar troca o mundo-id.txt): mapas e marcadores do Xaero e cache do DH do
# mundo velho saem, senao aparecem por cima do novo. Na primeira vez so grava o id.
# shortcut: apaga os mapas de todo servidor (Multiplayer_*), nao so o Minezada; serve enquanto o pack e so dele.
if [ -f mundo-id.txt ]; then
  id="$(tr -d '[:space:]' < mundo-id.txt)"
  id_salvo="$(tr -d '[:space:]' < .minezada-mundo-id 2>/dev/null || true)"
  if [ -n "$id_salvo" ] && [ "$id" != "$id_salvo" ]; then
    rm -rf xaero/world-map/Multiplayer_* xaero/minimap/Multiplayer_* Distant_Horizons_server_data
  fi
  printf '%s\n' "$id" > .minezada-mundo-id
fi
# Radar do minimapa so com jogadores: o Xaero copia o default para o perfil uma vez so, entao quem instalou antes
# ficava com todos os bichos. Copia uma vez; depois o jogador muda o que quiser no perfil.
radar=config/xaero/minimap/default_radar_categories_client.json
if [ -f "$radar" ] && [ ! -f .minezada-radar-1 ]; then
  mkdir -p config/xaero/minimap/profiles/entity_radar_categories
  cp "$radar" config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json
  : > .minezada-radar-1
fi
# Uma vez por jogador: bichos e monstros voltam ao radar (pontos; jogadores continuam com a cabeca).
if [ ! -f .minezada-radar-2 ]; then
  for f in "$radar" config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json; do
    [ ! -f "$f" ] || perl -0pi -e 's/("name":\s*"gui\.xaero_entity_category_(?:hostile|friendly)".*?"displayed":\s*)false/${1}true/sg' "$f"
  done
  : > .minezada-radar-2
fi
# Perfis que sairam do pack (o packwiz nao apaga arquivo com preserve). Em 26/11 a escala virou 1 a 7 para PC e Mac.
for p in "Shader - Sildurs Vibrant" "Shader - Super Duper Vanilla" "Shader - Miniature" "PC - Solas" "PC - Rethinking Voxels" \
  "3 - Equilibrado" "5 - Bonito Shader" "6 - Muito Alto Shader" "7 - Ultra Shader" "8 - FPS Maximo" "9 - Bateria" \
  "Mac 1 - Leve 8GB" "Mac 2 - Equilibrado" "Mac 3 - Alto Pro Max" "Mac 4 - Shader Leve" "Mac 5 - Shader Bonito" \
  "Mac 6 - Shader Realista" "Mac 7 - Bateria" "Shader - BSL" "PC - Photon" "PC - Bliss"; do
  rm -rf "options-profiles/$p"
done
# Mac: Distant Horizons sempre desligado (fechou o jogo em um M4 e impede os shaders de abrir), mesmo que
# alguem marque na lista de opcionais. A escolha salva no packwiz.json evita baixar de novo.
if [ "$(uname -s)" = "Darwin" ]; then
  perl -pi -e 's/("mods\/distanthorizons\.pw\.toml":\{.*?"optionValue":)true/${1}false/' packwiz.json
  rm -f mods/DistantHorizons-*.jar
fi
# Uma vez por jogador: BoccHUD em F6 e F8. O H de fabrica tambem abre os acessorios, e o C e o zoom.
if [ ! -f .minezada-hud-1 ]; then
  if [ -f config/minihud.json ]; then
    perl -0pi -e 's/("mainRenderingToggle":\s*\{[^}]*?"keys":\s*)"H"/${1}"F6"/; s/("openConfigGui":\s*\{\s*"keys":\s*)"H,C"/${1}"F8"/' config/minihud.json
  else
    mkdir -p config
    printf '%s\n' '{"Generic":{"mainRenderingToggle":{"enabled":true,"hotkey":{"keys":"F6"}},"openConfigGui":{"keys":"F8"},"hudAlignment":"top_right"},"config_version":1}' > config/minihud.json
  fi
  : > .minezada-hud-1
fi
# Shader atualizado muda o nome do zip: o iris.properties atual e o dos perfis (preserve) passam para o zip novo.
for f in config/iris.properties options-profiles/*/iris.properties; do
  [ -f "$f" ] || continue
  velho="$(sed -n 's/^shaderPack=//p' "$f" | head -n 1 | tr -d '\r')"
  { [ -n "$velho" ] && [ ! -e "shaderpacks/$velho" ]; } || continue
  base="$(printf '%s' "$velho" | perl -ne 'print $1 if /^(.+?)[_-][vr]?\d/')"
  set -- shaderpacks/"${base:-sem-nome}"*
  # Shader que saiu do pack: vai para o Complementary Reimagined (o mais testado no Mac) em vez de ficar sem shader.
  { [ $# -eq 1 ] && [ -e "$1" ]; } || set -- shaderpacks/ComplementaryReimagined*.zip
  { [ $# -eq 1 ] && [ -e "$1" ]; } || continue
  VELHO="$velho" NOVO="${1#shaderpacks/}" perl -pi -e 's/^shaderPack=\Q$ENV{VELHO}\E(?=\r?$)/shaderPack=$ENV{NOVO}/' "$f"
done
# Pacote de recursos em zip: o jogo percorre o zip inteiro a cada busca de recurso (a abertura caiu de 129 s para 59 s
# no PC com os pacotes em pasta). Extrai cada zip do pack em uma pasta ao lado (de novo so quando o zip muda) e liga a pasta.
# Pasta de mesmo nome sem a marca .minezada-zip e do jogador: fica como esta. Sem unzip, fica o zip.
# Ha zip com pastas so leitura, e o rm parava no meio: libera a escrita antes de apagar.
apaga_pasta() { [ ! -e "$1" ] || chmod -R u+w "$1"; rm -rf "$1"; }
if command -v unzip > /dev/null; then
  for z in resourcepacks/*.zip; do
    [ -f "$z" ] || continue
    d="${z%.zip}"
    marca="$(perl -e '@s = stat shift; print "$s[7] $s[9]"' "$z")"
    if [ -e "$d" ] && [ ! -f "$d/.minezada-zip" ]; then continue; fi
    if [ "$(cat "$d/.minezada-zip" 2>/dev/null)" != "$marca" ]; then
      apaga_pasta "$d"
      if unzip -q -o "$z" -d "$d" > /dev/null 2>&1; then printf '%s\n' "$marca" > "$d/.minezada-zip"; else apaga_pasta "$d"; continue; fi
    fi
    # Troca "file/X.zip" por "file/X" nas duas listas e tira repetido.
    [ -f options.txt ] && Z="file/${z#resourcepacks/}" D="file/${d#resourcepacks/}" perl -pi -e '
      next unless /^(resourcePacks|incompatibleResourcePacks):\[/;
      s/"\Q$ENV{Z}\E"/"$ENV{D}"/g; my %v; s/("(?:[^"\\]|\\.)*")(,?)/$v{$1}++ ? "" : "$1$2"/ge; s/,\]/]/; s/\[,/[/' options.txt
  done
  # Pasta extraida de um zip que saiu do pack.
  for d in resourcepacks/*/; do
    d="${d%/}"
    if [ -f "$d/.minezada-zip" ] && [ ! -f "$d.zip" ]; then apaga_pasta "$d"; fi
  done
fi
# Pecas do computador para o bot (so o dono ve), para ajustar o pack a quem joga. Sem nick, nome do computador, pastas ou
# numero de serie. Desliga com um arquivo sem-envio.txt nesta pasta. Formato conferido em bot/worker.js; o minezada.ps1 manda igual.
bot="${MINEZADA_BOT:-}"
[ -n "$bot${CI:-}${MINEZADA_SEM_PACKWIZ:-}" ] || bot=https://bot.minezada.dpdns.org/computador
if [ -n "$bot" ] && [ ! -e sem-envio.txt ]; then
  # Log e opcoes antes de o jogo abrir, porque ele troca o log.
  erro=null atrasos=null
  if [ -f logs/latest.log ]; then
    erro=true
    ! grep -q 'Stopping!' logs/latest.log || erro=false
    atrasos="$(grep -c "Can't keep up" logs/latest.log || true)"
  fi
  shader() { tr -d '\r' < "$1" 2>/dev/null | awk -F= '$1 == "enableShaders" { e = $2 } $1 == "shaderPack" { s = $2 } END { print (e == "true") ? s : "" }'; }
  perfil=personalizado
  for p in options-profiles/*/; do
    [ -f "$p/options.txt" ] && [ -f "$p/iris.properties" ] || continue
    if [ -z "$(tr -d '\r' < "$p/options.txt" | grep -vxFf <(tr -d '\r' < options.txt))" ] \
      && [ "$(shader "$p/iris.properties")" = "$(shader config/iris.properties)" ]; then perfil="$(basename "$p")"; break; fi
  done
  (
    set +e
    export LC_ALL=C
    texto() { tr '[]\n' '() ' | tr -cd 'A-Za-z0-9 ._,()@+/-' | sed 's/  */ /g; s/^ //' | cut -c1-80 | sed 's/ $//'; }
    numero() { case "$1" in '' | *[!0-9]*) echo 0 ;; *) echo "$1" ;; esac; }
    if [ "$(uname -s)" = "Darwin" ]; then
      sistema="macOS $(sw_vers -productVersion)"
      cpu="$(sysctl -n machdep.cpu.brand_string)"
      nucleos="$(sysctl -n hw.logicalcpu)"
      ram="$(($(sysctl -n hw.memsize) / 1048576))"
      telas="$(system_profiler SPDisplaysDataType)"
      video="$(printf '%s\n' "$telas" | sed -n 's/^ *Chipset Model: //p')"
      tela="$(printf '%s\n' "$telas" | awk '/Resolution:/ { r = $2 "x" $4; if (!t) t = r } /Main Display: Yes/ { t = r } END { print t }')"
    else
      sistema="$(. /etc/os-release && echo "$PRETTY_NAME")"
      cpu="$(sed -n 's/^model name[^:]*: //p' /proc/cpuinfo | head -n 1)"
      nucleos="$(getconf _NPROCESSORS_ONLN)"
      ram="$(awk '/^MemTotal:/ { print int($2 / 1024) }' /proc/meminfo)"
      video="$(lspci | sed -nE 's/^.*(VGA compatible|3D|Display) controller: //p')"
      tela="$(cat /sys/class/drm/*/modes | head -n 1)"
    fi
    case "$tela" in *[!0-9x]* | x* | *x | *x*x*) tela='' ;; esac
    grep -qE '^[0-9a-f]{32}$' .minezada-id || od -An -N16 -tx1 /dev/urandom | tr -d ' \n' > .minezada-id
    corpo="$(printf '{"v":1,"id":"%s","sistema":"%s","processador":"%s","nucleos":%s,"ram_mb":%s,"video":"%s","disco_livre_gb":%s,"tela":"%s","jogo_mb":%s,"perfil":"%s","pack":"%s","erro":%s,"atrasos":%s}' \
      "$(cat .minezada-id)" "$(echo "$sistema $(uname -m)" | texto)" "$(echo "$cpu" | texto)" "$(numero "$nucleos")" "$(numero "$ram")" \
      "$(echo "$video" | awk 'NF { printf "%s%s", s, $0; s = " + " }' | texto)" "$(df -Pk . | awk 'NR == 2 { print int($4 / 10485760) * 10 }')" "$tela" \
      "$(numero "$(sed -n 's/^MaxMemAlloc=//p' "$inst/instance.cfg" | tr -d '\r')")" "$(echo "$perfil" | texto)" \
      "$(sed -n 's/^modpackVersion = "\([0-9.]*\)".*/\1/p' config/bcc-common.toml)" "$erro" "$atrasos")"
    # Igual ao ultimo aceito: so de novo depois de 30 dias (o bot esquece quem some por 90).
    if [ "$(cat .minezada-enviado)" = "$corpo" ] && [ -n "$(find .minezada-enviado -mtime -30)" ]; then exit; fi
    [ "$(curl -s --max-time 8 -o /dev/null -w '%{http_code}' -H 'content-type: application/json' --data "$corpo" "$bot")" = 204 ] \
      && printf '%s\n' "$corpo" > .minezada-enviado
  ) < /dev/null > /dev/null 2>&1 &
fi
exit 0
}
