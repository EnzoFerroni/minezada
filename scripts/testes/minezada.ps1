# Testa o minezada.ps1 (roda antes de abrir o jogo) em uma pasta .minecraft falsa, sem rede nem packwiz:
# perfis antigos apagados, tabela de configs, shader que saiu do pack e pacotes de recursos forcados.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/testes/minezada.ps1
$ErrorActionPreference = 'Stop'
$script = (Resolve-Path (Join-Path $PSScriptRoot '..\..\modpack\arquivos\minezada.ps1')).Path
$d = Join-Path ([IO.Path]::GetTempPath()) "minezada-teste-$PID"
New-Item -ItemType Directory -Force "$d\config\xaero\minimap\profiles\entity_radar_categories", "$d\shaderpacks", "$d\options-profiles\Mac 5 - Shader Bonito", "$d\options-profiles\6 - Shader" | Out-Null
$utf8 = New-Object Text.UTF8Encoding $false
function Gravar($rel, $txt) { [IO.File]::WriteAllText((Join-Path $d $rel), $txt, $utf8) }
Gravar 'options.txt' "key_key.pingwheel.ping_location:key.mouse.5`nresourcePacks:[`"vanilla`",`"file/minezada-pt-br`",`"file/x.zip`"]`nincompatibleResourcePacks:[`"file/minezada-pt-br`"]`n"
Gravar 'config\amc.json' "{`n    `"giveBookOnStartup`": true,`n    `"outra`": 1`n}`n"
Gravar 'config\aether-common.toml' "[gui]`n`t`"Show Patreon message`" = true`n"
Gravar 'config\xaero\minimap\client.cfg' "update_notifications = true`n"
Gravar 'shaderpacks\ComplementaryReimagined_r5.10.zip' ''
Gravar 'config\iris.properties' "enableShaders=true`nshaderPack=ComplementaryUnbound_r5.9.3.zip`n"
Gravar 'options-profiles\6 - Shader\iris.properties' "shaderPack=ComplementaryReimagined_r5.10.zip`n"
New-Item -ItemType Directory -Force "$d\xaero\world-map\Multiplayer_minezada.dpdns.org", "$d\xaero\minimap\Multiplayer_minezada.dpdns.org", "$d\xaero\world-map\Novo mundo", "$d\Distant_Horizons_server_data\x" | Out-Null
Gravar 'mundo-id.txt' "mundo-1`n"
Gravar 'config\xaero\minimap\default_radar_categories_client.json' '{"name": "gui.xaero_entity_category_hostile", "displayed": false}'
Gravar 'config\xaero\minimap\profiles\entity_radar_categories\default.cfg.json' 'tudo'

$erros = 0
function Conferir($nome, $ok) { if (-not $ok) { Write-Host "FALHOU: $nome"; $script:erros++ } }
Push-Location $d
try {
    $env:MINEZADA_SEM_PACKWIZ = '1'
    & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
    Conferir 'termina sem erro' ($LASTEXITCODE -eq 0)
    Conferir 'perfil antigo apagado' (-not (Test-Path 'options-profiles\Mac 5 - Shader Bonito'))
    Conferir 'perfil novo mantido' (Test-Path 'options-profiles\6 - Shader')
    Conferir 'livro do Alex desligado' ((Get-Content config\amc.json -Raw) -match '"giveBookOnStartup": false,')
    Conferir 'resto do JSON intacto' ((Get-Content config\amc.json -Raw) -match '"outra": 1')
    Conferir 'opcao com espaco (Aether)' ((Get-Content config\aether-common.toml -Raw) -match '"Show Patreon message" = false')
    Conferir 'aviso do Xaero desligado' ((Get-Content config\xaero\minimap\client.cfg -Raw) -match 'update_notifications = false')
    Conferir 'shader removido vira o Reimagined' ((Get-Content config\iris.properties -Raw) -match 'shaderPack=ComplementaryReimagined_r5.10.zip')
    $o = Get-Content options.txt -Raw
    Conferir 'idioma pt_br por padrao' ($o -match '(?m)^lang:pt_br')
    Conferir 'tecla do Ping Wheel trocada' ($o -match 'key_key.pingwheel.ping_location:key.mouse.middle')
    Conferir 'Deep Aether Tooltips ligado' ($o -match 'resourcePacks:\[.*builtin/client/deep_aether_tooltips')
    Conferir 'Deep Aether Tooltips aceito como incompativel' ($o -match 'incompatibleResourcePacks:\[.*builtin/client/deep_aether_tooltips')
    Conferir 'pacotes embutidos ligados antes do pt-br' (($o -match '(?m)^resourcePacks:\[.*"vinery:bushy_leaves","betterbeds:fancyconnectedbeds".*"file/minezada-pt-br"\]') -and ($o -notmatch '(?m)^incompatibleResourcePacks:.*vinery') -and (Test-Path .minezada-pacotes-1))
    Conferir 'padroes: brilho maximo e sem pulo automatico' (($o -match '(?m)^gamma:1\.0') -and ($o -match '(?m)^autoJump:false') -and (Test-Path .minezada-padroes-1))
    Conferir 'pt-br so no fim de resourcePacks' (($o -match '(?m)^resourcePacks:\[.*file/x\.zip.*"file/minezada-pt-br"\]\s*$') -and ($o -notmatch '(?m)^incompatibleResourcePacks:.*minezada-pt-br'))
    Conferir 'primeira vez: mapas mantidos' (Test-Path 'xaero\world-map\Multiplayer_minezada.dpdns.org')
    Conferir 'primeira vez: id gravado' ((Get-Content .minezada-mundo-id -Raw).Trim() -eq 'mundo-1')
    Conferir 'radar do perfil vira o do pack, com monstros' ((Get-Content config\xaero\minimap\profiles\entity_radar_categories\default.cfg.json -Raw).Trim() -eq '{"name": "gui.xaero_entity_category_hostile", "displayed": true}')
    Gravar 'config\xaero\minimap\profiles\entity_radar_categories\default.cfg.json' 'meu'
    # Mundo novo (resetar troca o mundo-id.txt): mapas de servidor saem, mundo sozinho fica.
    Gravar 'mundo-id.txt' "mundo-2`n"
    & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
    Conferir 'mundo novo: mapas do servidor apagados' (-not (Test-Path 'xaero\world-map\Multiplayer_minezada.dpdns.org') -and -not (Test-Path 'xaero\minimap\Multiplayer_minezada.dpdns.org') -and -not (Test-Path 'Distant_Horizons_server_data'))
    Conferir 'mundo novo: mapa de mundo sozinho mantido' (Test-Path 'xaero\world-map\Novo mundo')
    Conferir 'mundo novo: id novo' ((Get-Content .minezada-mundo-id -Raw).Trim() -eq 'mundo-2')
    Conferir 'radar do jogador mantido na segunda vez' ((Get-Content config\xaero\minimap\profiles\entity_radar_categories\default.cfg.json -Raw).Trim() -eq 'meu')
    # Pacote em zip vira pasta ligada; pasta do jogador fica; pasta de zip que saiu do pack some.
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    New-Item -ItemType Directory -Force "$d\zipfonte", "$d\resourcepacks\meu", "$d\resourcepacks\velho" | Out-Null
    Gravar 'zipfonte\pack.mcmeta' '{}'
    [IO.Compression.ZipFile]::CreateFromDirectory("$d\zipfonte", "$d\resourcepacks\p.zip")
    Gravar 'resourcepacks\meu.zip' ''
    Gravar 'resourcepacks\velho\.minezada-zip' '1 1'
    $o = (Get-Content options.txt -Raw) -replace '(?m)^resourcePacks:\[', 'resourcePacks:["file/p.zip","file/p",' -replace '(?m)^incompatibleResourcePacks:\[', 'incompatibleResourcePacks:["file/p.zip",'
    Gravar 'options.txt' $o
    & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
    $o = Get-Content options.txt -Raw
    Conferir 'zip extraido em pasta' ((Test-Path 'resourcepacks\p\pack.mcmeta') -and (Test-Path 'resourcepacks\p\.minezada-zip'))
    Conferir 'opcoes apontam para a pasta, sem repetir' (($o -match '(?m)^resourcePacks:\["file/p",') -and ($o -notmatch 'file/p\.zip') -and ($o -match '(?m)^incompatibleResourcePacks:\["file/p",'))
    Conferir 'pasta do jogador mantida' ((Test-Path 'resourcepacks\meu') -and -not (Test-Path 'resourcepacks\meu\.minezada-zip'))
    Conferir 'pasta de zip que saiu apagada' (-not (Test-Path 'resourcepacks\velho'))
}
finally {
    Pop-Location
    Remove-Item Env:MINEZADA_SEM_PACKWIZ -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $d
}
if ($erros) { exit 1 }
Write-Host 'minezada.ps1: ok'
