# Roda antes de cada abertura do jogo (PreLaunchCommand da instancia, na pasta .minecraft).
# Vem pelo pack: uma mudanca aqui chega em todos sem rodar o comando de jogar de novo (vale a partir da
# mesma abertura: depois do packwiz, se este arquivo mudou, ele roda de novo a versao nova).
# java.exe no lugar do javaw.exe: o PowerShell so espera programa de console terminar. (Start-Process -Wait
# da "Acesso negado" quando o Prism roda este script.)
# Segunda metade do envio das pecas (fim deste arquivo): roda sozinha, em segundo plano, com o jogo ja abrindo.
if ($env:MINEZADA_PECAS) {
    [Net.ServicePointManager]::SecurityProtocol = 'Tls12'  # Windows 10 antigo comeca no TLS 1.0
    $erro, $atrasos, $perfil = $env:MINEZADA_PECAS.Split('|')
    function Texto($s) { $x = (("$s" -replace '\[', '(' -replace '\]', ')' -replace '[^A-Za-z0-9 ._,()@+/-]', '') -replace ' +', ' ').Trim(); $x.Substring(0, [Math]::Min(80, $x.Length)).Trim() }
    function Linha($arquivo, $re) { if ((Test-Path $arquivo) -and [IO.File]::ReadAllText((Resolve-Path $arquivo)) -match $re) { $matches[1] } else { '' } }
    $so = Get-CimInstance Win32_OperatingSystem
    $cpu = @(Get-CimInstance Win32_Processor)
    $placas = @(Get-CimInstance Win32_VideoController)
    $tela = $placas | Where-Object CurrentHorizontalResolution | Select-Object -First 1
    if (-not (Test-Path .minezada-id) -or [IO.File]::ReadAllText("$PWD\.minezada-id") -cnotmatch '^[0-9a-f]{32}\z') { [IO.File]::WriteAllText("$PWD\.minezada-id", [Guid]::NewGuid().ToString('N')) }
    $corpo = '{{"v":1,"id":"{0}","sistema":"{1}","processador":"{2}","nucleos":{3},"ram_mb":{4},"video":"{5}","disco_livre_gb":{6},"tela":"{7}","jogo_mb":{8},"perfil":"{9}","pack":"{10}","erro":{11},"atrasos":{12}}}' -f
        [IO.File]::ReadAllText("$PWD\.minezada-id"), (Texto "$($so.Caption) $($so.Version) $env:PROCESSOR_ARCHITECTURE"), (Texto $cpu[0].Name),
        [Environment]::ProcessorCount, [int][Math]::Floor($so.TotalVisibleMemorySize / 1024), (Texto (@($placas | ForEach-Object Name) -join ' + ')),
        ([int][Math]::Floor((Get-Item .).PSDrive.Free / 10GB) * 10), $(if ($tela) { "$($tela.CurrentHorizontalResolution)x$($tela.CurrentVerticalResolution)" }),
        [int](Linha ..\instance.cfg '(?m)^MaxMemAlloc=(\d+)'), (Texto $perfil), (Linha config\bcc-common.toml '(?m)^modpackVersion = "([0-9.]*)"'), $erro, $atrasos
    # Igual ao ultimo aceito: so de novo depois de 30 dias (o bot esquece quem some por 90).
    $ja = Get-Item .minezada-enviado -ErrorAction SilentlyContinue
    if ($ja -and $ja.LastWriteTime -gt (Get-Date).AddDays(-30) -and [IO.File]::ReadAllText($ja.FullName).Trim() -ceq $corpo) { exit 0 }
    try {
        $r = Invoke-WebRequest $env:MINEZADA_BOT -Method Post -ContentType 'application/json' -Body $corpo -TimeoutSec 8 -UseBasicParsing
        if ($r.StatusCode -eq 204) { [IO.File]::WriteAllText("$PWD\.minezada-enviado", "$corpo`n") }
    } catch { exit 0 }
    exit 0
}
# Perfis que sairam do pack (o packwiz nao apaga arquivo com preserve). Em 26/11 a escala virou 1 a 7 para PC e Mac.
$antigos = 'Shader - Sildurs Vibrant', 'Shader - Super Duper Vanilla', 'Shader - Miniature', 'PC - Solas', 'PC - Rethinking Voxels',
    '3 - Equilibrado', '5 - Bonito Shader', '6 - Muito Alto Shader', '7 - Ultra Shader', '8 - FPS Maximo', '9 - Bateria',
    'Mac 1 - Leve 8GB', 'Mac 2 - Equilibrado', 'Mac 3 - Alto Pro Max', 'Mac 4 - Shader Leve', 'Mac 5 - Shader Bonito',
    'Mac 6 - Shader Realista', 'Mac 7 - Bateria', 'Shader - BSL', 'PC - Photon', 'PC - Bliss'
foreach ($p in $antigos) {
    Remove-Item -LiteralPath "options-profiles/$p" -Recurse -Force -ErrorAction SilentlyContinue
}
# Teclas do pack, trocadas so em quem ainda esta sem a tecla salva ou no padrao do mod (tecla, padroes, nova):
# Ping Wheel no botao do meio (o padrao e o lateral, que o trackpad nao tem) e o pegar bloco no lateral;
# shortcut: quem escolher de volta um padrao do mod perde a escolha na abertura seguinte; marcar a troca se alguem reclamar.
$teclas = @(
    @('key_key.pingwheel.ping_location', 'key.mouse.5', 'key.mouse.middle'),
    @('key_key.pickItem', 'key.mouse.middle', 'key.mouse.5'),
    # Teclas com varias acoes dos mods: a mais usada fica sozinha, as outras vao para Alt ou Shift
    # (Ctrl no Mac vira Cmd, e Cmd+H e Cmd+M escondem a janela).
    @('key_gui.xaero_new_waypoint', 'key.keyboard.b', 'key.keyboard.n'),
    @('key_key.toms_storage.open_terminal', 'key.keyboard.b', 'key.keyboard.b:ALT'),
    @('key_key.map_atlases.place_pin', 'key.keyboard.b', 'key.keyboard.b:SHIFT'),
    @('key_key.map_atlases.open_minimap', 'key.keyboard.m', 'key.keyboard.m:ALT'),
    @('key_key.jetpack.toggle_active.description', 'key.keyboard.g', 'key.keyboard.g:ALT'),
    @('key_key.jetpack.toggle_hover.description', 'key.keyboard.h', 'key.keyboard.h:ALT'),
    @('key_key.ad_astra.open_radio', 'key.keyboard.r', 'key.keyboard.r:ALT'),
    @('key_iris.keybind.reload', 'key.keyboard.r', 'key.keyboard.unknown'),
    @('key_supplementaries.keybind.quiver', 'key.keyboard.v', 'key.keyboard.v:ALT'),
    @('key_key.bestinpack.open', 'key.keyboard.b', 'key.keyboard.i:ALT'),
    @('key_key.ad_astra.toggle_suit_flight', 'key.keyboard.v', 'key.keyboard.v:SHIFT'),
    @('key_key.aether.invisibility_toggle.desc', 'key.keyboard.v', 'key.keyboard.j'),
    @('key_key.deep_aether.toggle_skyjade_transparency', 'key.keyboard.v', 'key.keyboard.unknown'),
    @('key_key.corpse.death_history', 'key.keyboard.u', 'key.keyboard.u:ALT'),
    # Shader volta para o K (ficou em Alt+K enquanto um mod de teclado visual usou o K em 20/11).
    @('key_iris.keybind.toggleShaders', 'key.keyboard.k:ALT', 'key.keyboard.k'),
    # Emotes e menu de terreno em teclas livres (o B dos emotes abre a mochila).
    @('key_key.emotecraft.fastchoose', 'key.keyboard.b', 'key.keyboard.period'),
    # G: Curios fica sozinho; modo do jetpack, grupos, hamster, gadgets e portal saem.
    @('key_key.mekanism.chest_mode', 'key.keyboard.g', 'key.keyboard.g:SHIFT'),
    @('key_gui.xaero_pac_key_open_party_screen', 'key.keyboard.g', 'key.keyboard.comma:SHIFT'),
    @('key_key.adorablehamsterpets.throw_hamster', 'key.keyboard.g', 'key.keyboard.semicolon'),
    @('key_key.buildinggadgets2.settings_menu', 'key.keyboard.g', 'key.keyboard.y:SHIFT'),
    @('key_aperture_innovations.portal_gun.pick_up', 'key.keyboard.g', 'key.keyboard.o:SHIFT'),
    @('key_gui.xaero_pac_key_open_menu', 'key.keyboard.apostrophe', 'key.keyboard.comma'),
    # 14/12: o resto dos conflitos (B, H, C, V, K, R...): fica a acao mais usada; as raras ficam sem tecla (Controles).
    @('key_key.fieldguide.open', 'key.keyboard.b', 'key.keyboard.f:ALT'),
    @('key_key.bestiary.open', 'key.keyboard.b', 'key.keyboard.unknown'),
    @('key_key.mekanism.feet_mode', 'key.keyboard.b', 'key.keyboard.unknown'),
    @('key_key.buildprint.open', 'key.keyboard.b', 'key.keyboard.p:ALT'),
    @('key_key.deeperdarker.boost', 'key.keyboard.b', 'key.keyboard.x:SHIFT'),
    @('key_key.camping.open', 'key.keyboard.b', 'key.keyboard.c:ALT'),
    @('key_key.buildinggadgets2.anchor', 'key.keyboard.h', 'key.keyboard.h:SHIFT'),
    @('key_key.mekanism.key_hud', 'key.keyboard.h', 'key.keyboard.unknown'),
    @('key_key.buildprint.editor_card', 'key.keyboard.h', 'key.keyboard.unknown'),
    @('key_key.tobacconistmod.smoke_mouth_item', 'key.keyboard.h', 'key.keyboard.unknown'),
    @('key_key.hats.open_menu', 'key.keyboard.h', 'key.keyboard.apostrophe'),
    @('key_key.saveToolbarActivator', 'key.keyboard.c', 'key.keyboard.unknown'),
    @('key_key.easy_villagers.cycle_trades', 'key.keyboard.c', 'key.keyboard.unknown'),
    @('key_key.sophisticatedbackpacks.inventory_interaction', 'key.keyboard.c', 'key.keyboard.unknown'),
    @('key_key.twilightforest.item_display_map_cycle', 'key.keyboard.c', 'key.keyboard.unknown'),
    @('key_key.easy_villagers.pick_up', 'key.keyboard.v', 'key.keyboard.unknown'),
    @('key_key.mekanism.head_mode', 'key.keyboard.v', 'key.keyboard.unknown'),
    @('key_key.twilightforest.swap_hotbar', 'key.keyboard.v', 'key.keyboard.unknown'),
    @('key_key.deeperdarker.transmit', 'key.keyboard.v', 'key.keyboard.unknown'),
    @('key_key.dungeonconfig.open', 'key.keyboard.k', 'key.keyboard.unknown'),
    @('key_key.justenoughstructures.open', 'key.keyboard.k', 'key.keyboard.unknown'),
    @('key_key.buildprint.focus_held', 'key.keyboard.k', 'key.keyboard.unknown'),
    @('key_aperture_innovations.portal_gun.reset', 'key.keyboard.r', 'key.keyboard.unknown'),
    @('key_key.buildinggadgets2.range', 'key.keyboard.r', 'key.keyboard.r:SHIFT'),
    @('key_key.createrailwaysnavigator.route_overlay_options', 'key.keyboard.r', 'key.keyboard.unknown'),
    @('key_key.buildprint.editor', 'key.keyboard.g', 'key.keyboard.unknown'),
    @('key_key.mekanism.legs_mode', 'key.keyboard.j', 'key.keyboard.unknown'),
    @('key_key.buildprint.materials', 'key.keyboard.j', 'key.keyboard.unknown'),
    @('key_key.mekanism.mode', 'key.keyboard.n', 'key.keyboard.n:ALT'),
    @('key_key.buildprint.assist', 'key.keyboard.n', 'key.keyboard.unknown'),
    @('key_key.shouldersurfing.swap_shoulder', 'key.keyboard.u', 'key.keyboard.unknown'),
    @('key_key.buildinggadgets2.undo', 'key.keyboard.u', 'key.keyboard.u:SHIFT'),
    @('key_ec_ad.armor', 'key.keyboard.i', 'key.keyboard.i:SHIFT'),
    @('key_key.buildprint.slice_up', 'key.keyboard.period', 'key.keyboard.unknown'),
    @('key_key.buildprint.slice_down', 'key.keyboard.comma', 'key.keyboard.unknown'),
    @('key_key.twilightforest.zoom', 'key.keyboard.z', 'key.keyboard.unknown'),
    @('key_key.shouldersurfing.free_look', 'key.keyboard.left.alt', 'key.keyboard.unknown'),
    # Neo Tinkers (Z e o mapa grande, I sao os acessorios do Aether) e drone do Create Stuff 'N Additions (setas movem a camera).
    @('key_key.tconstruct.helmet_interact', 'key.keyboard.z', 'key.keyboard.z:ALT'),
    @('key_key.tconstruct.leggings_interact', 'key.keyboard.i', 'key.keyboard.z:SHIFT'),
    @('key_key.create_sa.increase_reach', 'key.keyboard.up', 'key.keyboard.up:SHIFT'),
    @('key_key.create_sa.decrease_reach', 'key.keyboard.down', 'key.keyboard.down:SHIFT')
)
# Jogo em portugues por padrao: so quando ainda nao tem idioma (quem trocou para ingles continua em ingles).
if (-not (Select-String -Path options.txt -Pattern "^lang:" -Quiet -ErrorAction SilentlyContinue)) { Add-Content options.txt "lang:pt_br" -Encoding ASCII }
if (Test-Path options.txt) {
    $o = [Collections.Generic.List[string]](Get-Content options.txt -Encoding UTF8)
    foreach ($t in $teclas) {
        $n = $o.FindIndex({ param($l) $l -like "$($t[0]):*" })
        if ($n -lt 0) { $o.Add("$($t[0]):$($t[2])") } elseif ($o[$n] -eq "$($t[0]):$($t[1])") { $o[$n] = "$($t[0]):$($t[2])" }
    }
    # Padroes recomendados, uma vez so por jogador (marcador): brilho no maximo, sem pulo automatico, dica avancada nos itens.
    # Depois disso o jogador muda e fica como ele deixou.
    if (-not (Test-Path .minezada-padroes-1)) {
        foreach ($p in @('gamma', '1.0'), @('autoJump', 'false'), @('advancedItemTooltips', 'true')) {
            $n = $o.FindIndex({ param($l) $l -like "$($p[0]):*" })
            if ($n -ge 0) { $o[$n] = "$($p[0]):$($p[1])" } else { $o.Add("$($p[0]):$($p[1])") }
        }
        New-Item .minezada-padroes-1 -ItemType File | Out-Null
    }
    # Pacote de traducao minezada-pt-br sempre ligado. Pacotes feitos para outra versao (3D Crops, pack_format 55; Deep Aether Tooltips): o jogo tira da
    # lista a cada abertura, a menos que o nome conste tambem em incompatibleResourcePacks. Garante nas duas listas.
    # Pacote compativel nas duas listas: o jogo tira de incompatibleResourcePacks e NAO liga naquela sessao. Por isso o pt-br fica so em resourcePacks.
    # Nome do zip do 3D Crops pelo packwiz.json, porque ele muda quando o mod atualiza.
    # shortcut: o packwiz.json e da abertura anterior; quando o nome muda, o pacote volta so na abertura seguinte.
    $crops = try { (Get-Content packwiz.json -Raw -ErrorAction Stop | ConvertFrom-Json).cachedFiles.'resourcepacks/3d-crops.pw.toml'.cachedLocation } catch { $null }
    $forcados = @(if ($crops) { 'file/' + ($crops -replace '^resourcepacks/', '') }) + 'builtin/client/deep_aether_tooltips'
    # Pacotes embutidos em mods, ligados uma vez so por jogador (marcador): folhas cheias do Vinery e camas que se juntam.
    $embutidos = @(if (-not (Test-Path .minezada-pacotes-1)) { 'vinery:bushy_leaves', 'betterbeds:fancyconnectedbeds'; New-Item .minezada-pacotes-1 -ItemType File | Out-Null })
    foreach ($k in 'resourcePacks', 'incompatibleResourcePacks') {
        $n = $o.FindIndex({ param($l) $l -like "${k}:*" })
        # @(if ...): sem o @() de fora, uma lista de um item so vira texto solto e o + junta as strings.
        $lista = @(if ($n -ge 0) { ($o[$n] -replace "^${k}:", '') | ConvertFrom-Json | ForEach-Object { $_ } })
        # minezada-pt-br sai das duas listas e volta so no fim de resourcePacks (o ultimo da lista vence os outros pacotes de traducao).
        $lista = @($lista | Where-Object { $_ -cne 'file/minezada-pt-br' })
        $querem = $forcados + @(if ($k -eq 'resourcePacks') { $embutidos })
        $falta = @($querem | Where-Object { $lista -cnotcontains $_ }) + @(if ($k -eq 'resourcePacks') { 'file/minezada-pt-br' })
        $linha = "${k}:" + (ConvertTo-Json -InputObject @($lista + $falta) -Compress)
        if ($n -ge 0) { $o[$n] = $linha } else { $o.Add($linha) }
    }
    [IO.File]::WriteAllLines("$PWD\options.txt", $o)
}
# Avisos dos mods que so atrapalham (arquivo, opcao, valor). O servidor tem os mesmos em server-config.
# Distant Horizons: avisos no chat de garbage collector (o ZGC que ele sugere gasta mais memoria nos PCs fracos),
# distancia de renderizacao alta e pouca memoria. Terralith: mensagem de boas-vindas.
# Hamster: sino de novidades e livro entregue na mao; o aviso de "sem livro" vem uma vez, no tempo maximo (5 min).
# Alex's Mobs: livro na mao ao entrar. Aether: Patreon. CodxLib, Xaero: versao nova. Supplementaries: avisos ao abrir.
# Vale para TOML (opcao = valor) e JSON ("opcao": valor).
$ajustes = @(
    @('config/DistantHorizons.toml', 'showGarbageCollectorWarning', 'false'),
    @('config/DistantHorizons.toml', 'showHighVanillaRenderDistanceWarning', 'false'),
    @('config/DistantHorizons.toml', 'showLowMemoryWarningOnStartup', 'false'),
    @('config/terralith.json', 'intro_message', 'false'),
    # Medidor do spark em segundo plano: em mundo sozinho derruba o Java no Mac (SIGSEGV no async-profiler).
    @('config/spark/config.json', 'backgroundProfiler', 'false'),
    # JEI sem indexar o texto das dicas: de uns 9 s para 1 s ao entrar no mundo. A busca por nome continua.
    # shortcut: o arquivo so existe depois da primeira entrada; vale a partir da segunda abertura.
    @('config/jei/client/jei-client.ini', 'tooltipSearchMode', 'DISABLED'),
    @('config/jei/client/default/jei-client.ini', 'tooltipSearchMode', 'DISABLED'),
    @('config/minihud.json', 'hudAlignment', '"top_right"'),
    @('config/bestinpack/bestinpack.json', 'keyConflictWarning', 'false'),
    @('config/bestinpack/bestinpack.json', 'welcomeMessage', 'false'),
    # Dentro de telas o mod ignora o Alt: digitar "i" em uma busca abria o BestInPack. Alt+I fora delas continua.
    @('config/bestinpack/bestinpack.json', 'openKeyInMenus', 'false'),
    @('config/adorablehamsterpets/ui.toml', 'enableNotificationIcons', 'false'),
    @('config/adorablehamsterpets/ui.toml', 'serverDisableAnnouncements', 'true'),
    @('config/adorablehamsterpets/ui.toml', 'enableAutoGuidebookDelivery', 'false'),
    @('config/adorablehamsterpets/ui.toml', 'enableAutoGuidebookDeliveryFallback', 'false'),
    @('config/DistantHorizons.toml', 'showPoolInsufficientMemoryWarning', 'false'),
    @('config/amc.json', 'giveBookOnStartup', 'false'),
    @('config/tconstruct-common.toml', 'shouldSpawnWithTinkersBook', 'false'),
    @('config/aether-common.toml', 'Show Patreon message', 'false'),
    @('config/codxlib.json', 'updateNotifications', 'false'),
    @('config/supplementaries-common.toml', 'sanity_checks_messages', 'false'),
    @('config/xaero/minimap/client.cfg', 'update_notifications', 'false'),
    @('config/xaero/world-map/client.cfg', 'update_notifications', 'false'),
    @('config/xaero/minimap/client.cfg', 'differentiate_by_server_address', 'false'),
    @('config/xaero/world-map/client.cfg', 'differentiate_by_server_address', 'false'),
    # Waystones: marcador proprio do Xaero (dimensao certa, sem repetir). O mod de compatibilidade saiu: mandava sem dimensao e duplicava.
    @('config/xaero/minimap/profiles/default.cfg', 'discovered_waystone_waypoints', 'true'),
    @('config/xaero/minimap/profiles/default.cfg', 'other_waystone_waypoints', 'true')
)
# Xaero sem separar por endereco: mapa e pontos iguais pelo Cloudflare, playit ou IP local (pasta "Multiplayer_Any Address";
# cada mundo continua separado la dentro). Uma vez por jogador, junta la o que ele tinha por qualquer endereco antigo,
# sem sobrescrever o que ja existe (quem entrou pelo playit ou IP local perdia o mapa).
if (-not (Test-Path .minezada-xaero-2)) {
    foreach ($d in 'minimap', 'world-map') {
        $novo = "xaero/$d/Multiplayer_Any Address"
        foreach ($velho in Get-ChildItem "xaero/$d" -Directory -Filter 'Multiplayer_*' -ErrorAction SilentlyContinue) {
            if ($velho.Name -eq 'Multiplayer_Any Address') { continue }
            foreach ($f in Get-ChildItem $velho.FullName -Recurse -File) {
                $destino = Join-Path $novo $f.FullName.Substring($velho.FullName.Length + 1)
                if (Test-Path -LiteralPath $destino) { continue }
                New-Item -ItemType Directory -Force (Split-Path $destino) | Out-Null
                Copy-Item -LiteralPath $f.FullName $destino
            }
        }
    }
    New-Item -ItemType File .minezada-xaero-2 | Out-Null
}
# Uma vez por jogador: tira pontos repetidos (mesma posicao no mesmo conjunto). O mod de compatibilidade das
# waystones, que saiu, mandava o mesmo ponto de novo a cada ativacao.
if (-not (Test-Path .minezada-pontos-1)) {
    foreach ($f in Get-ChildItem xaero/minimap -Recurse -File -Filter '*.txt' -ErrorAction SilentlyContinue | Where-Object { $_.DirectoryName -like '*dim%*' }) {
        $visto = @{}
        $linhas = foreach ($l in [IO.File]::ReadAllLines($f.FullName)) {
            if ($l -notlike 'waypoint:*') { $l; continue }
            $c = $l.Split(':')
            $k = "$($c[3]):$($c[4]):$($c[5]):$($c[9])"
            if (-not $visto.ContainsKey($k)) { $visto[$k] = 1; $l }
        }
        [IO.File]::WriteAllLines($f.FullName, [string[]]$linhas)
    }
    New-Item -ItemType File .minezada-pontos-1 | Out-Null
}
foreach ($a in $ajustes) {
    if (-not (Test-Path $a[0])) { continue }
    $t = [IO.File]::ReadAllText("$PWD\$($a[0])")
    $n = $t -replace "(?m)^(\s*`"?$($a[1])`"?\s*[=:]\s*)[^\r\n,]*", "`${1}$($a[2])"
    if ($n -ne $t) { [IO.File]::WriteAllText("$PWD\$($a[0])", $n) }
}
# Hamster: com este nome na lista, o mod nunca avisa que falta o livro. Fora da tabela: a lista pode ter virgula.
$hm = 'config/adorablehamsterpets/ui.toml'
if (Test-Path $hm) {
    $t = [IO.File]::ReadAllText("$PWD\$hm")
    $n = $t -replace '(?m)^(playersWhoHaveSeenGuidebookWarning\s*=\s*)\[[^\]\r\n]*\]', '$1[ "john_wayne" ]'
    if ($n -ne $t) { [IO.File]::WriteAllText("$PWD\$hm", $n) }
}
# ModernFix carrega modelos so quando aparecem: 0,6 GB a menos de memoria e o mesmo FPS (benchmark de 29/11).
# No arquivo padrao a linha vem comentada, entao a tabela acima nao alcanca.
$mf = 'config/modernfix-mixins.properties'
if (-not (Test-Path $mf) -or -not (Select-String -Path $mf -Pattern '^mixin\.perf\.dynamic_resources=' -Quiet)) {
    Add-Content $mf 'mixin.perf.dynamic_resources=true' -Encoding ASCII
}
# Primeira abertura em computador com pouca memoria ou sem placa de video dedicada: comeca no perfil que cabe nele.
# Mesmos limites de memoria do jogar.ps1. Placa que o script nao conhece conta como dedicada.
# Quem ja abriu o jogo fica com o que escolheu.
if (-not (Test-Path .minezada-perfil-1)) {
    $mb = if ($env:MINEZADA_RAM_MB) { [int]$env:MINEZADA_RAM_MB } else { [int]((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1MB) }
    $video = if ($env:MINEZADA_VIDEO) { $env:MINEZADA_VIDEO } else { @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue).Name -join ' + ' }
    $integrada = $video -match 'Intel.*(HD|UHD|Iris)|Radeon(\(TM\))? (Vega \d+ |R\d )?Graphics' -and $video -notmatch 'NVIDIA|GeForce|Quadro|Radeon (RX|Pro)|Arc'
    $p = if ($mb -gt 0 -and $mb -lt 11264) { '1 - Minimo' } elseif ($integrada -or ($mb -gt 0 -and $mb -lt 15360)) { '2 - Leve' } else { '' }
    if ($p -and -not (Test-Path logs/latest.log) -and -not (Test-Path config/iris.properties) -and (Test-Path "options-profiles/$p/options.txt")) {
        $novas = @(Get-Content "options-profiles/$p/options.txt" -Encoding UTF8 | Where-Object { $_ })
        $chaves = @($novas | ForEach-Object { $_.Split(':')[0] })
        $ficam = @([IO.File]::ReadAllLines("$PWD\options.txt") | Where-Object { $chaves -notcontains $_.Split(':')[0] })
        [IO.File]::WriteAllLines("$PWD\options.txt", [string[]]($ficam + $novas))
    }
    New-Item -ItemType File .minezada-perfil-1 | Out-Null
}
# Na primeira abertura (instancia sem Java escolhido) o Prism passa a pasta de dados dele em INST_JAVA: usa o Java
# que ele baixou la dentro.
$java = $env:INST_JAVA
if (-not ($java -and (Test-Path -LiteralPath $java -PathType Leaf))) { $java = Get-ChildItem "$env:INST_JAVA\java\*\bin\javaw.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName }
$java = if ($java) { $java -replace 'javaw\.exe$', 'java.exe' } else { 'java' }
# Notebook com duas placas: o Windows roda o jogo no video integrado. Marca o javaw do jogo como alto desempenho
# (o mesmo que Configuracoes > Video > Graficos), sem admin. Nao mexe se o jogador ja escolheu outra coisa.
if ($java -ne 'java') {
    $gpu = 'HKCU:\Software\Microsoft\DirectX\UserGpuPreferences'
    $javaw = $java -replace 'java\.exe$', 'javaw.exe'
    if (-not (Test-Path $gpu)) { New-Item $gpu -Force | Out-Null }
    if ($null -eq (Get-ItemProperty $gpu -Name $javaw -ErrorAction SilentlyContinue)) { New-ItemProperty $gpu -Name $javaw -Value 'GpuPreference=2;' -PropertyType String | Out-Null }
}
# Pack pelo link do commit mais novo: o link do main fica ate 5 min velho no cache do GitHub depois de um push.
$ref = try { "$(Invoke-RestMethod 'https://api.github.com/repos/EnzoFerroni/minezada/commits/main' -Headers @{ Accept = 'application/vnd.github.sha' } -TimeoutSec 10)".Trim() } catch { '' }
if ($ref -notmatch '^[0-9a-f]{40}$') { $ref = 'main' }
$pack = "https://raw.githubusercontent.com/EnzoFerroni/minezada/$ref/modpack/pack/pack.toml"
# -t 0: sem a espera de 10 s do "Reconfigure optional mods?". Opcional novo continua abrindo a lista.
# MINEZADA_SEM_PACKWIZ: so nos testes (scripts/testes/minezada.ps1), para conferir o resto sem rede.
# pack.toml igual ao da ultima atualizacao (hash no packwiz.json): pula o Java do packwiz (~8 s).
# shortcut: arquivo de mod apagado a mao so volta quando o pack mudar; o jogar.ps1 reinstala se precisar.
$igual = try {
    $b = (New-Object Net.WebClient).DownloadData($pack)
    $h = -join ([Security.Cryptography.SHA256]::Create().ComputeHash($b) | ForEach-Object { $_.ToString('x2') })
    $h -eq (Get-Content packwiz.json -Raw -ErrorAction Stop | ConvertFrom-Json).packFileHash.value
} catch { $false }
$antes = (Get-FileHash $PSCommandPath).Hash
if (-not $env:MINEZADA_SEM_PACKWIZ -and -not $igual) {
    & $java -jar packwiz-installer-bootstrap.jar --bootstrap-no-update --bootstrap-main-jar packwiz-installer.jar -t 0 $pack
    # Sem internet ou GitHub fora: abre com os mods de antes (mundo sozinho funciona; servidor recusa se mudou).
    if ($LASTEXITCODE) { Write-Warning 'Pack nao atualizado (sem internet?): abrindo com os mods de antes.' }
}
# O packwiz trouxe uma versao nova deste script: roda ela agora (teclas e ajustes novos ja nesta abertura). Uma vez so.
if (-not $env:MINEZADA_DE_NOVO -and (Get-FileHash $PSCommandPath).Hash -ne $antes) { $env:MINEZADA_DE_NOVO = 1; & $PSCommandPath @args; exit $LASTEXITCODE }
# Distant Horizons saiu do pack (2026-12-15). O packwiz apaga o jar que ele baixou, mas esta versao antiga sobrou em um PC.
Remove-Item -LiteralPath mods/DistantHorizons-3.4.0-1.21.1.jar -Force -ErrorAction SilentlyContinue

# Mundo novo no servidor (scripts/resetar troca o mundo-id.txt): mapas e marcadores do Xaero e cache do DH do
# mundo velho saem, senao aparecem por cima do novo. Na primeira vez so grava o id.
# shortcut: apaga os mapas de todo servidor (Multiplayer_*), nao so o Minezada; serve enquanto o pack e so dele.
if (Test-Path mundo-id.txt) {
    $id = ([IO.File]::ReadAllText((Resolve-Path mundo-id.txt))).Trim()
    $idSalvo = if (Test-Path .minezada-mundo-id) { ([IO.File]::ReadAllText((Resolve-Path .minezada-mundo-id))).Trim() } else { '' }
    if ($idSalvo -and $id -ne $idSalvo) {
        Remove-Item -Recurse -Force xaero/world-map/Multiplayer_*, xaero/minimap/Multiplayer_*, Distant_Horizons_server_data -ErrorAction SilentlyContinue
    }
    [IO.File]::WriteAllText((Join-Path (Get-Location) '.minezada-mundo-id'), "$id`n")
}
# Radar do minimapa com a config do pack: o Xaero copia o default para o perfil uma vez so, entao quem instalou antes
# ficava com todos os bichos. Copia uma vez; depois o jogador muda o que quiser no perfil.
$radar = 'config/xaero/minimap/default_radar_categories_client.json'
if ((Test-Path $radar) -and -not (Test-Path .minezada-radar-1)) {
    New-Item -ItemType Directory -Force config/xaero/minimap/profiles/entity_radar_categories | Out-Null
    Copy-Item $radar config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json -Force
    New-Item -ItemType File .minezada-radar-1 | Out-Null
}
# Uma vez por jogador: bichos e monstros voltam ao radar (pontos; jogadores continuam com a cabeca).
if (-not (Test-Path .minezada-radar-2)) {
    foreach ($f in $radar, 'config/xaero/minimap/profiles/entity_radar_categories/default.cfg.json') {
        if (-not (Test-Path $f)) { continue }
        $j = [IO.File]::ReadAllText("$PWD\$f")
        [IO.File]::WriteAllText("$PWD\$f", ($j -replace '(?s)("name":\s*"gui\.xaero_entity_category_(?:hostile|friendly)".*?"displayed":\s*)false', '${1}true'))
    }
    New-Item -ItemType File .minezada-radar-2 | Out-Null
}
# Uma vez por jogador: BoccHUD em F6 e F8. O H de fabrica tambem abre os acessorios, e o C e o zoom.
if (-not (Test-Path .minezada-hud-1)) {
    $f = "$PWD\config\minihud.json"
    if (Test-Path $f) {
        $j = [IO.File]::ReadAllText($f) -replace '("mainRenderingToggle":\s*\{[^}]*?"keys":\s*)"H"', '${1}"F6"' -replace '("openConfigGui":\s*\{\s*"keys":\s*)"H,C"', '${1}"F8"'
    } else {
        New-Item -ItemType Directory -Force config | Out-Null
        $j = '{"Generic":{"mainRenderingToggle":{"enabled":true,"hotkey":{"keys":"F6"}},"openConfigGui":{"keys":"F8"},"hudAlignment":"top_right"},"config_version":1}'
    }
    [IO.File]::WriteAllText($f, $j)
    New-Item -ItemType File .minezada-hud-1 | Out-Null
}
# Shader atualizado muda o nome do zip: o iris.properties atual e o dos perfis (preserve) passam para o zip novo.
foreach ($f in @(Get-ChildItem config/iris.properties, options-profiles/*/iris.properties -ErrorAction SilentlyContinue)) {
    $t = [IO.File]::ReadAllText($f.FullName)
    if ($t -notmatch '(?m)^shaderPack=(.+?)\s*$') { continue }
    $velho = $matches[1]
    if (Test-Path -LiteralPath "shaderpacks/$velho") { continue }
    $novo = if ($velho -match '^(.+?)[_-][vr]?\d') { @(Get-ChildItem shaderpacks -Filter "$($matches[1])*" -ErrorAction SilentlyContinue) }
    # Shader que saiu do pack: vai para o Complementary Reimagined (o mais testado no Mac) em vez de ficar sem shader.
    if (@($novo).Count -ne 1) { $novo = @(Get-ChildItem shaderpacks -Filter 'ComplementaryReimagined*.zip' -ErrorAction SilentlyContinue) }
    if (@($novo).Count -eq 1) { [IO.File]::WriteAllText($f.FullName, $t.Replace("shaderPack=$velho", "shaderPack=$($novo[0].Name)")) }
}
# Pacote de recursos em zip: o jogo percorre o zip inteiro a cada busca de recurso (a abertura caiu de 129 s para 59 s
# no PC com os pacotes em pasta). Extrai cada zip do pack em uma pasta ao lado (de novo so quando o zip muda) e liga a pasta.
# Pasta de mesmo nome sem a marca .minezada-zip e do jogador: fica como esta.
Add-Type -AssemblyName System.IO.Compression.FileSystem
$trocas = @{}
foreach ($z in @(Get-ChildItem resourcepacks -Filter *.zip -ErrorAction SilentlyContinue)) {
    $d = Join-Path $z.DirectoryName $z.BaseName
    $marca = "$($z.Length) $($z.LastWriteTimeUtc.Ticks)"
    if ((Test-Path -LiteralPath $d) -and -not (Test-Path -LiteralPath "$d\.minezada-zip")) { continue }
    if (-not (Test-Path -LiteralPath "$d\.minezada-zip") -or ([IO.File]::ReadAllText("$d\.minezada-zip")).Trim() -ne $marca) {
        Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue
        try { [IO.Compression.ZipFile]::ExtractToDirectory($z.FullName, $d); [IO.File]::WriteAllText("$d\.minezada-zip", $marca) }
        catch { Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue; continue }
    }
    $trocas["file/$($z.Name)"] = "file/$($z.BaseName)"
}
# Pasta extraida de um zip que saiu do pack.
foreach ($d in @(Get-ChildItem resourcepacks -Directory -ErrorAction SilentlyContinue)) {
    if ((Test-Path -LiteralPath "$($d.FullName)\.minezada-zip") -and -not (Test-Path -LiteralPath "$($d.FullName).zip")) { Remove-Item -LiteralPath $d.FullName -Recurse -Force }
}
if ($trocas.Count -and (Test-Path options.txt)) {
    $o = [Collections.Generic.List[string]](Get-Content options.txt -Encoding UTF8)
    foreach ($k in 'resourcePacks', 'incompatibleResourcePacks') {
        $n = $o.FindIndex({ param($l) $l -like "${k}:*" })
        if ($n -lt 0) { continue }
        $vistos = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
        # ForEach-Object { $_ } desenrola a lista (no PS 5.1 o ConvertFrom-Json manda o array inteiro como um item).
        $lista = @(($o[$n] -replace "^${k}:", '') | ConvertFrom-Json | ForEach-Object { $_ } | ForEach-Object { if ($trocas.ContainsKey($_)) { $trocas[$_] } else { $_ } } | Where-Object { $vistos.Add($_) })
        $o[$n] = "${k}:" + (ConvertTo-Json -InputObject $lista -Compress)
    }
    [IO.File]::WriteAllLines("$PWD\options.txt", $o)
}
# Pecas do computador para o bot (so o dono ve), para ajustar o pack a quem joga. Sem nick, nome do computador, pastas ou
# numero de serie. Desliga com um arquivo sem-envio.txt nesta pasta. Formato conferido em bot/worker.js; o minezada.sh manda igual.
if (-not ($env:MINEZADA_BOT -or $env:CI -or $env:MINEZADA_SEM_PACKWIZ)) { $env:MINEZADA_BOT = 'https://bot.minezada.dpdns.org/computador' }
if ($env:MINEZADA_BOT -and -not (Test-Path sem-envio.txt)) {
    # Nada daqui pode impedir o jogo de abrir.
    try {
        # Log e opcoes antes de o jogo abrir, porque ele troca o log.
        $erro = 'null'; $atrasos = 'null'
        if (Test-Path logs/latest.log) {
            $erro = if (Select-String -Path logs/latest.log -Pattern 'Stopping!' -SimpleMatch -CaseSensitive -Quiet) { 'false' } else { 'true' }
            $atrasos = @(Select-String -Path logs/latest.log -Pattern "Can't keep up" -SimpleMatch -CaseSensitive).Count
        }
        function Shader($arquivo) {
            $x = if (Test-Path -LiteralPath $arquivo) { [IO.File]::ReadAllText((Resolve-Path -LiteralPath $arquivo)) } else { '' }
            if ($x -match '(?m)^enableShaders=true\s*$' -and $x -match '(?m)^shaderPack=([^\r\n]*)') { $matches[1] } else { '' }
        }
        $meu = New-Object 'Collections.Generic.HashSet[string]' (, [string[]]@(Get-Content options.txt -Encoding UTF8))
        $atual = Shader config/iris.properties
        $perfil = 'personalizado'
        foreach ($p in @(Get-ChildItem options-profiles -Directory -ErrorAction SilentlyContinue | Sort-Object Name)) {
            if (-not (Test-Path -LiteralPath "$($p.FullName)\options.txt") -or -not (Test-Path -LiteralPath "$($p.FullName)\iris.properties")) { continue }
            if (@(Get-Content -LiteralPath "$($p.FullName)\options.txt" -Encoding UTF8 | Where-Object { -not $meu.Contains($_) }).Count) { continue }
            if ((Shader "$($p.FullName)\iris.properties") -ceq $atual) { $perfil = $p.Name; break }
        }
        $env:MINEZADA_PECAS = "$erro|$atrasos|$perfil"
        # Sem -Wait: no Prism ele da "Acesso negado".
        Start-Process powershell -WindowStyle Hidden -WorkingDirectory $PWD.Path -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    } catch { Write-Verbose "Pecas nao enviadas: $_" }
}
exit 0
