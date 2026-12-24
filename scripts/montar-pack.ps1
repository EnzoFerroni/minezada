# Gera modpack/pack (packwiz, usado pelo jogo e pelo servidor), o zip do Prism e a lista de docs/mods.md a partir
# de modpack/mods.txt, resolvendo versoes e dependencias obrigatorias no Modrinth para o loader e a versao abaixo.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/montar-pack.ps1 (Mac: pwsh scripts/montar-pack.ps1) [-Versao 1.0.0] [-Atualizar]
# Versoes fixas: cada mod repete a versao do modpack/pack atual (o link de cada arquivo tem o id da versao); mod novo
# pega a mais nova. -Atualizar busca a versao mais nova de todos (revise a lista de mudancas antes do push).
# Trava: so entra versao publicada ha 7 dias ou mais. Conserto urgente: conferir o mod e por a versao em $presas.
param([string]$Versao = (Get-Date -Format 'yyyy.MM.dd'), [switch]$Atualizar)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'

$mc = '1.21.1'
$loader = 'neoforge'
$root = Split-Path $PSScriptRoot -Parent
$api = 'https://api.modrinth.com/v2'
$packUrl = 'https://raw.githubusercontent.com/EnzoFerroni/minezada/main/modpack/pack/pack.toml'
$servidor = 'minezada.dpdns.org'  # tunel da Cloudflare: o TXT do dominio manda o Modflared para mc.minezada.dpdns.org
$tunel = 'molecule-spindle.tun.ply.gg'  # playit: endereco fixo do tunel (segredos/playit-endereco.txt no Drive)
$h = @{ 'User-Agent' = 'minezada-modpack-builder/1.0' }

# Downloads com novas tentativas: o Modrinth corta por limite (429) e o GitHub as vezes trava no CI.
# 404 e outros erros do cliente falham na hora. -MaximumRetryCount so existe no PS 7.
function Tentar([scriptblock]$bloco) {
    for ($i = 1; ; $i++) {
        try { return & $bloco }
        catch {
            $cod = 0; if ($_.Exception.Response) { $cod = [int]$_.Exception.Response.StatusCode }
            if ($i -ge 4 -or ($cod -ge 400 -and $cod -lt 500 -and $cod -ne 429)) { throw }
            Write-Host "  falhou ($($_.Exception.Message)); tentando de novo em $($i * 20) s"
            Start-Sleep ($i * 20)
        }
    }
}

# Le como UTF-8 (o PS 5.1 decodifica como Latin-1 e quebra emoji/acento) e achata arrays JSON.
function Get-Api($path) {
    $r = Tentar { Invoke-WebRequest "$api/$path" -Headers $h -UseBasicParsing }
    @([Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray()) | ConvertFrom-Json) | ForEach-Object { $_ }
}

# Trava de 7 dias: conta de autor invadida costuma ser descoberta em poucos dias. Fica a versao que o pack ja usa ($fixa)
# e as antigas o bastante; as recusadas aparecem no log. Sem data, o cast falha e a montagem para.
$diasMin = 7
function Maduras($versoes, $campoData, $campoId, $fixa, $nome) {
    foreach ($x in $versoes) {
        $dias = ([DateTime]::UtcNow - ([datetime]$x.$campoData).ToUniversalTime()).TotalDays
        if ($dias -ge $diasMin -or ($fixa -and "$($x.$campoId)" -eq $fixa)) { $x }
        else { Write-Host "  $nome $($x.$campoId): publicada ha $([int][math]::Floor($dias)) dia(s), espera completar $diasMin" }
    }
}

$filtroMc = 'game_versions=' + [uri]::EscapeDataString("[`"$mc`"]")
$filtro = 'loaders=' + [uri]::EscapeDataString("[`"$loader`"]") + "&$filtroMc"
$pastas = @{ mod = 'mods'; resourcepack = 'resourcepacks'; shader = 'shaderpacks'; datapack = 'moonlight-global-datapacks' }
# Datapacks (loader "datapack" no Modrinth): o Moonlight carrega a pasta global em todo mundo do servidor. O pacote
# de recursos que vem junto (required-resource-pack) vai para o jogo como "<slug>-recursos", ja ligado.
$datapacks = @('bubblellaneous')
# So de servidor mesmo que o Modrinth aceite no cliente.
$soServidor = @('chunky')
# Fica so no jogo, mesmo que o site diga outra coisa (o CurseForge nao diz o lado).
$soCliente = @('best-in-pack')
# O Modrinth marca so servidor, mas o 7.5 so abre as duas folhas juntas se o jogador tambem tiver (#249).
$tambemCliente = @('double-doors')
# Opcionais (slug = descricao): o packwiz mostra uma janela na primeira abertura para cada um marcar (vem desmarcado).
$opcionais = @{}
# Pacotes de recursos que ja vem ligados, nesta ordem (o ultimo tem prioridade:
# Fresh Animations em cima para os mobs; a traducao pt-BR por ultimo, por cima de tudo). O jogar liga os desta lista ate em quem ja tinha options.txt.
$rpLigados = @('fast-better-grass', 'simple-grass-flowers', 'better-leaves',
    '3d-crops', 'better-lanterns', 'cubic-sun-moon', 'fresh-waystones-texture', 'low-shield-pack', 'low-on-fire',
    'fresh-animations', 'fresh-animations-extensions', 'bubblellaneous-recursos', 'brazilian-project')
# Versao presa (id da versao no Modrinth), vale ate com -Atualizar.
# Accessories 1.1.0-beta.53: minimo que o Hamster aceita. O Aether embute a beta.48, que impede o
# servidor de abrir; a avulsa tem prioridade sobre a embutida.
# CustomSkinLoader 14.21.1-ForgeV3: testado no NeoForge 1.21.1; a Universal 15.x derruba o jogo (MCCustomSkinLoader#387).
# Structory e Towers: as versoes 26.x vem marcadas para 1.21.1 no Modrinth, mas o jogo recusa o jar.
# Sodium 0.8.13: a 0.8.15 declara incompatible com o veil 4.3.2 do Sable. Create Better FPS
# e Sodium Extra presos nas versoes que aceitam a 0.8.13.
# Farmer's Delight 1.3.4, Mob Capturing Tool 4.1.0 (cf), Emotecraft 2.4.12 e Hats Renewed 21.1.3: o mods/minezada-corte do
# pack (fonte em modpack/corte-rapido) so aceita estas;
# com outra, o jogo nao abre.
# Bobby 5.2.4-0.4: a versao medida no Mac e no Windows (#257).
$presas = @{ 'bobby-reneoforged' = 'ohyA90nX'; 'farmers-delight' = 'XTVZDOol'; 'emotecraft' = 'fu6N0NgM'; 'hats-renewed' = 'w2L6Xp7S'; 'cf:630272' = '6073136'; 'accessories' = 'Fb55Fgjz'; 'customskinloader' = '9B1Mb9IZ'; 'structory' = 'MXU49bpN'; 'structory-towers' = 'lefqbuOP'; 'sodium' = 'uMOpc5uV'; 'createbetterfps' = 'dxmPYimo'; 'sodium-extra' = 'T819dLGI'; 'easy-mob-farm' = 'kD2icdGb' }
# Dependencias que o jar exige mas a versao no Modrinth nao declara (ids de projeto do Modrinth).
# Hamster 3.7.0: architectury, geckolib, fzzy-config, patchouli e accessories (ver acima).
$depsExtras = @{ 'create-railways-navigator' = @('sbIsGaOV'); 'adorable-hamster-pets' = @('lhGA9TYQ', '8BmcQJ2H', 'hYykXjDp', 'nU0bVIaL', 'jtmvUHXj') ; 'emotecraft' = @('gedNE4y2'); 'lets-do-vinery' = @('fUmGbGfK') }  # playerAnimator: o Modrinth marca como embutido, o jar exige
$linhas = Get-Content (Join-Path $root 'modpack/mods.txt') -Encoding UTF8
$pedidos = foreach ($l in $linhas) { if ($l -match '^\s*((?:cf:)?[a-z0-9_-]+)\s*\|') { $matches[1] } }

# Mods do CurseForge ("cf:<id>" no mods.txt): so entram se o autor libera download por outros programas
# (allowModDistribution), para o packwiz baixar sozinho como os do Modrinth. Dependencias obrigatorias deles
# precisam estar no mods.txt (o script avisa). Chave da API: CURSEFORGE_KEY ou segredos/curseforge.txt na pasta do Drive.
$cfPedidos = @($pedidos | Where-Object { $_ -like 'cf:*' }); $pedidos = @($pedidos | Where-Object { $_ -notlike 'cf:*' })
function Get-Cf($path) {
    if (-not $script:cfKey) {
        $script:cfKey = $env:CURSEFORGE_KEY
        $sync = if (Test-Path (Join-Path $root 'config.env')) { (Select-String (Join-Path $root 'config.env') -Pattern '^SYNC_DIR="?(.*?)"?\s*$' | Select-Object -First 1).Matches.Groups[1].Value }
        if (-not $script:cfKey -and $sync -and (Test-Path (Join-Path $sync 'segredos/curseforge.txt'))) { $script:cfKey = (Get-Content (Join-Path $sync 'segredos/curseforge.txt') -Raw).Trim() }
        if (-not $script:cfKey) { throw 'Mod do CurseForge no mods.txt e sem chave da API (CURSEFORGE_KEY ou segredos/curseforge.txt no Drive)' }
    }
    $r = Tentar { Invoke-WebRequest "https://api.curseforge.com/v1/$path" -Headers @{ 'x-api-key' = $script:cfKey; 'User-Agent' = $h['User-Agent'] } -UseBasicParsing }
    ([Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray()) | ConvertFrom-Json).data
}

# Pack anterior (modpack/pack): lista de arquivos (para mostrar o que mudou) e a versao de cada projeto (para
# repetir; o link de cada arquivo tem o id do projeto e da versao).
$antes = @(); $fixas = @{}
$neoAntes = if (Test-Path (Join-Path $root 'modpack/pack/pack.toml')) { [regex]::Match((Get-Content (Join-Path $root 'modpack/pack/pack.toml') -Raw), 'neoforge = "(.+?)"').Groups[1].Value }
foreach ($m in Get-ChildItem (Join-Path $root 'modpack/pack') -Filter *.pw.toml -Recurse -ErrorAction SilentlyContinue) {
    $c = Get-Content $m.FullName -Raw -Encoding UTF8
    if ($c -match '(?m)^filename = "(.+)"') { $antes += "$($m.Directory.Name)/$($matches[1])" }
    if ($c -match '/data/([^/]+)/versions/([^/]+)/') { $fixas[$matches[1]] = $matches[2] }
    if ($c -match '(?m)^project-id = (\d+)\s+file-id = (\d+)') { $fixas["cf:$($matches[1])"] = $matches[2] }
}
$vistos = @{}; $projs = [ordered]@{}; $info = @{}; $pwMods = @()
$fila = New-Object System.Collections.Queue
$pedidos | ForEach-Object { $fila.Enqueue($_) }
while ($fila.Count) {
    $id = $fila.Dequeue()
    $p = Get-Api "project/$id"
    if ($vistos[$p.id]) { continue }
    $vistos[$p.id] = $true
    $dp = $p.slug -in $datapacks
    $pasta = $pastas[$(if ($dp) { 'datapack' } else { $p.project_type })]
    if (-not $pasta) { throw "$($p.slug): tipo $($p.project_type) nao suportado" }
    if ($presas[$p.slug]) { $v = Get-Api "version/$($presas[$p.slug])" }
    elseif ($fixas[$p.id] -and -not $Atualizar) { $v = Get-Api "version/$($fixas[$p.id])" }
    else {
        # Pacotes de recursos e shaders nao tem loader NeoForge: filtra so pela versao do jogo.
        $vs = Get-Api "project/$($p.id)/version?$(if ($p.project_type -eq 'mod' -and -not $dp) { $filtro } else { $filtroMc })"
        $vs = @(Maduras $vs 'date_published' 'id' $fixas[$p.id] $p.slug)
        $v = ($vs | Where-Object version_type -eq 'release' | Select-Object -First 1)
        if (-not $v) { $v = $vs | Select-Object -First 1 }
    }
    if (-not $v) { throw "$($p.slug): sem versao para $loader $mc com $diasMin dias ou mais" }
    $f = $v.files | Where-Object primary | Select-Object -First 1
    if (-not $f) { $f = $v.files[0] }
    $deps = @($v.dependencies | Where-Object { $_.dependency_type -eq 'required' -and $_.project_id } | ForEach-Object project_id) + @($depsExtras[$p.slug] | Where-Object { $_ })
    $deps | ForEach-Object { $fila.Enqueue($_) }
    $projs[$p.id] = [pscustomobject]@{ p = $p; v = $v; f = $f; pasta = $pasta; deps = $deps
        cliente = ($p.client_side -ne 'unsupported' -or $p.slug -in $tambemCliente) -and $p.slug -notin $soServidor -and -not $dp; servidor = $p.server_side -ne 'unsupported' -and $p.slug -notin $soCliente }
    $rf = if ($dp) { $v.files | Where-Object file_type -eq 'required-resource-pack' | Select-Object -First 1 }
    if ($rf) {
        $projs["$($p.id)-recursos"] = [pscustomobject]@{ p = [pscustomobject]@{ slug = "$($p.slug)-recursos"; title = "$($p.title) (recursos)"; icon_url = $p.icon_url }
            v = $v; f = $rf; pasta = 'resourcepacks'; deps = @(); cliente = $true; servidor = $false }
    }
    Write-Host ('{0,-30} {1}' -f $p.slug, $v.version_number)
}
# Dependencia do CurseForge que o pack ja traz pelo Modrinth (id do CurseForge = id do Modrinth).
$cfNoModrinth = @{ '419699' = 'lhGA9TYQ'; '531761' = 'MBAkmtvl'; '570073' = 'G1hIVOrD'; '328085' = 'LNytGWDc'; '246640' = 'C95ReXie'; '398521' = 'R2OftAxM'; '255308' = 'YhmgMVyu' }  # Architectury API, Balm, Resourceful Lib, Create, Mystical Agriculture, Farmer's Delight, Aether
# Mods que o autor bloqueia para outros programas, mas liberou para este pack por mensagem (id do CurseForge).
$cfPermitidos = @{ '1834655' = 'liberado pelo autor em 2026-12-09' }
$cfPedidos += @($cfPermitidos.Keys | ForEach-Object { "cf:$_" } | Where-Object { $_ -notin $cfPedidos })
$cfIds = @($cfPedidos | ForEach-Object { $_.Substring(3) }) + @($cfNoModrinth.Keys | Where-Object { $projs[$cfNoModrinth[$_]] })
$cfFila = New-Object System.Collections.Queue
$cfPedidos | ForEach-Object { $cfFila.Enqueue($_) }
while ($cfFila.Count) {
    $chave = $cfFila.Dequeue(); $cid = $chave.Substring(3)
    if ($projs[$chave]) { continue }
    $m = Get-Cf "mods/$cid"
    if (@($projs.Values | Where-Object { $_.p.slug -eq $m.slug -and -not $_.p.chave })) { throw "$($m.name) (cf:$cid) ja vem pelo Modrinth: coloque em `$cfNoModrinth" }
    if (-not $m.allowModDistribution -and -not $cfPermitidos[$cid]) { throw "$($m.name) (cf:$cid): o autor nao libera download por outros programas; cada jogador teria que baixar na mao" }
    $cf = if ($presas[$chave]) { Get-Cf "mods/$cid/files/$($presas[$chave])" }
        elseif ($fixas[$chave] -and -not $Atualizar) { Get-Cf "mods/$cid/files/$($fixas[$chave])" }
        else {
            # Release primeiro; beta so quando o mod nao tem release (Framework do MrCrayfish).
            $arqs = @(Get-Cf "mods/$cid/files?gameVersion=$mc&modLoaderType=6&pageSize=50")
            $arqs = @(Maduras $arqs 'fileDate' 'id' $fixas[$chave] $m.slug)
            @($arqs | Where-Object releaseType -eq 1) + @($arqs | Where-Object releaseType -eq 2) | Select-Object -First 1
        }
    if (-not $cf) { throw "$($m.name) (cf:$cid): sem arquivo release para $loader $mc com $diasMin dias ou mais" }
    # Dependencia obrigatoria do CurseForge entra sozinha (se ja vem pelo Modrinth, va para $cfNoModrinth).
    $cf.dependencies | Where-Object { $_.relationType -eq 3 -and "$($_.modId)" -notin $cfIds } | ForEach-Object { $cfIds += "$($_.modId)"; $cfFila.Enqueue("cf:$($_.modId)") }
    $url = if ($cf.downloadUrl) { $cf.downloadUrl } else { "https://edge.forgecdn.net/files/$([math]::Floor($cf.id / 1000))/$($cf.id % 1000)/$([uri]::EscapeDataString($cf.fileName))" }
    $projs[$chave] = [pscustomobject]@{ p = [pscustomobject]@{ slug = $m.slug; title = $m.name; icon_url = $m.logo.thumbnailUrl; chave = $chave; link = $m.links.websiteUrl; cf = "$cid $($cf.id)" }
        v = [pscustomobject]@{ version_number = $cf.displayName }; f = [pscustomobject]@{ filename = $cf.fileName; url = $url; hashes = @{ sha1 = ($cf.hashes | Where-Object algo -eq 1).value }; size = $cf.fileLength }
        pasta = 'mods'; deps = @(); cliente = $true; servidor = $m.slug -notin $soCliente }
    Write-Host ('{0,-30} {1} (CurseForge)' -f $m.slug, $cf.displayName)
}
# Jar fixo de fora do Modrinth e do CurseForge (slug, nome, versao, url, sha1, tamanho, pagina); o avulso vence o embutido.
# Ponder 1.0.92: o 1.0.82 embutido no Create 6.0.10 derruba a abertura as vezes (ConcurrentModificationException
# em StitchedSprite quando addons do Create montam em paralelo); o 1.0.92 usa ConcurrentHashMap.
# minezada-corte: o nosso mod (fonte em modpack/corte-rapido) fica anexado a uma Release, sem jar compilado no repo.
# Versao nova: anexar o jar a uma Release e trocar versao, url, sha1 e tamanho. Nao apagar a Release que a url usa.
$jarsFixos = @(@('ponder', 'Ponder', '1.0.92+mc1.21.1', 'https://maven.createmod.net/net/createmod/ponder/ponder-neoforge/1.0.92+mc1.21.1/ponder-neoforge-1.0.92+mc1.21.1.jar', 'ff593fa654f793bbfcf17e5a29f5c5d84a95b716', 822405, 'https://github.com/Creators-of-Create/Ponder'),
    @('minezada-corte', 'Minezada Corte', '1.2.0', 'https://github.com/EnzoFerroni/minezada/releases/download/v2026.12.17.1/minezada-corte-1.2.0.jar', 'e8cdf19848e4c0b42865338bef6715ed0083777f', 5185, 'https://github.com/EnzoFerroni/minezada/tree/main/modpack/corte-rapido'))
foreach ($j in $jarsFixos) {
    $projs["url:$($j[0])"] = [pscustomobject]@{ p = [pscustomobject]@{ slug = $j[0]; title = $j[1]; link = $j[6] }
        v = [pscustomobject]@{ version_number = $j[2] }; f = [pscustomobject]@{ filename = Split-Path $j[3] -Leaf; url = $j[3]; hashes = @{ sha1 = $j[4] }; size = $j[5] }
        pasta = 'mods'; deps = @(); cliente = $true; servidor = $true }
}

# Dependencia vai para todo lado onde algum mod que precisa dela esta: o Modrinth marca algumas como
# "so servidor" (ex: Lithostitched) mesmo quando o mod que depende delas tambem roda no cliente.
do {
    $mudou = $false
    foreach ($x in $projs.Values) {
        foreach ($d in $x.deps) {
            $y = $projs[$d]
            if ($x.cliente -and -not $y.cliente) { $y.cliente = $true; $mudou = $true }
            if ($x.servidor -and -not $y.servidor) { $y.servidor = $true; $mudou = $true }
        }
    }
} while ($mudou)

foreach ($x in $projs.Values) {
    $p = $x.p; $v = $x.v; $f = $x.f
    $info[$(if ($p.chave) { $p.chave } else { $p.slug })] = [pscustomobject]@{ titulo = $p.title; versao = $v.version_number; servidor = $x.servidor; icone = $p.icon_url
        link = $(if ($p.link) { $p.link } else { "https://modrinth.com/mod/$($p.slug)" }) }
    $lado = if (-not $x.servidor) { 'client' } elseif (-not $x.cliente) { 'server' } else { 'both' }
    $pwMods += [pscustomobject]@{ slug = $p.slug; titulo = $p.title; arquivo = $f.filename; url = $f.url; sha1 = $f.hashes.sha1; tamanho = [long]$f.size; lado = $lado; pasta = $x.pasta; cf = $p.cf }
}

# NeoForge mais novo que o Prism ja conhece: o meta dele atrasa algumas horas em relacao ao maven,
# e uma versao que ainda nao esta la faz a instancia falhar ao abrir.
$metaNeo = [Text.Encoding]::UTF8.GetString((Tentar { Invoke-WebRequest 'https://meta.prismlauncher.org/v1/net.neoforged/index.json' -UseBasicParsing }).RawContentStream.ToArray()) | ConvertFrom-Json
$neo = (Maduras @($metaNeo.versions | Where-Object { $_.version -like "$($mc.Substring(2)).*" }) 'releaseTime' 'version' $neoAntes 'neoforge' | Select-Object -First 1).version  # "21.1.*"
# Versao fixa como a dos mods (trocar o NeoForge faz o Prism de quem abre sem o atalho perguntar "Update"). -Atualizar busca a mais nova.
if ($neoAntes -and -not $Atualizar -and ($metaNeo.versions | Where-Object version -eq $neoAntes)) { $neo = $neoAntes }
if (-not $neo) { throw "Nenhum NeoForge para $mc no meta do Prism" }
$tmp = Join-Path ([IO.Path]::GetTempPath()) "minezada-pack-$PID"
New-Item -ItemType Directory -Force $tmp | Out-Null

# O que mudou desde o pack anterior: revisar antes do push (versao nova de mod = codigo novo no PC de todos).
$depois = @($pwMods | ForEach-Object { "$($_.pasta)/$($_.arquivo)" })
$saiu = @($antes | Where-Object { $_ -notin $depois }); $entrou = @($depois | Where-Object { $_ -notin $antes })
Write-Host "`nMudancas desde o pack anterior: $(if (-not ($saiu + $entrou)) { 'nenhuma' })"
$saiu | ForEach-Object { Write-Host "  - $_" }
$entrou | ForEach-Object { Write-Host "  + $_" }

# Hash do instalador do NeoForge, que o iniciar confere antes de rodar. So muda junto com a versao.
$neoSoma = Join-Path $root 'modpack/neoforge.sha256'
if (-not (Test-Path $neoSoma) -or -not (Get-Content $neoSoma -Raw).StartsWith("$neo ")) {
    $neoJar = Join-Path $tmp 'neoforge-installer.jar'
    Tentar { Invoke-WebRequest "https://maven.neoforged.net/releases/net/neoforged/neoforge/$neo/neoforge-$neo-installer.jar" -OutFile $neoJar -UseBasicParsing }
    Escrever $neoSoma "$neo $(Sha256 $neoJar)`n"
}

# Formato packwiz em modpack/pack: o Prism le pelo link raw do GitHub a cada abertura e sincroniza os mods.
$utf8 = New-Object Text.UTF8Encoding $false
function Escrever($caminho, $texto) { [IO.File]::WriteAllText($caminho, $texto.Replace("`r`n", "`n"), $utf8) }
function Sha256($caminho) { (Get-FileHash $caminho -Algorithm SHA256).Hash.ToLower() }
function Toml($s) { '"' + $s.Replace('\', '\\').Replace('"', '\"') + '"' }
$pw = Join-Path $root 'modpack/pack'
if (Test-Path $pw) { Remove-Item -Recurse -Force $pw }
$pastas.Values | ForEach-Object { New-Item -ItemType Directory -Force (Join-Path $pw $_) | Out-Null }
$idx = "hash-format = `"sha256`"`n"
# Ordem fixa (ordinal, igual no Windows e no Mac): a ordem da fila do Modrinth muda e trocava o hash do pack sem mudar mod.
# (Array.Sort com chaves e itens nao move os itens no PS 5.1: por isso o dicionario ordenado.)
$ordenado = New-Object 'Collections.Generic.SortedDictionary[string,object]' ([StringComparer]::Ordinal)
foreach ($m in $pwMods) { $ordenado["$($m.pasta)/$($m.slug)"] = $m }
$pwMods = @($ordenado.Values)
foreach ($m in $pwMods) {
    $rel = "$($m.pasta)/$($m.slug).pw.toml"  # o packwiz instala o arquivo na pasta do metafile
    $opc = if ($opcionais[$m.slug]) { "`n[option]`noptional = true`ndefault = false`ndescription = $(Toml $opcionais[$m.slug])`n" } else { '' }
    Escrever (Join-Path $pw $rel) "name = $(Toml $m.titulo)`nfilename = $(Toml $m.arquivo)`nside = `"$($m.lado)`"`n`n[download]`nurl = $(Toml $m.url)`nhash-format = `"sha1`"`nhash = `"$($m.sha1)`"`n$opc$(if ($m.cf) { $c = $m.cf.Split(' '); "`n[update.curseforge]`nproject-id = $($c[0])`nfile-id = $($c[1])`n" })"
    $idx += "`n[[files]]`nfile = `"$rel`"`nhash = `"$(Sha256 (Join-Path $pw $rel))`"`nmetafile = true`n"
}
# Arquivos soltos (perfis de grafico etc) de modpack/arquivos vao para o jogo de cada um.
# preserve = so cria se nao existir: quem recalibrar um perfil nao perde o ajuste na proxima abertura.
$soltos = Join-Path $root 'modpack/arquivos'
if (Test-Path $soltos) {
    # Ordem ordinal: no Linux (CI) o Get-ChildItem lista em outra ordem e o hash do index mudaria.
    $origem = @{}
    Get-ChildItem $soltos -Recurse -File | ForEach-Object { $origem[$_.FullName.Substring($soltos.Length + 1).Replace('\', '/')] = $_.FullName }
    # Arquivo ignorado no .gitignore nao vai: o CI nao tem ele e o packwiz falharia ao baixar.
    # Caminhos como argumento: pelo pipe o PS 5.1 poe BOM e o git nao reconhece nada.
    @(git -C $root check-ignore -- @($origem.Keys | ForEach-Object { "modpack/arquivos/$_" })) | ForEach-Object { $origem.Remove($_.Substring(17)) }
    # Ajuste de shader: o Iris procura <nome do zip>.txt e o nome muda a cada versao. Em arquivos/ ele fica sem a versao.
    foreach ($rel in @($origem.Keys | Where-Object { $_ -like 'shaderpacks/*.zip.txt' })) {
        $base = $rel.Substring(12) -replace '\.zip\.txt$', ''
        $zip = @($pwMods | Where-Object { $_.pasta -eq 'shaderpacks' -and $_.arquivo -like "$base`_*.zip" })
        if ($zip.Count -ne 1) { throw "$rel`: esperava 1 shader com esse nome no pack, achei $($zip.Count)." }
        $origem["shaderpacks/$($zip[0].arquivo).txt"] = $origem[$rel]
        $origem.Remove($rel)
    }
    # Livro de missoes tambem no jogo: no mundo sozinho o servidor integrado le config/ftbquests/quests da instancia.
    $livro = Join-Path $root 'server-config/config/ftbquests/quests'
    Get-ChildItem $livro -Recurse -File | ForEach-Object { $origem['config/ftbquests/quests/' + $_.FullName.Substring($livro.Length + 1).Replace('\', '/')] = $_.FullName }
    $rels = [string[]]@($origem.Keys)
    [Array]::Sort($rels, [StringComparer]::Ordinal)
    foreach ($rel in $rels) {
        $a = Get-Item -LiteralPath $origem[$rel]
        $dest = Join-Path $pw $rel
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        Copy-Item $a.FullName $dest
        # server-config sai com CRLF no Windows e LF no Linux; o pack guarda os bytes: livro sempre em LF.
        if ($rel -like 'config/ftbquests/*') { [IO.File]::WriteAllText($dest, [IO.File]::ReadAllText($dest).Replace("`r`n", "`n"), (New-Object Text.UTF8Encoding $false)) }
        # minezada.ps1/.sh (rodam antes de abrir), o texto do Ultimine (fora de baixo do minimapa), o Crash Assistant (pt-BR, sem dados para terceiros), o Every Compat (abas), o Better Stats (JEI completo ao entrar) e os pacotes de
        # recursos proprios (resourcepacks/) sempre atualizam: sem preserve.
        $pres = if ($rel -like 'minezada.*' -or $rel -like 'moonlight-global-datapacks/minezada-*' -or $rel -eq 'config/ftbultimine-client.snbt' -or $rel -eq 'config/crash_assistant/config.toml' -or $rel -eq 'config/everycomp-common.toml' -or $rel -eq 'config/betterstats.json' -or $rel -eq 'config/buildprint/config.pack.json' -or $rel -like 'resourcepacks/*' -or $rel -like 'mods/*' -or $rel -like 'config/ftbquests/*' -or $rel -eq 'mundo-id.txt') { '' } else { "preserve = true`n" }
        $idx += "`n[[files]]`nfile = $(Toml $rel)`nhash = `"$(Sha256 $dest)`"`n$pres"
    }
}
# Better Compatibility Checker: jogo e servidor recebem a versao deste pack; versao diferente avisa ao entrar.
Escrever (Join-Path $pw 'config/bcc-common.toml') "[general]`nmodpackProjectID = 0`nmodpackName = `"Minezada`"`nmodpackVersion = `"$Versao`"`nuseMetadata = false`n"
$idx += "`n[[files]]`nfile = `"config/bcc-common.toml`"`nhash = `"$(Sha256 (Join-Path $pw 'config/bcc-common.toml'))`"`n"
# servers.dat (NBT sem compressao): os enderecos do servidor ja na lista do Multiplayer. Vai pelo packwiz
# sem preserve, entao todo mundo recebe a lista nova a cada abertura (servidor adicionado a mao some).
# Principal: Cloudflare (HTTPS na 443, passa em rede de faculdade). Reserva: playit (segredos/playit-endereco.txt no Drive).
function NbtStr($ms, $s) { $b = [Text.Encoding]::UTF8.GetBytes($s); $ms.WriteByte($b.Length -shr 8); $ms.WriteByte($b.Length -band 255); $ms.Write($b, 0, $b.Length) }
$entradas = @(@('Minezada - principal (passa em rede bloqueada)', $servidor), @('Minezada - reserva (so se a principal falhar)', $tunel), @('Minezada - so quem hospeda', '127.0.0.1'))
$ms = New-Object IO.MemoryStream
$ms.WriteByte(10); NbtStr $ms ''                                                                 # compound raiz
$ms.WriteByte(9); NbtStr $ms 'servers'; $ms.WriteByte(10); $ms.Write([byte[]](0, 0, 0, $entradas.Count), 0, 4)  # lista de compounds
foreach ($e in $entradas) {
    $ms.WriteByte(8); NbtStr $ms 'name'; NbtStr $ms $e[0]
    $ms.WriteByte(8); NbtStr $ms 'ip'; NbtStr $ms $e[1]
    $ms.WriteByte(0)                                                                             # fim do servidor
}
$ms.WriteByte(0)                                                                                 # fim da raiz
$serversDat = $ms.ToArray()
[IO.File]::WriteAllBytes((Join-Path $pw 'servers.dat'), $serversDat)
$idx += "`n[[files]]`nfile = `"servers.dat`"`nhash = `"$(Sha256 (Join-Path $pw 'servers.dat'))`"`n"
Escrever (Join-Path $pw 'index.toml') $idx
Escrever (Join-Path $pw 'pack.toml') "name = `"Minezada`"`nversion = `"$Versao`"`npack-format = `"packwiz:1.1.0`"`n`n[index]`nfile = `"index.toml`"`nhash-format = `"sha256`"`nhash = `"$(Sha256 (Join-Path $pw 'index.toml'))`"`n`n[versions]`nminecraft = `"$mc`"`nneoforge = `"$neo`"`n"

# Instancia do Prism: arrastar o zip no Prism e jogar. O pre-launch roda o packwiz, que baixa/atualiza os mods.
# shortcut: a versao do NeoForge fica fixa na instancia; se o pack trocar de NeoForge, os jogadores reimportam o zip.
# packwiz-installer com versao fixa e SHA-256 no zip, sem se atualizar sozinho a cada abertura: um release
# adulterado no GitHub do packwiz nao chega nos jogadores. Atualizar: trocar url e hash.
$jars = @(@('packwiz-installer-bootstrap.jar', 'https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/packwiz-installer-bootstrap.jar', 'a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c'),
    @('packwiz-installer.jar', 'https://github.com/packwiz/packwiz-installer/releases/download/v0.5.14/packwiz-installer.jar', 'c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598'))
$inst = Join-Path $tmp 'prism'
New-Item -ItemType Directory -Force (Join-Path $inst '.minecraft') | Out-Null
foreach ($j in $jars) {
    $arq = Join-Path $root "tools/$($j[0])"
    if (-not (Test-Path $arq)) { New-Item -ItemType Directory -Force (Split-Path $arq) | Out-Null; Tentar { Invoke-WebRequest $j[1] -OutFile $arq } }
    if ((Sha256 $arq) -ne $j[2]) { Remove-Item $arq; throw "$($j[0]): checksum nao confere (download corrompido ou adulterado)." }
    Copy-Item $arq (Join-Path $inst '.minecraft')
}
# Scripts de antes de abrir: o jogar troca o PreLaunchCommand por eles (minezada.ps1 no Windows, .sh no Mac).
Copy-Item (Join-Path $soltos 'minezada.ps1'), (Join-Path $soltos 'minezada.sh') (Join-Path $inst '.minecraft')
# LowMemWarning=false: o aviso de pouca RAM livre do Prism cancela o jogo se a pessoa aperta Esc ou Nao.
# Sem JoinServerOnLaunch: o jogo abre no menu e a lista de servidores mostra quais estao no ar.
# PreLaunchCommand do zip serve para quem importa o zip no Prism a mao; o jogar troca pelo minezada.ps1/.sh.
Escrever (Join-Path $inst 'instance.cfg') "[General]`nInstanceType=OneSix`nname=Minezada`nOverrideCommands=true`nPreLaunchCommand=`"`$INST_JAVA`" -jar packwiz-installer-bootstrap.jar --bootstrap-no-update --bootstrap-main-jar packwiz-installer.jar -t 0 $packUrl`nOverrideMemory=true`nMinMemAlloc=1024`nMaxMemAlloc=4096`nLowMemWarning=false`n"
[IO.File]::WriteAllBytes((Join-Path $inst '.minecraft/servers.dat'), $serversDat)
# Opcoes iniciais (o jogo completa o resto); o jogar so copia se o jogador ainda nao tiver.
# Pacotes de $rpLigados ja vem ligados. As quatro ultimas opcoes pulam as telas de primeira abertura:
# acessibilidade, tutorial de movimento e avisos de multiplayer.
# Pacotes embutidos em mods (ids do jogo, conferidos no log do cliente): ficam por cima dos de arquivo. Id desconhecido o
# jogo tira da lista sem erro. Emissivity do Deep Aether so existe com o mod aether_emissivity, que o pack nao tem.
$rpMods = @('naturalist:custom_spawn_eggs', 'supplementaries:darker_ropes', 'builtin/overrides/deep_aether_additional_assets', 'builtin/client/deep_aether_tooltips')
# Feitos para um Minecraft mais novo: o jogo so os mantem se constarem em incompatibleResourcePacks.
$rpIncompativeis = @('3d-crops')
$rp = ($rpLigados | ForEach-Object { $s = $_; $m = $pwMods | Where-Object slug -eq $s; if (-not $m) { throw "Pacote ligado $s nao esta no pack" }; ",`"file/$($m.arquivo)`"" }) -join ''
$rp += ($rpMods | ForEach-Object { ",`"$_`"" }) -join ''
$rpInc = (@($rpIncompativeis | ForEach-Object { $s = $_; $m = $pwMods | Where-Object slug -eq $s; "`"file/$($m.arquivo)`"" }) + '"builtin/client/deep_aether_tooltips"') -join ','
Escrever (Join-Path $inst '.minecraft/options.txt') "version:3955`nlang:pt_br`nrenderDistance:10`nsimulationDistance:8`ngamma:1.0`nautoJump:false`nadvancedItemTooltips:true`nresourcePacks:[`"vanilla`"$rp]`nincompatibleResourcePacks:[$rpInc]`nonboardAccessibility:false`ntutorialStep:none`njoinedFirstServer:true`nskipMultiplayerWarning:true`n"
Escrever (Join-Path $inst 'mmc-pack.json') "{`"formatVersion`":1,`"components`":[{`"uid`":`"net.minecraft`",`"version`":`"$mc`",`"important`":true},{`"uid`":`"net.neoforged`",`"version`":`"$neo`"}]}`n"
$zipPrism = Join-Path $root 'modpack/minezada-prism.zip'
if (Test-Path $zipPrism) { Remove-Item $zipPrism }
# Zip montado a mao: no PS 5.1 tanto Compress-Archive quanto ZipFile gravam "\" e o Prism no Mac nao entende.
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$za = [IO.Compression.ZipFile]::Open($zipPrism, 'Create')
foreach ($arq in Get-ChildItem $inst -Recurse -File -Force) {
    [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($za, $arq.FullName, $arq.FullName.Substring($inst.Length + 1).Replace('\', '/'))
}
$za.Dispose()
Remove-Item -Recurse -Force $tmp

# Vitrine de mods em docs/mods.md, entre os marcadores: indice das categorias e cada mod recolhido (icone,
# nome e a primeira frase da descricao do mods.txt; ao clicar, o resto, a imagem, o link e a versao).
$ancora = { param($t) ($t.ToLower() -replace '[^\p{L}\p{Nd} -]', '') -replace ' ', '-' }  # mesmo id que o GitHub da ao titulo
# Categorias e mods em ordem alfabetica (sem acento, sem diferenca de maiuscula; ordinal para dar igual no PS 5.1 e 7).
$chave = { param($s) (($s.Normalize([Text.NormalizationForm]::FormD) -replace '\p{Mn}', '').ToLowerInvariant()) }
$grupos = [ordered]@{}; $g = $null
foreach ($l in $linhas) {
    if ($l -match '^## (.+)') { $g = $matches[1].Trim(); $grupos[$g] = @() }
    elseif ($g -and $l -match '^\s*((?:cf:)?[a-z0-9_-]+)\s*\|') { $grupos[$g] += $l }
}
$ordenar = { param($itens, $f) $d = New-Object 'Collections.Generic.SortedDictionary[string,string]' ([StringComparer]::Ordinal); foreach ($x in $itens) { $d["$(& $f $x)`0$x"] = $x }; @($d.Values) }
$ordCats = & $ordenar @($grupos.Keys) { param($c) & $chave $c }
$linhasOrd = foreach ($c in $ordCats) {
    "## $c"
    & $ordenar $grupos[$c] { param($l) $s = ($l -split '\|')[0].Trim(); & $chave "$($info[$s].titulo) $s" }
}
$cats = @($ordCats)
$md = @("<sub>Minecraft $mc · NeoForge $neo · pack ``$Versao`` · $($info.Count) mods. Gerado por ``scripts/montar-pack.ps1``.</sub>",
    '', (($cats | ForEach-Object { $nome = ($_ -split ' [(]')[0]; $id = & $ancora $_; "[$nome](#$id)" }) -join ' · '))
# Fotos escolhidas por scripts/fotos.ps1 (modpack/fotos.txt; vazio = so o icone).
$fotos = @{}
$arqFotos = Join-Path $root 'modpack/fotos.txt'
if (Test-Path $arqFotos) { foreach ($l in Get-Content $arqFotos -Encoding UTF8) { if ($l -match '^\s*([a-z0-9_-]+)\s*\|\s*(.*?)\s*$') { $fotos[$matches[1]] = $matches[2] } } }
# Cada categoria e uma grade de cartoes (3 por linha): foto, icone com nome (link) e a primeira frase.
$cartoes = @(); $site = @(); $catAtual = ''
$fechar = { if ($cartoes) { $script:md += '<table>'; for ($k = 0; $k -lt $cartoes.Count; $k += 3) { $script:md += '<tr>' + (($cartoes[$k..([Math]::Min($k + 2, $cartoes.Count - 1))]) -join '') + '</tr>' }; $script:md += '</table>' }; $script:cartoes = @() }
foreach ($l in $linhasOrd) {
    if ($l -match '^## (.+)') { & $fechar; $md += '', "## $($matches[1])", '' }
    elseif ($l -match '^\s*((?:cf:)?[a-z0-9_-]+)\s*\|\s*(.+)$') {
        $slug = $matches[1]; $desc = $matches[2].Trim(); $i = $info[$slug]
        $p = $desc.IndexOf('. ')
        $resumo = if ($p -gt 0) { $desc.Substring(0, $p) } else { $desc.TrimEnd('.') }
        $link = $i.link
        $topo = if ($fotos[$slug]) { "<a href=`"$link`"><img src=`"$($fotos[$slug])`" width=`"100%`"></a>" } elseif ($i.icone) { "<a href=`"$link`"><img src=`"$($i.icone)`" width=`"64`"></a>" } else { '' }
        $ico = if ($i.icone) { "<img src=`"$($i.icone)`" width=`"16`"> " } else { '' }
        $cartoes += "<td width=`"33%`" valign=`"top`">$topo<br>$ico<a href=`"$link`"><b>$($i.titulo)</b></a><br><sub>$resumo</sub></td>"
        $site += [ordered]@{ cat = $catAtual; nome = $i.titulo; desc = $desc; link = $link; icone = "$($i.icone)"; foto = "$($fotos[$slug])" }
    }
    if ($l -match '^## (.+)') { $catAtual = $matches[1] }
}
& $fechar
# Mesma lista para a aba Mods do site (site/index.html), um mod por linha.
$json = "{`"versao`":`"$Versao`",`"mc`":`"$mc`",`"neoforge`":`"$neo`",`"total`":$($info.Count),`"mods`":[`n" + (($site | ForEach-Object { ConvertTo-Json $_ -Compress }) -join ",`n") + "`n]}`n"
[IO.File]::WriteAllText((Join-Path $root 'site/mods.json'), $json, (New-Object Text.UTF8Encoding $false))
$extras = $info.Keys | Where-Object { $_ -notin $pedidos -and $_ -notin $cfPedidos } | Sort-Object
if ($extras) { $md += '', '## Dependências (entram sozinhas)', '', (($extras | ForEach-Object { "[$($info[$_].titulo)]($($info[$_].link))" }) -join ' · ') }
$doc = Join-Path $root 'docs/mods.md'
$txt = [IO.File]::ReadAllText($doc)
if ($txt -notmatch '<!-- mods:inicio -->') { throw 'docs/mods.md sem os marcadores <!-- mods:inicio --> / <!-- mods:fim -->' }
$novo = [regex]::Replace($txt, '(?s)(<!-- mods:inicio -->).*?(<!-- mods:fim -->)', { param($m) "$($m.Groups[1].Value)`n$($md -join "`n")`n$($m.Groups[2].Value)" })
[IO.File]::WriteAllText($doc, $novo, (New-Object Text.UTF8Encoding $false))

Write-Host "`n$($pwMods.Count) arquivos, NeoForge $neo -> modpack/pack"

# Requisitos em docs/ajuda.md, entre os marcadores: download de quem joga e de quem hospeda, recalculado a cada versao.
$cli = ($pwMods | Where-Object lado -ne 'server' | Measure-Object tamanho -Sum).Sum + (Get-ChildItem $pw -Recurse -File -Exclude *.toml | Measure-Object Length -Sum).Sum
$srv = ($pwMods | Where-Object { $_.lado -ne 'client' -and $_.pasta -eq 'mods' } | Measure-Object tamanho -Sum).Sum
$req = @(
    '| | Quanto |', '|---|---|'
    "| Download dos mods, pacotes de recursos e shaders | $([math]::Round($cli / 1MB)) MB ($(@($pwMods | Where-Object lado -ne 'server').Count) arquivos) |"
    '| Espaço no disco depois de instalado | cerca de 3 GB (com Minecraft, Java e o Prism; medido em 28/11/2026) |'
    '| RAM do computador | 8 GB no mínimo (apertado), 16 GB recomendado. Detalhes e testes em [requisitos.md](requisitos.md) |'
    '| RAM que o jogo usa | 3 GB em computador com menos de 12 GB, 4 GB de 12 a 15 GB, 6 GB com 16 GB ou mais |'
    "| Download do servidor (para quem hospeda) | $([math]::Round($srv / 1MB)) MB de mods |"
)
$doc = Join-Path $root 'docs/ajuda.md'
$txt = [IO.File]::ReadAllText($doc)
if ($txt -notmatch '<!-- requisitos:inicio -->') { throw 'docs/ajuda.md sem os marcadores <!-- requisitos:inicio --> / <!-- requisitos:fim -->' }
$novo = [regex]::Replace($txt, '(?s)(<!-- requisitos:inicio -->).*?(<!-- requisitos:fim -->)', { param($m) "$($m.Groups[1].Value)`n$($req -join "`n")`n$($m.Groups[2].Value)" })
[IO.File]::WriteAllText($doc, $novo, (New-Object Text.UTF8Encoding $false))

# Confere as dependencias que cada jar declara (META-INF/neoforge.mods.toml, inclusive os jars embutidos em
# META-INF/jarjar), no jogo e no servidor: o Modrinth nem sempre lista o que o jar exige. Jars em tools/jars.
$cache = Join-Path $root 'tools/jars'
New-Item -ItemType Directory -Force $cache | Out-Null
function Ler-Toml($texto, $jarVer) {
    $mods = @(); $deps = @(); $atual = $null; $multi = $false
    foreach ($l in $texto -split "`r?`n") {
        # Pula strings de varias linhas (descricoes).
        if (([regex]::Matches($l, "'''|`"`"`"")).Count % 2) { $multi = -not $multi; continue }
        if ($multi) { continue }
        if ($l -match '^\s*\[\[mods\]\]') { $atual = @{}; $mods += $atual }
        elseif ($l -match '^\s*\[\[dependencies\.([^\]]+)\]\]') { $atual = @{ dono = $matches[1].Trim('"') }; $deps += $atual }
        elseif ($l -match '^\s*\[') { $atual = $null }
        elseif ($atual -and $l -match '^\s*([A-Za-z]+)\s*=\s*(?:"([^"]*)"|''([^'']*)''|([^\s#]+))') {
            $atual[$matches[1]] = "$($matches[2])$($matches[3])$($matches[4])"
        }
    }
    foreach ($m in $mods) { if ($m.version -eq '${file.jarVersion}' -or -not $m.version) { $m.version = $jarVer } }
    , @($mods, $deps)
}
function Ler-Jar($zip, $saida, $embutido) {
    $man = $zip.GetEntry('META-INF/MANIFEST.MF'); $jarVer = '0'
    if ($man) { $r = New-Object IO.StreamReader($man.Open()); if ($r.ReadToEnd() -match 'Implementation-Version:\s*(\S+)') { $jarVer = $matches[1] }; $r.Dispose() }
    $e = $zip.GetEntry('META-INF/neoforge.mods.toml')
    if ($e) { $r = New-Object IO.StreamReader($e.Open()); $t = Ler-Toml $r.ReadToEnd() $jarVer; [void]$saida.Add(@($t[0], $t[1], $embutido)); $r.Dispose() }
    foreach ($j in @($zip.Entries | Where-Object { $_.FullName -like 'META-INF/jarjar/*.jar' })) {
        $ms = New-Object IO.MemoryStream; $s = $j.Open(); $s.CopyTo($ms); $s.Dispose()
        $z2 = New-Object IO.Compression.ZipArchive($ms); Ler-Jar $z2 $saida $true; $z2.Dispose()
    }
}
# Compara versoes como o Maven (o NeoForge usa as mesmas regras): numeros por valor, alpha < beta < rc < final.
# O que vem depois de "+" (ex: 1.0.82+mc1.21.1) e so informacao e nao conta.
function Comparar-Versao($a, $b) {
    # Como no Maven, o que vem antes do primeiro "-" decide primeiro: 1.21.1-3.8.5 > 1.21-2.29.17.
    $pa = (("$a" -split '\+')[0] -split '-', 2)[0]; $pb = (("$b" -split '\+')[0] -split '-', 2)[0]
    if ($pa -ne $pb -and $pa -match '^\d+(\.\d+)*$' -and $pb -match '^\d+(\.\d+)*$' -and ("$a$b" -match '-')) {
        $c = Comparar-Versao $pa $pb; if ($c) { return $c }
    }
    $ta = @([regex]::Matches(("$a" -split '\+')[0].ToLower(), '\d+|[a-z]+') | ForEach-Object Value)
    $tb = @([regex]::Matches(("$b" -split '\+')[0].ToLower(), '\d+|[a-z]+') | ForEach-Object Value)
    $ordem = @{ alpha = 1; a = 1; beta = 2; b = 2; milestone = 3; m = 3; rc = 4; cr = 4; pre = 4; snapshot = 5; final = 6; ga = 6; release = 6 }
    for ($i = 0; $i -lt [Math]::Max($ta.Count, $tb.Count); $i++) {
        $x = if ($i -lt $ta.Count) { $ta[$i] } else { '0' }
        $y = if ($i -lt $tb.Count) { $tb[$i] } else { '0' }
        $nx = $x -match '^\d+$'; $ny = $y -match '^\d+$'
        # Versao que acaba antes de um qualificador (1.0 contra 1.0-beta) e maior.
        if ($i -ge $ta.Count -and -not $ny) { return 1 }
        if ($i -ge $tb.Count -and -not $nx) { return -1 }
        if ($nx -and $ny) { $c = ([decimal]$x).CompareTo([decimal]$y) }
        elseif ($nx) { $c = 1 } elseif ($ny) { $c = -1 }
        else { $c = ([int]$ordem[$x]).CompareTo([int]$ordem[$y]); if (-not $c -and -not $ordem[$x]) { $c = [string]::CompareOrdinal($x, $y) } }
        if ($c) { return [Math]::Sign($c) }
    }
    0
}
# Faixa do Maven: "[1.0,2.0)", "[1.0,)", "[1.0]", varias separadas por virgula; vazia, "*" ou versao solta aceitam tudo.
function Na-Faixa($v, $faixa) {
    if (-not $faixa -or $faixa -eq '*' -or $faixa -notmatch '[\[\(]') { return $true }
    foreach ($f in [regex]::Matches($faixa, '([\[\(])([^,\]\)]*)(?:(,)([^\]\)]*))?([\]\)])')) {
        $ini = $f.Groups[2].Value.Trim(); $fim = if ($f.Groups[3].Success) { $f.Groups[4].Value.Trim() } else { $ini }
        $ok = $true
        if ($ini) { $c = Comparar-Versao $v $ini; if ($c -lt 0 -or ($c -eq 0 -and $f.Groups[1].Value -eq '(')) { $ok = $false } }
        if ($fim) { $c = Comparar-Versao $v $fim; if ($c -gt 0 -or ($c -eq 0 -and $f.Groups[5].Value -eq ')')) { $ok = $false } }
        if ($ok) { return $true }
    }
    $false
}
Write-Host "`nConferindo as dependencias dentro dos jars..."
$porJar = @{}
foreach ($m in $pwMods | Where-Object pasta -eq 'mods') {
    $arq = Join-Path $cache "$($m.sha1).jar"
    if (-not (Test-Path $arq)) {
        Tentar { Invoke-WebRequest $m.url -OutFile "$arq.tmp" -Headers $h -UseBasicParsing }
        if ((Get-FileHash "$arq.tmp" -Algorithm SHA1).Hash -ne $m.sha1) { Remove-Item "$arq.tmp"; throw "$($m.arquivo): checksum nao confere" }
        Move-Item "$arq.tmp" $arq
    }
    $lista = New-Object Collections.ArrayList
    $z = [IO.Compression.ZipFile]::OpenRead($arq); Ler-Jar $z $lista $false; $z.Dispose()
    $porJar[$m.arquivo] = @{ lado = $m.lado; tomls = $lista }
}
$problemas = 0
foreach ($lado in 'client', 'server') {
    $nome = @{ client = 'jogo'; server = 'servidor' }[$lado]
    # Mod avulso tem prioridade sobre o embutido; entre embutidos fica a versao mais nova (como o NeoForge faz).
    $tem = @{ minecraft = @{ version = $mc; arq = 'Minecraft' }; neoforge = @{ version = $neo; arq = 'NeoForge' } }
    $deps = @{}
    foreach ($embutido in $false, $true) {
        foreach ($k in $porJar.Keys) {
            $j = $porJar[$k]
            if ($j.lado -ne 'both' -and $j.lado -ne $lado) { continue }
            foreach ($t in @($j.tomls | Where-Object { $_[2] -eq $embutido })) {
                foreach ($mod in $t[0]) {
                    $id = $mod.modId; if (-not $id) { continue }
                    $antigo = $tem[$id]
                    if (-not $antigo -or ($embutido -and $antigo.embutido -and (Comparar-Versao $mod.version $antigo.version) -gt 0)) {
                        $tem[$id] = @{ version = $mod.version; arq = $k; embutido = $embutido }
                        $deps[$id] = @($t[1] | Where-Object { $_.dono -eq $id })
                    }
                }
            }
        }
    }
    foreach ($id in $deps.Keys) {
        foreach ($d in $deps[$id]) {
            if ($d.side -and $d.side -ne 'BOTH' -and $d.side.ToLower() -ne $lado) { continue }
            # Faixa do Minecraft fica de fora: o Modrinth ja filtra pela 1.21.1, e varios mods declaram [1.21,1.21.1) e rodam.
            if ($d.modId -eq 'minecraft') { continue }
            $tipo = if ($d.type) { $d.type.ToLower() } elseif ($d.mandatory -eq 'false') { 'optional' } else { 'required' }
            $alvo = $tem[$d.modId]; $faixa = $d.versionRange
            $msg = $null
            if ($tipo -eq 'required' -and -not $alvo) { $msg = "falta $($d.modId) $faixa" }
            elseif ($tipo -in 'required', 'optional' -and $alvo -and -not (Na-Faixa $alvo.version $faixa)) { $msg = "pede $($d.modId) $faixa, tem $($alvo.version) ($($alvo.arq))" }
            elseif ($tipo -in 'incompatible', 'discouraged' -and $alvo -and (Na-Faixa $alvo.version $faixa)) { $msg = "$tipo com $($d.modId) $($alvo.version) ($($alvo.arq))" }
            if ($msg) { Write-Host "  [$nome] $id ($($tem[$id].arq)): $msg" -ForegroundColor Red; $problemas++ }
        }
    }
}
if ($problemas) { Write-Host "$problemas problema(s) de dependencia: corrija antes do push." -ForegroundColor Red; exit 1 }
Write-Host 'Dependencias dos jars: ok'

# Modo patinho: tem gente com fobia de agua-viva. Todo desenho de agua-viva dos mods precisa estar coberto pelo pacote.
# Coberto = mesmo caminho em modo-patinho, ou na lista abaixo (textura que ninguem mais usa ou que nao parece agua-viva).
$patinho = Join-Path $root 'modpack/arquivos/resourcepacks/modo-patinho'
$aguaVivaOk = @(
    'assets/amcdelight/models/item/rainbow_jelly_parfait.json'     # tigela colorida, sem desenho de agua-viva
    'assets/amcdelight/textures/item/rainbow_jelly_parfait.png'
    'assets/aquamirae/textures/item/jellyfish_jelly.png'          # modelo do item trocado
    'assets/aquamirae/textures/item/jellyfish_jelly.png.mcmeta'
    'assets/naturalist/models/item/jellyfish_spawn_egg.json'      # ovo gerador comum
    'assets/naturalist/textures/item/bucket_blue_jellyfish.png'   # modelos dos baldes trocados
    'assets/naturalist/textures/item/bucket_green_jellyfish.png'
    'assets/naturalist/textures/item/bucket_orange_jellyfish.png'
    'assets/naturalist/textures/item/bucket_pink_jellyfish.png'
    'assets/naturalist/textures/item/bucket_white_jellyfish.png'
    'assets/aquaculture/textures/item/jellyfish.png'              # modelo do item trocado
    'assets/aquaculture/textures/item/bucket_content/jellyfish.png'
    'assets/displaydelight/blockstates/acd_jellyfish_jelly.json'  # bloco de geleia, sem desenho de agua-viva
    'assets/displaydelight/models/block/acd_jellyfish_jelly.json'
    'assets/displaydelight/models/item/acd_jellyfish_jelly.json'
    'assets/displaydelight/textures/block/acd_jellyfish_jelly.png'
    'assets/alexsmobs/models/item/rainbow_jelly.json'             # geleia, sem desenho de agua-viva
    'assets/alexsmobs/models/item/spawn_egg_comb_jelly.json'
    'assets/alexsmobs/textures/item/rainbow_jelly.png'
    'assets/alexsmobs/textures/item/rainbow_jelly.png.mcmeta'
    'assets/alexsmobs/textures/item/bucket_content/comb_jelly.png'
    'assets/ftblibrary/textures/faces/aquaculture/jellyfish.json' # rosto do mob no FTB, recorta a textura do mob (ja trocada)
)
$aguaViva = foreach ($m in $pwMods | Where-Object { $_.pasta -eq 'mods' -and $_.lado -ne 'server' }) {
    $z = [IO.Compression.ZipFile]::OpenRead((Join-Path $cache "$($m.sha1).jar"))
    foreach ($e in $z.Entries) {
        $c = $e.FullName
        if ($c -notmatch '^assets/[^/]+/(textures|models|emf|geo|animations|blockstates)/.*(jellyfish|comb_jelly|rainbow_jelly|medusa)' -or $c.EndsWith('/')) { continue }
        if ($c -in $aguaVivaOk -or (Test-Path (Join-Path $patinho $c))) { continue }
        "  $($m.arquivo): $c"
    }
    $z.Dispose()
}
if ($aguaViva) { $aguaViva | Write-Host -ForegroundColor Red; Write-Host 'Agua-viva sem cobertura no modo-patinho: troque no pacote ou ponha em $aguaVivaOk.' -ForegroundColor Red; exit 1 }
Write-Host 'Modo patinho: ok'

# Livro de missoes e cobertura por mod (docs/missoes.md): mod novo aparece como "falta".
& (Join-Path $PSScriptRoot 'missoes.ps1')

# O pack copiou o livro la em cima, antes de o missoes.ps1 gerar o novo: se mudou, o jogo sozinho ficaria com o antigo.
$velhos = @(Get-ChildItem $livro -Recurse -File | Where-Object {
        $d = Join-Path $pw ('config/ftbquests/quests/' + $_.FullName.Substring($livro.Length + 1))
        -not (Test-Path $d) -or [IO.File]::ReadAllText($d) -cne [IO.File]::ReadAllText($_.FullName).Replace("`r`n", "`n") })
$sobra = @(Get-ChildItem (Join-Path $pw 'config/ftbquests/quests') -Recurse -File).Count -ne @(Get-ChildItem $livro -Recurse -File).Count  # capitulo que saiu
if ($velhos -or $sobra) { Write-Host "O livro mudou nesta montagem ($($velhos.Count) arquivos): rode o montar-pack de novo." -ForegroundColor Red; exit 1 }
