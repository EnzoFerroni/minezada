# Gera o livro de missoes (FTB Quests) em server-config/config/ftbquests/quests a partir da tabela abaixo.
# O servidor manda o livro para cada jogador; o progresso fica no mundo, nao aqui.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/missoes.ps1 (Mac: pwsh scripts/missoes.ps1)
# Cada missao: t = titulo, d = texto (uma linha por item), e uma tarefa: item (id do item), dim (id da dimensao)
# mata (id do bicho), estrutura ou bioma (id do mundo), conquista (id da conquista, ex.: domar um bicho) ou nada (o jogador marca como feito). q = quantidade da
# tarefa (itens ou abates). p = premio (id do item) e n = quantidade. Cada missao depende da anterior
# do mesmo capitulo, a menos que solta = $true. Ids conferidos nos jars do pack (26/11).
# Extras: capitulo g = grupo (da lista $grupos) e sub = subtitulo; missao sub = subtitulo, marco = $true
# (engrenagem maior, 5x o XP da era e o item da era, ver $eraDe), opcional = $true (nao conta para completar o capitulo), xp = XP do premio
# (padrao 20, marco 100). depois = titulo (ou lista de titulos) de que a missao depende; sem depois, ela depende
# da anterior. O livro e desenhado em arvore a partir disso. Texto aceita cores do jogo (&e amarelo, &a verde, &b azul, &c vermelho, &l negrito,
# &r volta ao normal) e "{@pagebreak}" sozinho em uma linha para comecar outra pagina. mod = slug (ou lista) do mods.txt que a missao
# ensina, para missao sem id do mod (teclas, mecanicas); conta na cobertura em docs/missoes.md.
# id = nome antigo (missao: 'Capitulo > Missao'; capitulo: 'Capitulo') de quem mudou de nome ou de lugar: mantem o progresso. era (no capitulo) vale no lugar de $eraDe.
# livro = id de um livro do Patchouli (ex.: 'mysticalagriculture:guide'), com p = 'patchouli:guide_book': o premio vem como aquele livro.
# Este arquivo tem BOM (UTF-8): os textos podem ter acento.
# Recusa (e o CI falha) item sem nome ou modelo, titulo ou descricao vazia, titulo repetido, missao em cima de outra
# e linha de dependencia passando por cima de missao.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$destino = Join-Path $root 'server-config/config/ftbquests/quests'

# Grupos da lateral do livro, nesta ordem.
$grupos = @(
    @{ t = 'Começo'; icone = 'minecraft:oak_log' }
    @{ t = 'Dia a dia'; icone = 'minecraft:bread' }
    @{ t = 'Create'; icone = 'create:cogwheel' }
    @{ t = 'Mekanism'; icone = 'mekanism:steel_casing' }
    @{ t = 'Outros mods grandes'; icone = 'tconstruct:crafting_station' }
    @{ t = 'Farms'; icone = 'minecraft:hay_block' }
    @{ t = 'Exploração'; icone = 'minecraft:compass' }
    @{ t = 'Dimensões'; icone = 'minecraft:obsidian' }
    @{ t = 'Chefes'; icone = 'minecraft:wither_skeleton_skull' }
    @{ t = 'Museu'; icone = 'minecraft:item_frame' }
)

# Premio por era do capitulo (1 madeira, 2 ferro, 3 diamante, 4 Nether, 5 End). Missao comum ganha o XP da era;
# marco ganha 5x o XP e uma sacola do tema do capitulo (scripts/livro-premios.ps1). Todo capitulo precisa estar na lista.
$eraXp = @{ 1 = 15; 2 = 30; 3 = 60; 4 = 100; 5 = 150 }
. (Join-Path $PSScriptRoot 'livro-premios.ps1')
# Aviso de quando comecar, embaixo do subtitulo do capitulo.
$eraQuando = @{ 1 = 'Comece quando quiser'; 2 = 'Comece quando tiver ferro'; 3 = 'Comece quando tiver diamante'; 4 = 'Comece depois de ir ao Nether'; 5 = 'Comece depois de ir ao End' }
$eraDe = @{}

# Um arquivo por capitulo em scripts/livro/<grupo>/; a ordem do nome e a ordem no livro.
$capitulos = @(Get-ChildItem (Join-Path $PSScriptRoot 'livro') -Recurse -Filter *.ps1 | Sort-Object FullName | ForEach-Object { . $_.FullName })
foreach ($c in $capitulos) { if ($c['era']) { $eraDe[$c.t] = $c['era'] } }

# Confere os ids nos jars do pack (tools/jars, baixados pelo montar-pack): item que nao existe deixaria a missao
# impossivel. Ids do Minecraft (minecraft:) ficam de fora. Sem tools/jars, avisa e segue.
$jarsDir = Join-Path $root 'tools/jars'
if (Test-Path $jarsDir) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $existe = New-Object 'Collections.Generic.HashSet[string]'
    # Item vale pelo nome item.<mod>.<id> ou block.<mod>.<id> no idioma do mod e pelo modelo do item (so o nome nao basta: nether_atlas do Map Atlases; modelo interno, como
    # refurbished_furniture:fridge, nao e item). Mod sem idioma: vale o modelo.
    $nomes = New-Object 'Collections.Generic.HashSet[string]'; $comNome = New-Object 'Collections.Generic.HashSet[string]'
    $usados = New-Object 'Collections.Generic.HashSet[string]'
    $compDe = @{}; $semComp = New-Object 'Collections.Generic.HashSet[string]'
    # Listas do Museu: ovos de bicho, comidas (tag c:foods), estruturas, biomas, discos e o nome de cada mod.
    $museu = @{ ovo = @{}; comida = @{}; estrutura = @{}; bioma = @{}; disco = @{} }; $modNome = @{}
    # Itens reais que nenhum arquivo de dados cita (balde com bicho), conferidos no jogo.
    $semDados = @('crittersandcompanions:koi_fish_bucket', 'crittersandcompanions:sea_bunny_bucket', 'easy_villagers:villager')
    # So os jars do pack de agora: o cache guarda mods que sairam e versoes antigas.
    $doPack = New-Object Collections.Generic.HashSet[string]
    foreach ($f in Get-ChildItem (Join-Path $root "modpack/pack/mods") -Filter *.pw.toml) { [void]$doPack.Add([regex]::Match([IO.File]::ReadAllText($f.FullName), '(?m)^hash = "([0-9a-f]+)"').Groups[1].Value) }
    foreach ($j in Get-ChildItem $jarsDir -Filter *.jar | Where-Object { $doPack.Contains($_.BaseName) }) {
        try { $z = [IO.Compression.ZipFile]::OpenRead($j.FullName) } catch { continue }
        foreach ($e in $z.Entries) {
            if ($e.FullName -match '^assets/([a-z0-9_.-]+)/models/item/([a-z0-9_/.-]+)\.json$') {
                [void]$existe.Add("$($matches[1]):$($matches[2])")
                $ns = $matches[1]; if ($matches[2] -match '^([a-z0-9_]+)_spawn_egg$') { $museu.ovo["$($ns):$($matches[1])"] = 1 }
            }
            elseif ($e.FullName -match '^data/([a-z0-9_.-]+)/(dimension|worldgen/structure|worldgen/biome|advancement)/([a-z0-9_/.-]+)\.json$') {
                [void]$existe.Add("$($matches[1]):$($matches[3])")
                if ($matches[2] -eq 'worldgen/structure') { $museu.estrutura["$($matches[1]):$($matches[3])"] = 1 }
                elseif ($matches[2] -eq 'worldgen/biome') { $museu.bioma["$($matches[1]):$($matches[3])"] = 1 }
            }
            if ($e.FullName -match '^data/c/tags/items?/(foods(/[a-z0-9_/]+)?|music_discs)\.json$') {
                $alvo = if ($matches[1] -eq 'music_discs') { $museu.disco } else { $museu.comida }
                $r = New-Object IO.StreamReader $e.Open(); $tt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($tt, '"([a-z0-9_.-]+:[a-z0-9_/.-]+)"')) { $alvo[$k.Groups[1].Value] = 1 }
            }
            if ($e.FullName -eq 'META-INF/neoforge.mods.toml') {
                $r = New-Object IO.StreamReader $e.Open(); $tt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($tt, '(?ms)modId\s*=\s*"([^"]+)".*?displayName\s*=\s*"([^"]+)"')) { if (-not $modNome[$k.Groups[1].Value]) { $modNome[$k.Groups[1].Value] = $k.Groups[2].Value } }
            }
            # Item desligado no mod (yungscavebiomes:marble, hats:hat_launcher) tem nome e modelo, mas nenhum arquivo de
            # dados (receita, loot, tag) cita ele. Guarda todo id citado em data/ para conferir isso.
            if ($e.FullName -match '^data/.+\.json$') {
                $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($txt, '"([a-z0-9_.-]+:[a-z0-9_/.-]+)"')) { [void]$usados.Add($k.Groups[1].Value) }
                # Item que so sai de receita com componente (bau do Sophisticated Storage com madeira): sem o componente
                # o JEI nao acha a receita ao clicar na missao. Guarda o menor componente (ordem igual em todo sistema).
                if ($e.FullName -match '^data/[^/]+/recipes?/' -and $txt.Contains('"result"')) {
                    try { $res = ($txt | ConvertFrom-Json).result } catch { $res = $null }
                    if ($res -is [psobject] -and ($res.id -or $res.item)) {
                        $rid = if ($res.id) { $res.id } else { $res.item }
                        if ($res.components) {
                            # Receita generic_* (a de carvalho) ganha das outras madeiras.
                            $cj = $(if ($e.Name -like 'generic_*') { '0' } else { '1' }) + ($res.components | ConvertTo-Json -Compress -Depth 10)
                            if (-not $compDe.ContainsKey($rid) -or [string]::CompareOrdinal($cj, $compDe[$rid]) -lt 0) { $compDe[$rid] = $cj }
                        }
                        else { [void]$semComp.Add($rid) }
                    }
                }
            }
            elseif ($e.FullName -match '^assets/([a-z0-9_.-]+)/lang/en_us\.json$') {
                # Bichos: o id vem das chaves entity.<mod>.<nome> do arquivo de idioma.
                [void]$comNome.Add($matches[1])
                $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($txt, '"entity\.([a-z0-9_]+)\.([a-z0-9_]+)"')) { [void]$existe.Add("$($k.Groups[1].Value):$($k.Groups[2].Value)") }
                foreach ($k in [regex]::Matches($txt, '"(?:item|block)\.([a-z0-9_]+)\.([a-z0-9_/]+)"')) { [void]$nomes.Add("$($k.Groups[1].Value):$($k.Groups[2].Value)") }
            }
        }
        $z.Dispose()
    }
    $faltam = @(foreach ($c in $capitulos) {
        foreach ($id in @($c.icone) + @($c.m | ForEach-Object { $_['item']; $_['p'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $(if ($comNome.Contains($id.Split(':')[0])) { ($nomes.Contains($id) -or $id -like 'mysticalagriculture:*_seeds') -and $existe.Contains($id) } else { $existe.Contains($id) })) { "$($c.t): $id" } }
        foreach ($id in @($c.m | ForEach-Object { $_['dim']; $_['mata']; $_['estrutura']; $_['bioma']; $_['conquista']; $_['olhaBicho'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $existe.Contains($id)) { "$($c.t): $id" } } })
    $faltam += @(foreach ($c in $capitulos) {
        foreach ($id in @($c.icone) + @($c.m | ForEach-Object { $_['item']; $_['p'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $usados.Contains($id) -and $semDados -notcontains $id) { "$($c.t): $id (nenhuma receita, loot ou tag cita: item desligado no mod?)" } } })
    foreach ($tema in $sacolas.Keys) { foreach ($rar in $sacolas[$tema].Keys) { foreach ($it in $sacolas[$tema][$rar]) { $id = $it[0]
        if ($id -notlike 'minecraft:*' -and -not ($existe.Contains($id) -and $usados.Contains($id))) { $faltam += "Sacola $tema/$($rar): $id" } } } }
    if ($faltam) { throw "Ids que nao existem no pack:`n$($faltam -join "`n")" }
}
else { Write-Warning 'Sem tools/jars (rode o montar-pack): ids nao conferidos.' }

# Museu: capitulos de colecao gerados dos jars (todas as missoes opcionais). Uma missao por mod, ate 12 tarefas
# cada; o titulo e o nome do mod, entao o id fica o mesmo quando o mod ganha coisa nova.
if ($museu) {
    $vanilla = @{
        ovo = 'allay armadillo axolotl bat bee camel cat chicken cod cow dolphin donkey fox frog glow_squid goat horse iron_golem llama mooshroom mule ocelot panda parrot pig polar_bear pufferfish rabbit salmon sheep sniffer snow_golem squid strider tadpole tropical_fish turtle villager wandering_trader wolf'
        comida = 'apple baked_potato beef beetroot beetroot_soup bread carrot chicken chorus_fruit cod cooked_beef cooked_chicken cooked_cod cooked_mutton cooked_porkchop cooked_rabbit cooked_salmon cookie dried_kelp golden_apple golden_carrot glow_berries honey_bottle melon_slice mushroom_stew mutton porkchop potato pumpkin_pie rabbit rabbit_stew salmon sweet_berries tropical_fish'
        disco = 'music_disc_13 music_disc_cat music_disc_blocks music_disc_chirp music_disc_far music_disc_mall music_disc_mellohi music_disc_stal music_disc_strad music_disc_ward music_disc_11 music_disc_wait music_disc_otherside music_disc_5 music_disc_pigstep music_disc_relic music_disc_creator music_disc_creator_music_box music_disc_precipice'
    }
    foreach ($k in $vanilla.Keys) { foreach ($v in $vanilla[$k] -split ' ') { $museu[$k]["minecraft:$v"] = 1 } }
    $variante = 'oak|birch|spruce|jungle|acacia|dark|mangrove|cherry|bamboo|pale|desert|snowy|snow|savanna|taiga|badlands|mesa|swamp|warped|crimson|mushroom|ocean|plains|nether|end|small|big|large|tall|deepslate|stone|sandstone|red|mossy|ice|icy|frozen|cold|warm|lush|dripstone|beach|forest|mountain|meadow|variant|var|v'
    function Valido($id, $tipo) {
        if ($id -like 'minecraft:*') { return $true }
        if ($tipo -in 'olhaBicho', 'estrutura', 'bioma') { return $existe.Contains($id) }
        $(if ($comNome.Contains($id.Split(':')[0])) { $nomes.Contains($id) } else { $true }) -and $existe.Contains($id)
    }
    # Comidas: muitos mods nao usam a tag c:foods. scripts/livro-comidas.txt e a lista tirada do jogo aberto (item com o
    # componente FOOD). As da tag vem primeiro, na ordem de sempre: a tarefa e numerada e trocar a ordem trocaria o progresso.
    $comidaTag = @{}; foreach ($k in $museu.comida.Keys) { $comidaTag[$k] = 1 }
    foreach ($l in [IO.File]::ReadAllLines((Join-Path $PSScriptRoot 'livro-comidas.txt'))) { if ($l.Trim()) { $museu.comida[$l.Trim()] = 1 } }
    $colecoes = @(
        @{ t = 'Zoológico'; lista = 'ovo'; tipo = 'olhaBicho'; icone = 'minecraft:lead'; p = 'minecraft:spyglass'; sub = 'Todos os animais do pack, até os perigosos'
            d = 'Cada missão tem os animais de um mod. Mire em cada um e espere 1 segundo, de perto, para a tarefa contar.'; o = 'olhar para cada animal da lista' }
        @{ t = 'Gourmet'; lista = 'comida'; tipo = 'item'; icone = 'minecraft:cake'; p = 'minecraft:bowl'; sub = 'Uma de cada comida'
            d = 'Cada missão tem as comidas de um mod. Ter a comida no inventário já conta; comer comida nova também dá coração extra (Spice of Life).'; o = 'ter uma de cada comida da lista' }
        @{ t = 'Cartógrafo'; lista = 'estrutura'; tipo = 'estrutura'; icone = 'minecraft:filled_map'; p = 'explorerscompass:explorerscompass'; sub = 'Todas as estruturas'
            d = 'Cada missão tem as estruturas de um mod. Entre em cada uma para a tarefa contar. A &eBússola do Explorador&r aponta para a estrutura que você escolher.'; o = 'entrar em cada estrutura da lista' }
        @{ t = 'Viajante'; lista = 'bioma'; tipo = 'bioma'; icone = 'minecraft:grass_block'; p = 'naturescompass:naturescompass'; sub = 'Todos os biomas'
            d = 'Cada missão tem os biomas de um mod. Pise em cada um para a tarefa contar. A &eBússola da Natureza&r aponta para o bioma que você escolher.'; o = 'visitar cada bioma da lista' }
        @{ t = 'Discoteca'; lista = 'disco'; tipo = 'item'; icone = 'minecraft:jukebox'; p = 'minecraft:jukebox'; sub = 'Todos os discos'
            d = 'Cada missão tem os discos de um mod. Alguns caem quando um esqueleto mata um creeper; outros vêm de baús de estruturas.'; o = 'ter cada disco da lista' }
    )
    $semFonte = @()
    foreach ($col in $colecoes) {
        $intro = "Como funciona"
        $ms = @(@{ t = $intro; marco = $true; sub = 'Coleção'; p = $col.p; d = @($col.sub + '. Todas as missões deste capítulo são opcionais e cada uma dá uma sacola.', '', 'Passe o mouse nas tarefas para ver o nome de cada coisa.', '', 'Clique em &aConcluir&r.') })
        $porMod = [ordered]@{}; $vistas = New-Object Collections.Generic.HashSet[string]
        # Ordem por codigo da letra: a da cultura muda entre Windows e Linux, e o CI via um livro diferente.
        $chaves = [string[]]@($museu[$col.lista].Keys); [Array]::Sort($chaves, [StringComparer]::Ordinal)
        if ($col.lista -eq 'comida') { $chaves = @($chaves | Where-Object { $comidaTag[$_] }) + @($chaves | Where-Object { -not $comidaTag[$_] }) }
        foreach ($id in $chaves) {
            # Comida da lista do jogo existe com certeza; so sai a que nenhuma receita, loot ou tag cita (nao da para conseguir).
            if ($col.lista -eq 'comida' -and -not $comidaTag[$id]) { if ($id -notlike 'minecraft:*' -and -not $usados.Contains($id)) { $semFonte += $id; continue } }
            elseif (-not (Valido $id $col.tipo)) { continue }
            $ns = $id.Split(':')[0]; if (-not $porMod.Contains($ns)) { $porMod[$ns] = @() }
            if ($col.tipo -eq 'estrutura') {
                # Variantes (tavern_mangrove, spruce_well) contam como uma; no maximo 8 por mod: tarefa de estrutura pesa no servidor.
                $base = (($id.Split(':')[1] -split '[/_]') | Where-Object { $_ -notmatch "^($variante)$|^\d+$" }) -join '_'
                if ($vistas.Contains("$($ns):$base") -or $porMod[$ns].Count -ge 8) { continue }
                [void]$vistas.Add("$($ns):$base")
            }
            $porMod[$ns] += $id
        }
        foreach ($ns in $porMod.Keys) {
            $ids = @($porMod[$ns]); $nome = if ($ns -eq 'minecraft') { 'Minecraft' } elseif ($modNome[$ns]) { $modNome[$ns] -replace '\s*&\s*', ' and ' } else { $ns }
            for ($i = 0; $i -lt $ids.Count; $i += 12) {
                $parte = @($ids[$i..([math]::Min($i + 11, $ids.Count - 1))])
                $tit = if ($ids.Count -gt 12) { "$nome $([math]::Floor($i / 12) + 1)" } else { $nome }
                # Mod que tinha ate 12 comidas ganhou numero no titulo: a primeira parte fica com o id do nome sem numero.
                $antes = if ($col.lista -eq 'comida' -and $i -eq 0 -and $ids.Count -gt 12 -and @($ids | Where-Object { $comidaTag[$_] }).Count -in 1..12) { "$($col.t) > $nome" }
                $ms += @{ t = $tit; id = $antes; depois = $intro; opcional = $true; sacola = 'comum'; d = @($col.d, '', "Objetivo: $($col.o) ($($parte.Count)).")
                    tarefas = @($parte | ForEach-Object { @{ $col.tipo = $_ } }) }
            }
        }
        if ($ms.Count -gt 1) { $capitulos += @{ t = $col.t; g = 'Museu'; icone = $col.icone; sub = $col.sub; m = $ms }; $eraDe[$col.t] = 3 }
    }
}

if ($semFonte) { Write-Host "Gourmet: $($semFonte.Count) comidas sem fonte, de fora: $($semFonte -join ', ')" }

# Id fixo pelo nome (16 hex), para o progresso dos jogadores nao se perder quando o livro for gerado de novo.
# O nome entra sem acento: acentuar um titulo antigo nao muda o id.
$md5 = [Security.Cryptography.MD5]::Create()
function Sem($s) { -join ($s.Normalize([Text.NormalizationForm]::FormD).ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne 'NonSpacingMark' }) }
# Primeiro byte abaixo de 0x80: id que comeca com 8 a F vira numero negativo e o jogo nao acha o texto dele no lang.
function Id($s) { $h = $md5.ComputeHash([Text.Encoding]::UTF8.GetBytes((Sem $s)))[0..7]; $h[0] = $h[0] -band 0x7F; -join ($h | ForEach-Object { $_.ToString('X2') }) }
# Missao ou capitulo que mudou de nome ou de lugar leva id = o nome antigo (missao: 'Capitulo > Missao'), para o progresso continuar valendo.
function IdMissao($c, $m) { if ($m['id']) { Id ("missao/" + ($m['id'] -replace ' > ', '/')) } else { Id "missao/$($c.t)/$($m.t)" } }
function Txt($s) { '"' + $s.Replace('\', '\\').Replace('"', '\"') + '"' }

$utf8 = New-Object Text.UTF8Encoding $false
if (Test-Path $destino) { Remove-Item -Recurse -Force $destino }
New-Item -ItemType Directory -Force (Join-Path $destino 'chapters'), (Join-Path $destino 'lang') | Out-Null
[IO.File]::WriteAllText((Join-Path $destino 'data.snbt'), "{`n`tdefault_quest_shape: `"circle`"`n`tdefault_reward_team: false`n`tdisable_gui: false`n`tgrid_scale: 0.5d`n`tpause_game: false`n`tprogression_mode: `"flexible`"`n`tversion: 13`n}`n", $utf8)
$lang = @()
# Grupos: titulos na lateral do livro que juntam os capitulos.
$gids = @{}
$gs = foreach ($g in $grupos) { $gids[$g.t] = Id "grupo/$($g.t)"; $lang += "`tchapter_group.$($gids[$g.t]).title: $(Txt $g.t)"; "`t`t{ icon: { id: `"$($g.icone)`" }, id: `"$($gids[$g.t])`" }" }
[IO.File]::WriteAllText((Join-Path $destino 'chapter_groups.snbt'), "{`n`tchapter_groups: [`n$($gs -join "`n")`n`t]`n}`n", $utf8)
# Conferencia dos textos: titulo e descricao em toda missao, sem titulo repetido no capitulo (o id sai do titulo).
$erros = @()
foreach ($c in $capitulos) {
    if (-not $c.t -or -not $c.icone) { $erros += "Capitulo sem titulo ou icone: $($c.t)" }
    $vistos = @{}
    foreach ($m in $c.m) {
        if (-not "$($m.t)".Trim()) { $erros += "$($c.t): missao sem titulo" }
        if (-not $m['link'] -and -not (@($m.d) -join '').Trim()) { $erros += "$($c.t): '$($m.t)' sem descricao" }
        if ($vistos[$m.t]) { $erros += "$($c.t): titulo repetido '$($m.t)'" }
        # & so como codigo de cor (&e, &r, &l...). Qualquer outro & (Friends&Foes, "A & B") da "invalid formatting" no jogo.
        foreach ($txt in @($c.t, $c['sub'], $m.t, $m['sub']) + @($m.d)) { if ("$txt" -cmatch '&(?![0-9a-fk-or])') { $erros += "$($c.t): '$($m.t)' tem & que nao e codigo de cor: $txt" } }
        $vistos[$m.t] = $true
    }
}
# Ligacao entre capitulos: 'Capitulo > Missao' em depois (dependencia de outro capitulo, sem linha no desenho)
# ou em link (no que mostra a missao do outro capitulo e abre ela ao clicar; sempre folha).
$todas = @{}; foreach ($c in $capitulos) { foreach ($m in $c.m) { if (-not $m['link']) { $todas["$($c.t) > $($m.t)"] = IdMissao $c $m } } }
$idDe = @{}; foreach ($c in $capitulos) { foreach ($m in $c.m) { if (-not $m['link']) { $i = IdMissao $c $m; if ($idDe[$i]) { $erros += "$($c.t): '$($m.t)' tem o mesmo id de '$($idDe[$i])'" }; $idDe[$i] = "$($c.t) > $($m.t)" } } }
foreach ($c in $capitulos) { if (-not $eraDe.ContainsKey($c.t)) { throw "Capitulo $($c.t) sem era em `$eraDe" } }
foreach ($k in $eraDe.Keys) { if (-not ($capitulos | Where-Object { $_.t -eq $k })) { throw "`$eraDe tem '$k', que nao e capitulo" } }
function Tarefa($t, $tid) {
    $q = if ($t['q']) { $t['q'] } else { 1 }
    $comp = if ($t['item'] -and $compDe -and $compDe.ContainsKey($t['item']) -and -not $semComp.Contains($t['item'])) { ", components: $($compDe[$t['item']].Substring(1))" } else { '' }
    if ($t['item'] -and $comp) { "{ id: `"$tid`", item: { count: $q$comp, id: `"$($t['item'])`" }, match_components: `"none`", type: `"item`" }" }
        elseif ($t['item']) { "{ id: `"$tid`", item: { count: $q, id: `"$($t['item'])`" }, type: `"item`" }" }
        elseif ($t['mata']) { "{ entity: `"$($t['mata'])`", id: `"$tid`", type: `"kill`", value: $($q)L }" }
        elseif ($t['estrutura']) { "{ id: `"$tid`", structure: `"$($t['estrutura'])`", type: `"structure`" }" }
        elseif ($t['bioma']) { "{ biome: `"$($t['bioma'])`", id: `"$tid`", type: `"biome`" }" }
        elseif ($t['conquista']) { "{ advancement: `"$($t['conquista'])`", criterion: `"`", id: `"$tid`", type: `"advancement`" }" }
        # 1 tick: conta na hora. Com 20, o FTB Quests mostra uma barra na tela a cada bicho novo (#251).
        elseif ($t['observa']) { "{ id: `"$tid`", observe_type: 0, timer: 1L, to_observe: `"$($t['observa'])`", type: `"observation`" }" }
        elseif ($t['olhaBicho']) { "{ id: `"$tid`", observe_type: 5, timer: 1L, to_observe: `"$($t['olhaBicho'])`", type: `"observation`" }" }
        elseif ($t['dim']) { "{ dimension: `"$($t['dim'])`", id: `"$tid`", type: `"dimension`" }" }
        else { "{ id: `"$tid`", type: `"checkmark`" }" }
}
$ordem = 0; $sacolasUsadas = New-Object 'Collections.Generic.SortedSet[string]' ([StringComparer]::Ordinal)
foreach ($c in $capitulos) {
    $cid = Id "capitulo/$(if ($c['id']) { $c['id'] } else { $c.t })"; $nome = ((Sem $c.t).ToLower() -replace '[^a-z0-9]+', '_').Trim('_')
    if ($c['g'] -and -not $gids[$c['g']]) { throw "Capitulo $($c.t): grupo '$($c['g'])' nao esta em `$grupos" }
    $grupo = if ($c['g']) { $gids[$c['g']] } else { '' }
    $temaCap = $temaPorGrupo[$c['g']]; foreach ($r in $temaPorTitulo) { if ($c.t -match $r[0]) { $temaCap = $r[1]; break } }
    if (-not $sacolas[$temaCap]) { throw "Capitulo $($c.t): sem tema de sacola" }
    $lang += "`tchapter.$cid.title: $(Txt $c.t)"
    $subs = @($c['sub'], $(if ($c['g'] -ne 'Museu') { $eraQuando[$eraDe[$c.t]] }) | Where-Object { $_ })
    if ($subs) { $lang += "`tchapter.$cid.chapter_subtitle: [$(@($subs | ForEach-Object { Txt $_ }) -join ', ')]" }
    # Desenho em arvore: x pela profundidade (missao depois da outra vai para a direita). Cada ramo ganha uma faixa
    # propria na vertical e o pai fica no meio dos filhos, assim as linhas nao se cruzam. Com mais de um pai, o ramo
    # segue o primeiro. Soltas (sem dependencia) ficam em grade embaixo da arvore.
    $qs = @(); $antT = $null; $tit = @{}; $paisDe = @{}; $prof = @{}; $posY = @{}; $filhos = @{}; $raizes = @(); $links = New-Object Collections.Generic.HashSet[string]
    foreach ($m in $c.m) {
        $qid = IdMissao $c $m
        $tarefa = if ($m['tarefas']) { $i = 0; (@($m['tarefas']) | ForEach-Object { Tarefa $_ (Id "tarefa/$qid/$(($i++))") }) -join ', ' } else { Tarefa $m (Id "tarefa/$qid") }
        $era = if ($eraDe.ContainsKey($c.t)) { $eraDe[$c.t] } else { 2 }
        $xp = if ($m['xp']) { $m['xp'] } elseif ($m['marco']) { 5 * $eraXp[$era] } else { $eraXp[$era] }
        $premios = @("{ id: `"$(Id "xp/$qid")`", type: `"xp`", xp: $xp }")
        # Sacola: marco comum, chefe (forma diamond) rara; sacola = 'rara' escolhe. Folha sem sacola.
        $rar = if ($m['sacola']) { $m['sacola'] } elseif ($m['forma'] -eq 'diamond') { 'rara' } elseif ($m['marco']) { 'comum' } else { $null }
        if ($rar -and -not $m['link']) {
            if (-not $sacolaTipo.Contains($rar)) { throw "Capitulo $($c.t), missao $($m.t): sacola '$rar' nao existe" }
            $sid = "minezada_$($temaCap)_$($rar)_$era"; [void]$sacolasUsadas.Add($sid)
            $premios += "{ id: `"$(Id "sacola/$qid")`", item: { components: { `"ftbquests:loot_crate`": `"$sid`" }, count: 1, id: `"ftbquests:lootcrate`" }, type: `"item`" }"
        }
        if ($m['p']) { $premios += "{ id: `"$(Id "premio/$qid")`", item: { count: $(if ($m['n']) { $m['n'] } else { 1 })$(if ($m['livro']) { ', components: { "patchouli:book": "' + $m['livro'] + '" }' }), id: `"$($m['p'])`" }, type: `"item`" }" }
        $extra = "`n`t`t`trewards: [$($premios -join ', ')]"
        if ($m['marco']) { $extra += "`n`t`t`tshape: `"$(if ($m['forma']) { $m['forma'] } else { 'gear' })`"`n`t`t`tsize: 1.5d" }
        elseif ($m['forma']) { $extra += "`n`t`t`tshape: `"$($m['forma'])`"" }
        elseif ($c['g'] -eq 'Museu') { $extra += "`n`t`t`tshape: `"octagon`"" }
        elseif ($rar -in 'epica', 'lendaria') { $extra += "`n`t`t`tshape: `"hexagon`"" }
        elseif ($m['opcional']) { $extra += "`n`t`t`tshape: `"circle`"" }
        if (@($m.d).Count -gt 6) { $extra += "`n`t`t`tmin_width: 220" }
        if ($m['opcional']) { $extra += "`n`t`t`toptional: true" }
        $pais = if ($m.ContainsKey('depois')) { @(@($m['depois']) | Where-Object { $_ }) } elseif ($m['solta'] -or -not $antT) { @() } else { @($antT) }
        $pais = @($pais)  # um pai so viraria texto, e $pais[0] seria a primeira letra
        $fora = @($pais | Where-Object { $_ -like '* > *' }); $pais = @($pais | Where-Object { $_ -notlike '* > *' })
        foreach ($pai in $fora) { if (-not $todas.ContainsKey($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que nao existe" } }
        foreach ($pai in $pais) {
            if (-not $tit.ContainsKey($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que nao vem antes dela" }
            if ($links.Contains($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que e link (link e sempre folha)" }
        }
        $lista = (@($pais | ForEach-Object { '"' + $tit[$_] + '"' }) + @($fora | ForEach-Object { '"' + $todas[$_] + '"' })) -join ', '
        $dep = if ($pais) { "`n`t`t`tdependencies: [$lista]" } else { '' }
        if ($pais -or (-not $m['solta'] -and (-not $tit.Count -or $m.ContainsKey('depois')))) {
            $prof[$m.t] = if ($pais) { 1 + ($pais | ForEach-Object { $prof[$_] } | Measure-Object -Maximum).Maximum } else { 0 }
            if ($pais) { $filhos[$pais[0]] = @($filhos[$pais[0]]) + $m.t | Where-Object { $_ } } else { $raizes += $m.t }
            $pos = "arvore|$($m.t)"
        }
        else { $prof[$m.t] = 0; $pos = "solta|$($m.t)" }
        if ($m['link']) {
            if (-not $todas.ContainsKey($m['link'])) { throw "Capitulo $($c.t): link para '$($m['link'])', que nao existe" }
            [void]$links.Add($m.t)
            $qs += "`t`t{ id: `"$(Id "link/$qid")`", linked_quest: `"$($todas[$m['link']])`", @POS@ }@@SEP@@$pos"
            $tit[$m.t] = $qid; $antT = $m.t; $paisDe[$m.t] = $pais
            continue
        }
        $qs += "`t`t{$dep`n`t`t`tid: `"$qid`"$extra`n`t`t`ttasks: [$tarefa]`n`t`t`t@POS@`n`t`t}@@SEP@@$pos"
        $lang += "`tquest.$qid.title: $(Txt $m.t)"
        if ($m['sub']) { $lang += "`tquest.$qid.quest_subtitle: $(Txt $m['sub'])" }
        $lang += "`tquest.$qid.quest_desc: [$((@($m.d) | ForEach-Object { Txt $_ }) -join ', ')]"
        $tit[$m.t] = $qid; $antT = $m.t; $paisDe[$m.t] = $pais
    }
    $script:proxY = 0
    # Folhas (sem filhos) do mesmo pai ficam em grade de 4 colunas, sem linha (a linha ate a ultima passaria por cima
    # das outras). Raiz com muitos ramos quebra em colunas de ate ~14 de altura: a pagina cabe na tela sem arrastar.
    $posX = @{}; $grade = @{}; $script:dx = 0
    function Pos-Ramo($n) {
        $f = @($filhos[$n])
        $posX[$n] = $script:dx + $prof[$n] * 2
        if (-not $filhos[$n]) { $posY[$n] = $script:proxY; $script:proxY += 1.5; return }
        $folhas = @($f | Where-Object { -not $filhos[$_] }); $internos = @($f | Where-Object { $filhos[$_] })
        $ini = $script:proxY
        if ($folhas.Count -gt 2) {
            for ($i = 0; $i -lt $folhas.Count; $i++) {
                $posX[$folhas[$i]] = $script:dx + ($prof[$n] + 1) * 2 + ($i % 4) * 1.5
                $posY[$folhas[$i]] = $ini + [math]::Floor($i / 4) * 1.5
                $grade[$folhas[$i]] = $true
            }
            $script:proxY = $ini + [math]::Ceiling($folhas.Count / 4) * 1.5
        }
        else { foreach ($k in $folhas) { Pos-Ramo $k } }
        if ($prof[$n] -eq 0 -and $internos.Count -gt 3) {
            $topo = $script:proxY; $dx0 = $script:dx; $fim = $script:proxY
            foreach ($k in $internos) {
                if ($script:proxY - $topo -gt 14) { $script:dx += 12; $script:proxY = $topo }
                Pos-Ramo $k; $grade[$k] = $true; $script:proxY += 0.5; $fim = [math]::Max($fim, $script:proxY)
            }
            $script:dx = $dx0; $script:proxY = $fim; $posY[$n] = $ini
        }
        else {
            foreach ($k in $internos) { Pos-Ramo $k }
            $posY[$n] = ($ini + $script:proxY - 1.5) / 2
        }
    }
    # Solta com filhos vira raiz de arvore: senao os filhos ficam sem posicao (y vazio, um em cima do outro).
    # Ordem das missoes (nao a do hashtable, que muda entre o PowerShell 5.1 e o 7).
    foreach ($n in @($c.m | ForEach-Object { $_.t } | Where-Object { $filhos.ContainsKey($_) })) { if ($raizes -notcontains $n -and -not ($filhos.Values | Where-Object { $_ -contains $n })) { $raizes += $n } }
    # Muitas arvores no capitulo: passada a altura de ~16, a proxima vai para uma coluna nova a direita.
    foreach ($r in $raizes) {
        if ($script:proxY -gt 16) { $script:dx = ($posX.Values | Measure-Object -Maximum).Maximum + 3; $script:proxY = 0 }
        Pos-Ramo $r; $script:proxY += 0.5
    }
    $script:proxY = ($posY.Values | Measure-Object -Maximum).Maximum + 1.5
    $base = $script:proxY + 1
    $k = 0; $pontos = @()
    $qs = for ($i = 0; $i -lt $qs.Count; $i++) {
        $texto, $pos = $qs[$i] -split '@@SEP@@'
        if ($pos -like 'solta|*' -and $posY.ContainsKey($pos.Substring(6))) { $n = $pos.Substring(6); $pos = "$($posX[$n])d|$($posY[$n])d|$n" }
        elseif ($pos -like 'solta|*') { $pos = "$(($k % 5) * 2)d|$($base + [math]::Floor($k / 5) * 1.75)d"; $k++ }
        elseif ($pos -like 'arvore|*') { $n = $pos.Substring(7); $pos = "$($posX[$n])d|$($posY[$n])d|$n" }
        $px, $py, $n = $pos -split '\|'
        $m = $c.m[$i]
        $pontos += ,@([double]$px.TrimEnd('d'), [double]$py.TrimEnd('d'), $(if ($m['marco']) { 1.5 } else { 1 }), $m.t)
        if ($m['link']) { $texto.Replace('@POS@', "x: $px, y: $py"); continue }
        $extra = if ($n -and $grade[$n]) { "`n`t`t`thide_dependency_lines: true" } else { '' }
        $texto.Replace('@POS@', "x: $px`n`t`t`ty: $py$extra")
    }
    # Conferencia do desenho: nenhuma missao em cima de outra e nenhuma linha visivel passando por cima de missao.
    $onde = @{}; foreach ($pt in $pontos) { $onde[$pt[3]] = $pt }
    for ($a = 0; $a -lt $pontos.Count; $a++) {
        for ($b = $a + 1; $b -lt $pontos.Count; $b++) {
            $p1 = $pontos[$a]; $p2 = $pontos[$b]; $lim = ($p1[2] + $p2[2]) / 2
            if ([math]::Abs($p1[0] - $p2[0]) -lt $lim -and [math]::Abs($p1[1] - $p2[1]) -lt $lim) { $erros += "$($c.t): '$($p1[3])' em cima de '$($p2[3])'" }
        }
    }
    foreach ($m in $c.m) {
        if ($grade[$m.t] -or $m['link']) { continue }
        foreach ($pai in @($paisDe[$m.t])) {
            $p1 = $onde[$pai]; $p2 = $onde[$m.t]; $dx = $p2[0] - $p1[0]; $dy = $p2[1] - $p1[1]; $l2 = $dx * $dx + $dy * $dy
            foreach ($q in $pontos) {
                if ($q[3] -eq $pai -or $q[3] -eq $m.t -or $l2 -eq 0) { continue }
                $t = [math]::Max(0.0, [math]::Min(1.0, (($q[0] - $p1[0]) * $dx + ($q[1] - $p1[1]) * $dy) / $l2))
                $ex = $p1[0] + $t * $dx - $q[0]; $ey = $p1[1] + $t * $dy - $q[1]
                if ([math]::Sqrt($ex * $ex + $ey * $ey) -lt $q[2] * 0.45) { $erros += "$($c.t): linha '$pai' -> '$($m.t)' passa por cima de '$($q[3])'" }
            }
        }
    }
    $cap = "{`n`tdefault_hide_dependency_lines: false`n`tdefault_quest_shape: `"`"`n`tfilename: `"$nome`"`n`tgroup: `"$grupo`"`n`ticon: { id: `"$($c.icone)`" }`n`tid: `"$cid`"`n`torder_index: $ordem`n`tquest_links: [$(if ($ql = @($qs | Where-Object { $_ -match 'linked_quest' })) { "`n$($ql -join "`n")`n`t" } else { " " })]`n`tquests: [`n$(@($qs | Where-Object { $_ -notmatch 'linked_quest' }) -join "`n")`n`t]`n}`n"
    [IO.File]::WriteAllText((Join-Path $destino "chapters/$nome.snbt"), $cap, $utf8)
    $ordem++
}
# Metas do docs/livro-estilo.md: avisam, sem falhar, para o capitulo ser ajustado aos poucos.
$avisos = foreach ($c in $capitulos) {
    $ms = @($c.m | Where-Object { -not $_['link'] }); $n = $ms.Count
    if ($c['g'] -ne 'Museu' -and $n -gt 25) { "$($c.t): $n missoes (meta ate 25: dividir)" }
    $sem = @($ms | Where-Object { $_['marco'] -and -not $_['p'] }).Count
    if ($sem) { "$($c.t): $sem marco(s) sem item de progressao (p)" }
    foreach ($m in $ms) { if ($m['q'] -gt 16 -and -not $m['motivoQ']) { "$($c.t) > $($m.t): q = $($m['q']) sem motivoQ" } }
}
if ($avisos) { Write-Host "Metas do livro ($(@($avisos).Count) avisos, ver docs/livro-estilo.md):"; $avisos | ForEach-Object { Write-Host "  $_" } }
if ($erros) { throw "Livro com problemas:`n$($erros -join "`n")" }
# pt_br para o jogo em portugues; en_us igual, para quem trocou o idioma nao ver chaves no lugar do texto.
New-Item -ItemType Directory -Force (Join-Path $destino 'reward_tables') | Out-Null
Get-ChildItem (Join-Path $destino 'reward_tables') -Filter *.snbt | Remove-Item
$o = 0
foreach ($sid in $sacolasUsadas) {
    $null, $tema, $rar, $e = $sid.Split('_'); $e = [int]$e; $tp = $sacolaTipo[$rar]
    $its = @($sacolas[$tema][$rar] | Where-Object { $_[2] -le $e })
    if (-not $its) { throw "Sacola $tema/$rar sem item ate a era $e" }
    $tid = Id "tabela/$sid"; $nomeS = "$($tp.nome): $($temaNome[$tema])"; $lang += "`treward_table.$tid.title: $(Txt $nomeS)"
    $rs = foreach ($it in $its) { "`t`t{ count: $($it[1]), id: `"$(Id "tabela/$sid/$($it[0])")`", item: { count: 1, id: `"$($it[0])`" }, weight: 10.0f }" }
    $crate = "{ color: $($tp.cor), drops: { boss: 0, monster: 0, passive: 0 }, glow: $(if ($tp.brilho) { 'true' } else { 'false' }), item_name: $(Txt $nomeS), string_id: `"$sid`" }"
    [IO.File]::WriteAllText((Join-Path $destino "reward_tables/$tid.snbt"), "{`n`tid: `"$tid`"`n`tloot_crate: $crate`n`tloot_size: $($tp.sorteia)`n`torder_index: $o`n`trewards: [`n$($rs -join "`n")`n`t]`n}`n", $utf8)
    $o++
}
foreach ($l in 'pt_br', 'en_us') { [IO.File]::WriteAllText((Join-Path $destino "lang/$l.snbt"), "{`n$($lang -join "`n")`n}`n", $utf8) }
Write-Host "$($capitulos.Count) capitulos, $(@($capitulos | ForEach-Object { $_.m }).Count) missoes -> $destino"

# Cobertura: quantas missoes cada mod do mods.txt tem, em docs/missoes.md. Missao conta para um mod quando
# um id dela (item, bicho, estrutura, bioma, dimensao, conquista) e do mod, ou quando ela tem mod = 'slug'.
# Mod que nao precisa de missao fica em $semMissao com o motivo. Mod novo no mods.txt aparece como "falta".
$semMissao = @{
    'desempenho' = 'sodium', 'lithium', 'ferrite-core', 'modernfix', 'immediatelyfast', 'entityculling', 'createbetterfps', 'cf:1091339', 'clumps', 'yeetus-experimentus', 'c2me-neoforge', 'noisium'
    'visual ou som' = 'iris', 'fresh-animations', 'entity-model-features', 'entity-texture-features', '3dskinlayers', 'not-enough-animations', 'cubes-without-borders', 'chat-heads', 'pick-up-notifier'
    'servidor, login ou skin' = 'modflared', 'mixauth', 'skinrestorer', 'customskinloader', 'crash-assistant', 'bluemap'
    'biblioteca' = 'cf:404465', 'cf:404468', 'cf:885449', 'cf:943925', 'cf:889915', 'cf:1809664'
    'o proprio livro' = 'cf:289412'
    'decoracao: o livro nao pede para decorar' = 'beautify', 'bubblellaneous', 'connected-glass', 'handcrafted', 'macaws-bridges', 'macaws-doors', 'macaws-fences-and-walls', 'macaws-furniture', 'macaws-holidays', 'macaws-lights-and-lamps', 'macaws-paths-and-pavings', 'macaws-roofs', 'macaws-stairs', 'macaws-trapdoors', 'macaws-windows', 'rechiseled', 'twigs', 'underlay', 'create-deco', 'copycats', 'interiors', 'rechiseled-create'
    'bicho: fica no Zoologico' = 'archies-dinosaurs', 'creeper-overhaul', 'nyfs-spiders', 'variants-and-ventures'
    'diversao' = 'cf:896915', 'immersive-melodies', 'hats-renewed'
    'funciona sozinho ou so muda a tela' = 'guide-shelf', 'bobby-reneoforged', 'enchantment-descriptions', 'certain-questing-additions', 'ftb-quests-optimizer', 'bettersearch', 'appleskin', 'better-advancements', 'yungs-menu-tweaks', 'polymorph', 'travelers-titles', 'sodium-dynamic-lights', 'tectonic', 'yungs-bridges', 'yungs-extras', 'easy-anvils', 'mac-input-fixes-neoforged', 'double-doors', 'cf:1834655', 'araxers-bestiary', 'useful-spyglass', 'buildprint', 'createschematicchecker', 'create-blueprint-tweaks', 'visual-blueprint-materials', 'create-bright-ponders'
    'ajuda no JEI' = 'just-enough-effect-descriptions-jeed', 'justenoughbreeding', 'advanced-loot-info', 'just-enough-professions-jep', 'just-enough-archaeology', 'just-enough-beacons-reforged', 'just-enough-mekanism-multiblocks', 'jea', 'jei-crafting-tree', 'cf:1733311', 'durability-tooltip', 'tips', 'more-overlays-updated', 'betterf3', 'searchables', 'trashslot', 'netherportalfix', 'fast-ip-ping', 'packet-fixer', 'ksyxis', 'reeses-sodium-options', 'create-jei-compat', 'create-aeronautics-ultimatefactory-recipe-fix', 'jefa', 'jei-integration-reborn', 'jei-trim-hider', 'jeioptimizer', 'jerm', 'sophisticated-jei-index', 'uei'
}
# Meta fixa para mod com muitas variantes (madeira, cor) que inflam a contagem de itens.
$metaFixa = @{ 'storage-delight' = 3; 'botany-pots' = 4; 'cf:415438' = 8; 'macaws-furniture' = 4; 'macaws-roofs' = 2; 'macaws-windows' = 2; 'macaws-doors' = 2; 'macaws-bridges' = 2; 'macaws-fences-and-walls' = 2; 'handcrafted' = 4; 'sophisticated-storage' = 6; 'createdeco' = 3; 'create-deco' = 3; 'copycats' = 2; 'advanced-netherite' = 3; 'interiors' = 2; 'biomes-o-plenty' = 6; 'galosphere' = 6; 'cf:896915' = 4; 'cf:386134' = 2; 'underlay' = 1; 'akashic-tome' = 1; 'cf:630272' = 1; 'easy-villagers' = 3; 'easy-mob-farm' = 4; 'item-descriptions' = 1; 'macaws-holidays' = 4; 'macaws-paths-and-pavings' = 4; 'rechiseled' = 2; 'twigs' = 5; 'macaws-stairs' = 2; 'macaws-trapdoors' = 2; 'rechiseled-create' = 2; 'macaws-biomes-o-plenty' = 2 }
$motivo = @{}; foreach ($k in $semMissao.Keys) { foreach ($s in $semMissao[$k]) { $motivo[$s] = $k } }
if (Test-Path $jarsDir) {
    # slug -> jar (sha1 do .pw.toml) -> modIds do neoforge.mods.toml (com os mods embutidos).
    $pwDir = Join-Path $root 'modpack/pack'
    $porCf = @{}; $porSlug = @{}; $nomeMod = @{}
    foreach ($f in Get-ChildItem $pwDir -Recurse -Filter *.pw.toml) {
        $t = [IO.File]::ReadAllText($f.FullName)
        $sha = [regex]::Match($t, 'hash = "([0-9a-f]{40})"').Groups[1].Value
        $porSlug[$f.Name -replace '\.pw\.toml$', ''] = $sha; $nomeMod[$f.Name -replace '\.pw\.toml$', ''] = [regex]::Match($t, '(?m)^name = "(.*)"').Groups[1].Value
        $cf = [regex]::Match($t, 'project-id = (\d+)'); if ($cf.Success) { $porCf["cf:$($cf.Groups[1].Value)"] = $sha; $nomeMod["cf:$($cf.Groups[1].Value)"] = $nomeMod[$f.Name -replace '\.pw\.toml$', ''] }
    }
    # Traducao: chaves pt_br que existem para cada namespace, juntando o jar, o nosso pacote minezada-pt-br e o
    # Brazilian Project (zip baixado uma vez para tools/, pelo sha1 do .pw.toml).
    $ptK = @{}
    function Somar-Pt($ns, $txt) { if (-not $ptK[$ns]) { $ptK[$ns] = New-Object Collections.Generic.HashSet[string] }; foreach ($k in [regex]::Matches($txt, '"([^"\\]+)"\s*:')) { [void]$ptK[$ns].Add($k.Groups[1].Value) } }
    foreach ($f in Get-ChildItem (Join-Path $root 'modpack/arquivos/resourcepacks/minezada-pt-br/assets') -Recurse -Filter pt_br.json -ErrorAction SilentlyContinue) { Somar-Pt $f.Directory.Parent.Name ([IO.File]::ReadAllText($f.FullName)) }
    $bpToml = [IO.File]::ReadAllText((Join-Path $root 'modpack/pack/resourcepacks/brazilian-project.pw.toml'))
    $bpZip = Join-Path $root "tools/brazilian-project-$([regex]::Match($bpToml, 'hash = "([0-9a-f]+)"').Groups[1].Value).zip"
    if (-not (Test-Path $bpZip)) { Invoke-WebRequest ([regex]::Match($bpToml, 'url = "([^"]+)"').Groups[1].Value) -OutFile $bpZip -UseBasicParsing -Headers @{ 'User-Agent' = 'minezada-pack' } }
    $z = [IO.Compression.ZipFile]::OpenRead($bpZip)
    foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/pt_br\.json$' }) { $ns = $e.FullName.Split("/")[1]; $r = New-Object IO.StreamReader $e.Open(); Somar-Pt $ns $r.ReadToEnd(); $r.Dispose() }
    $z.Dispose()
    $enK = @{}
    $modIds = @{}; $itens = @{}
    foreach ($sha in @($porSlug.Values) + @($porCf.Values) | Sort-Object -Unique) {
        $j = Join-Path $jarsDir "$sha.jar"; if (-not (Test-Path $j)) { continue }
        $z = [IO.Compression.ZipFile]::OpenRead($j); $ids = @(); $qtd = 0
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^META-INF/(neoforge\.)?mods\.toml$' }) {
            $r = New-Object IO.StreamReader $e.Open(); $ids += [regex]::Matches($r.ReadToEnd(), 'modId\s*=\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value }; $r.Dispose() }
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/[^/]+/lang/en_us\.json$' }) {
            $r = New-Object IO.StreamReader $e.Open(); $qtd += [regex]::Matches($r.ReadToEnd(), '"(?:item|block)\.[a-z0-9_]+\.[a-z0-9_]+"\s*:').Count; $r.Dispose() }
        $itens[$sha] = $qtd
        # Chaves em ingles (en_us) e quantas tem pt_br em algum lugar.
        $tot = 0; $trad = 0
        $ptJar = @{}; foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/pt_br\.json$' }) { $r = New-Object IO.StreamReader $e.Open(); $ptJar[$e.FullName.Split("/")[1]] = $r.ReadToEnd(); $r.Dispose() }
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/en_us\.json$' }) {
            $ns = $e.FullName.Split("/")[1]; $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
            $tem = New-Object Collections.Generic.HashSet[string]
            if ($ptJar[$ns]) { foreach ($k in [regex]::Matches($ptJar[$ns], '"([^"\\]+)"\s*:')) { [void]$tem.Add($k.Groups[1].Value) } }
            foreach ($k in [regex]::Matches($txt, '"([^"\\]+)"\s*:')) { $tot++; if ($tem.Contains($k.Groups[1].Value) -or ($ptK[$ns] -and $ptK[$ns].Contains($k.Groups[1].Value))) { $trad++ } }
        }
        $enK[$sha] = @($tot, $trad)
        # Namespaces dos assets e data contam tambem (mod com id diferente do namespace, como o Aeronautics).
        $ids += $z.Entries | ForEach-Object { if ($_.FullName -match '^(?:assets|data)/([a-z0-9_.-]+)/') { $matches[1] } }
        $z.Dispose()
        $modIds[$sha] = @($ids | Where-Object { $_ -notin 'minecraft', 'neoforge', 'c', 'forge' } | Sort-Object -Unique)
    }
    # Linhas por categoria e mod em ordem alfabetica (sem acento; ordinal para dar igual no PS 5.1 e 7).
    $chave = { param($s) (($s.Normalize([Text.NormalizationForm]::FormD) -replace '\p{Mn}', '').ToLowerInvariant()) }
    $dl = New-Object 'Collections.Generic.SortedDictionary[string,string]' ([StringComparer]::Ordinal)
    $linhas = @(); $cat = ''; $resumo = @{ falta = 0; pouco = 0; ok = 0; nao = 0; semTrad = 0 }
    foreach ($l in [IO.File]::ReadAllLines((Join-Path $root 'modpack/mods.txt'))) {
        if ($l -match '^## (.+)') { $cat = $matches[1]; continue }
        if ($cat -match '^(Pacotes de recursos|Shaders|Desempenho)') { $resumo.nao++; continue }
        if ($l -match '^\s*(#|$)') { continue }
        $slug, $desc = $l -split '\s*\|\s*', 2; $slug = $slug.Trim()
        $sha = if ($slug -like 'cf:*') { $porCf[$slug] } else { $porSlug[$slug] }
        # Namespace usado por outro mod do pack (ex.: create) so conta para o dono do jar.
        $ns = if ($sha -and $modIds[$sha]) { $modIds[$sha] } else { @() }
        if ($slug -ne 'create') { $ns = @($ns | Where-Object { $_ -ne 'create' }) }
        $caps = @{}; $n = 0
        foreach ($c in $capitulos) { foreach ($m in $c.m) {
            $ids = @($m['item'], $m['mata'], $m['estrutura'], $m['bioma'], $m['dim'], $m['conquista'], $m['observa'], $m['olhaBicho']) | Where-Object { $_ }
            if (@($m['mod']) -contains $slug -or @($ids | Where-Object { $ns -contains $_.Split(':')[0] }).Count) { $n++; $caps[$c.t] = 1 } } }
        # Meta pelo tamanho do mod: itens com nome no idioma do jar.
        $qi = if ($sha) { [int]$itens[$sha] } else { 0 }
        $meta = if ($metaFixa[$slug]) { $metaFixa[$slug] } elseif ($qi -eq 0) { 1 } elseif ($qi -le 30) { 3 } elseif ($qi -le 150) { 5 } else { 10 }
        $st = if ($motivo[$slug] -and $n -eq 0) { $resumo.nao++; "nao precisa ($($motivo[$slug]))" } elseif ($n -eq 0) { $resumo.falta++; '**falta**' } elseif ($n -lt $meta) { $resumo.pouco++; 'pouco' } else { $resumo.ok++; 'ok' }
        $nm = if ($nomeMod[$slug]) { $nomeMod[$slug] } else { $slug }
        # Traducao em %: arredonda para baixo, para 99,9% nao virar 100%.
        $tr = if ($sha -and $enK[$sha] -and $enK[$sha][0]) { $pct = [math]::Floor(100 * $enK[$sha][1] / $enK[$sha][0]); if ($pct -lt 100) { $resumo.semTrad++ }; "$pct%" } else { '-' }
        $dl["$(& $chave $cat)`0$(& $chave $nm)`0$slug"] = "| $cat | $nm (``$slug``) | $qi | $n/$meta | $st | $tr | $(($caps.Keys | Sort-Object) -join ', ') |"
    }
    $linhas = @($dl.Values)
    $doc = @(
        '# Painel do pack: missoes e traducao'
        ''
        'Gerado pelo `scripts/missoes.ps1`. Nao edite a mao: rode o script depois de mexer no livro, no `mods.txt` ou na traducao. A Action Pack abre a issue "Pack incompleto" com o que falta.'
        ''
        "$($capitulos.Count) capitulos, $(@($capitulos | ForEach-Object { $_.m }).Count) missoes. Mods: $($resumo.ok) ok, $($resumo.pouco) abaixo da meta, $($resumo.falta) faltando, $($resumo.nao) sem necessidade de missao. Traducao: $($resumo.semTrad) mods abaixo de 100% em pt-BR."
        ''
        'Meta de missoes pelo tamanho do mod: sem itens 1, ate 30 itens 3, ate 150 itens 5, mais que isso 10 (menos os de $metaFixa no missoes.ps1, com muitas variantes de madeira ou cor).'
        ''
        'pt-BR: textos do mod (en_us) com traducao no proprio mod, no Brazilian Project ou no pacote `minezada-pt-br` (modpack/arquivos/resourcepacks).'
        ''
        '| Categoria | Mod | Itens | Missoes/meta | Status | pt-BR | Capitulos |'
        '|---|---|---|---|---|---|---|'
    ) + $linhas
    [IO.File]::WriteAllText((Join-Path $root 'docs/missoes.md'), ($doc -join "`n") + "`n", (New-Object Text.UTF8Encoding $false))
    Write-Host "Cobertura: $($resumo.ok) ok, $($resumo.pouco) pouco, $($resumo.falta) falta, $($resumo.nao) nao precisa -> docs/missoes.md"
}
