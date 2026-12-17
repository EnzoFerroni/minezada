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
    # Perfil da primeira abertura: pela memoria e pela placa de video; quem ja abriu fica com o que escolheu.
    New-Item -ItemType Directory -Force "$d\options-profiles\1 - Minimo", "$d\options-profiles\2 - Leve" | Out-Null
    Gravar 'options-profiles\1 - Minimo\options.txt' "renderDistance:4`n"
    Gravar 'options-profiles\2 - Leve\options.txt' "renderDistance:6`n"
    Move-Item config\iris.properties iris.guardado; $opGuardado = [IO.File]::ReadAllText("$d\options.txt")
    foreach ($c in @(
            @(8192, 'NVIDIA GeForce GTX 1650', 4), @(12288, 'NVIDIA GeForce GTX 1650', 6), @(32768, 'NVIDIA GeForce RTX 3060', 10),
            @(16384, 'Intel(R) UHD Graphics 620', 6), @(16384, 'AMD Radeon(TM) Graphics', 6), @(16384, 'AMD Radeon(TM) Vega 8 Graphics', 6),
            @(16384, 'Intel(R) UHD Graphics + NVIDIA GeForce RTX 4050 Laptop GPU', 10), @(16384, 'AMD Radeon RX 6600', 10), @(16384, 'AMD Radeon R9 380 Series', 10), @(16384, 'Placa Nova', 10))) {
        Remove-Item .minezada-perfil-1 -ErrorAction SilentlyContinue
        Gravar 'options.txt' ("renderDistance:10`n" + ($opGuardado -replace '(?m)^renderDistance:.*\r?\n', ''))
        $env:MINEZADA_RAM_MB = $c[0]; $env:MINEZADA_VIDEO = $c[1]
        & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
        Conferir "primeiro perfil: $($c[0]) MB com $($c[1])" ((Get-Content options.txt -Raw) -match "(?m)^renderDistance:$($c[2])\s*$")
    }
    $env:MINEZADA_RAM_MB = '8192'; Gravar 'options.txt' ("renderDistance:10`n" + $opGuardado)
    & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
    Conferir 'segunda abertura nao troca o perfil' ((Get-Content options.txt -Raw) -match '(?m)^renderDistance:10\s*$')
    Remove-Item Env:MINEZADA_RAM_MB, Env:MINEZADA_VIDEO
    Remove-Item 'options-profiles\1 - Minimo', 'options-profiles\2 - Leve' -Recurse -Force
    Move-Item iris.guardado config\iris.properties -Force; Gravar 'options.txt' $opGuardado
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

    # Perfil pela memoria, so na primeira abertura.
    foreach ($c in @(8192, $false, 4), @(12288, $false, 6), @(16384, $false, 10), @(8192, $true, 10)) {
        $n = "$d\novo-$($c[0])-$($c[1])"
        New-Item -ItemType Directory -Force "$n\logs", "$n\config" | Out-Null
        Copy-Item (Join-Path (Split-Path $script) 'options-profiles') $n -Recurse
        [IO.File]::WriteAllText("$n\options.txt", "lang:pt_br`nrenderDistance:10`n", $utf8)
        if ($c[1]) { [IO.File]::WriteAllText("$n\logs\latest.log", '', $utf8) }
        $env:MINEZADA_RAM_MB = $c[0]
        Push-Location $n
        & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
        Conferir "perfil com $($c[0]) MB, ja jogou: $($c[1])" ((@(Get-Content options.txt) -like 'renderDistance:*') -join ' ' -eq "renderDistance:$($c[2])")
        Pop-Location
    }
    Remove-Item Env:MINEZADA_RAM_MB

    # BoccHUD: teclas de fabrica mudam uma vez; a que o jogador escolheu fica; sem config, nasce com as novas.
    $fab = '{ "Generic": { "mainRenderingToggle": { "enabled": false, "hotkey": { "keys": "H" } }, "openConfigGui": { "keys": "H,C" } } }'
    foreach ($c in @('fabrica', $fab, 'F6', 'F8'), @('escolhida', $fab.Replace('"H"', '"J"'), 'J', 'F8'), @('nova', '', 'F6', 'F8')) {
        $n = "$d\hud-$($c[0])"; New-Item -ItemType Directory -Force "$n\config" | Out-Null
        [IO.File]::WriteAllText("$n\options.txt", "lang:pt_br`n", $utf8)
        if ($c[1]) { [IO.File]::WriteAllText("$n\config\minihud.json", $c[1], $utf8) }
        Push-Location $n
        & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null
        $g = (Get-Content config/minihud.json -Raw | ConvertFrom-Json).Generic
        Conferir "teclas do BoccHUD: $($c[0])" ($g.mainRenderingToggle.hotkey.keys -eq $c[2] -and $g.openConfigGui.keys -eq $c[3] -and ($c[1] -or $g.hudAlignment -eq 'top_right'))
        Pop-Location
    }

    # Pecas do computador: envio em segundo plano para o worker.js de verdade, com o KV na memoria.
    $b = "$d\bot"
    New-Item -ItemType Directory $b | Out-Null
    $no = Start-Process node -ArgumentList "`"$PSScriptRoot\bot-pecas.mjs`" `"$b`"" -PassThru -WindowStyle Hidden
    function Espera([scriptblock]$ok) { foreach ($i in 1..150) { if (& $ok) { return $true }; Start-Sleep -Milliseconds 200 }; $false }
    function Tem($arquivo, $re) { (Test-Path $arquivo) -and (Get-Content $arquivo -Raw) -match $re }
    function Abre($url) { $env:MINEZADA_BOT = $url; & powershell -NoProfile -ExecutionPolicy Bypass -File $script | Out-Null; $LASTEXITCODE -eq 0 }
    Conferir 'bot falso abriu' (Espera { Tem "$b\porta" '\d' })
    $base = "http://127.0.0.1:$((Get-Content "$b\porta" -Raw).Trim())"
    Conferir 'sem MINEZADA_BOT o teste nao envia' (-not (Test-Path .minezada-id))
    Gravar 'sem-envio.txt' ''
    Abre "$base/computador" | Out-Null; Start-Sleep 4
    Conferir 'sem-envio.txt desliga' (-not (Test-Path "$b\pedidos") -and -not (Test-Path .minezada-id))
    Remove-Item sem-envio.txt
    Conferir 'internet desligada: abre igual' (Abre 'http://127.0.0.1:1/computador')
    Abre "$base/portal" | Out-Null
    Conferir 'portal recebeu o pedido' (Espera { Tem "$b\pedidos" 'portal' }); Start-Sleep 1
    Conferir 'resposta que nao e do bot nao conta como enviado' (-not (Test-Path .minezada-enviado))
    New-Item -ItemType Directory -Force logs, 'options-profiles\2 - Leve' | Out-Null
    Gravar 'options-profiles\2 - Leve\options.txt' "renderDistance:6`r`nao:true`r`n"
    Gravar 'options-profiles\2 - Leve\iris.properties' "enableShaders=false`nshaderPack=`n"
    Gravar 'config\iris.properties' "enableShaders=false`nshaderPack=ComplementaryReimagined_r5.10.zip`n"
    Gravar 'options.txt' ((Get-Content options.txt -Raw) + "renderDistance:6`nao:true`n")
    Gravar 'logs\latest.log' "Can't keep up! 1`nCan't keep up! 2`n"
    Gravar 'config\bcc-common.toml' "modpackVersion = `"2026.1.2.3`"`n"
    Abre "$base/computador" | Out-Null
    Conferir 'pecas aceitas pelo bot' (Espera { Tem .minezada-enviado 'atrasos' })
    Conferir 'perfil, pack, erro e atrasos' (Tem .minezada-enviado '"perfil":"2 - Leve","pack":"2026\.1\.2\.3","erro":true,"atrasos":2}')
    Conferir 'processador, nucleos e memoria lidos' (Tem .minezada-enviado '"processador":"[^"]+","nucleos":[1-9]\d*,"ram_mb":[1-9]')
    Conferir 'sem nome do usuario nem do computador' (-not (Tem .minezada-enviado "(?i)\b($([regex]::Escape($env:USERNAME))|$([regex]::Escape($env:COMPUTERNAME)))\b"))
    $antes = @(Select-String "$b\pedidos" -Pattern computador).Count
    Abre "$base/computador" | Out-Null; Start-Sleep 5
    Conferir 'igual nao envia de novo' (@(Select-String "$b\pedidos" -Pattern computador).Count -eq $antes)
    Gravar 'logs\latest.log' 'Stopping!'
    Abre "$base/computador" | Out-Null
    Conferir 'mudou: envia de novo' (Espera { Tem .minezada-enviado '"erro":false,"atrasos":0' })
    Conferir 'mesmo id' (@(Get-Content "$b\gravado" | ForEach-Object { $_.Split(' ')[0] } | Sort-Object -Unique).Count -eq 1)
    Get-Content .minezada-enviado
    $t0 = Get-Date
    Gravar 'logs\latest.log' "Can't keep up!"
    Abre "$base/preso" | Out-Null
    Conferir 'bot preso nao segura o jogo' (((Get-Date) - $t0).TotalSeconds -lt 8)
    # O envio preso desiste em 8 s; sem esperar, a pasta nao apaga.
    Start-Sleep 12
}
finally {
    Pop-Location
    if ($no) { Stop-Process -Id $no.Id -Force -ErrorAction SilentlyContinue }
    Remove-Item Env:MINEZADA_BOT -ErrorAction SilentlyContinue
    Remove-Item Env:MINEZADA_SEM_PACKWIZ -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $d
}
if ($erros) { exit 1 }
Write-Host 'minezada.ps1: ok'
