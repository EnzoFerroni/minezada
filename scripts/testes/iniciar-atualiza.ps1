# iniciar.ps1 com versao nova no repo: atualiza e recomeca pelo script novo, com as mesmas opcoes.
$ErrorActionPreference = 'Stop'
$raiz = Split-Path (Split-Path $PSScriptRoot)
$tmp = Join-Path ([IO.Path]::GetTempPath()) "minezada-iniciar-$([guid]::NewGuid())"
$reexec = $env:MINEZADA_REEXEC
$env:MINEZADA_REEXEC = $null
try {
    $origem = Join-Path $tmp 'origem'; $host1 = Join-Path $tmp 'host'
    New-Item -ItemType Directory -Force (Join-Path $origem 'scripts') | Out-Null
    $g = '-c', 'user.name=teste', '-c', 'user.email=teste@example.com', '-c', 'core.autocrlf=false', '-c', 'commit.gpgsign=false'
    # O git escreve no stderr; com 'Stop' o PS 5.1 aborta.
    $ErrorActionPreference = 'Continue'
    git init -q $origem
    Copy-Item (Join-Path $raiz 'scripts/iniciar.ps1') (Join-Path $origem 'scripts')
    git -C $origem add . ; git -C $origem @g commit -q -m antes
    git clone -q $origem $host1
    # A versao nova so anota as opcoes que recebeu.
    Set-Content (Join-Path $origem 'scripts/iniciar.ps1') 'param([switch]$Auto, [switch]$Esperar, [switch]$Forcar); Set-Content "$PSScriptRoot\veio.txt" "$Auto $Esperar $Forcar"'
    git -C $origem add . ; git -C $origem @g commit -q -m depois
    powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $host1 'scripts/iniciar.ps1') -Auto -Esperar
    $veio = "$(Get-Content (Join-Path $host1 'scripts/veio.txt') -ErrorAction SilentlyContinue)"
    # Erro logo no inicio (config.env ilegivel), aberto pelo bot: tem que ficar no bot.log e no progresso.
    New-Item -ItemType Directory -Force (Join-Path $tmp 'cedo/scripts'), (Join-Path $tmp 'cedo/config.env') | Out-Null
    Copy-Item (Join-Path $raiz 'scripts/iniciar.ps1') (Join-Path $tmp 'cedo/scripts')
    powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $tmp 'cedo/scripts/iniciar.ps1') -Auto 2>$null | Out-Null
    $avisou = "$(Get-Content (Join-Path $tmp 'cedo/server/logs/bot.log') -ErrorAction SilentlyContinue)"
    $etapa = "$(Get-Content (Join-Path $tmp 'cedo/server/logs/.progresso') -ErrorAction SilentlyContinue)"
} finally {
    $env:MINEZADA_REEXEC = $reexec
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
if ($veio -cne 'True True False') { Write-Host "FALHOU: opcoes na versao nova`n esperado: True True False`n veio: $veio"; exit 1 }
Write-Host 'ok: atualiza e recomeca com as mesmas opcoes'
if ($avisou -notmatch 'o servidor nao abriu' -or $etapa -notmatch '^erro ') { Write-Host "FALHOU: erro no inicio ficou calado: '$avisou' '$etapa'"; exit 1 }
Write-Host 'ok: erro no inicio avisa o bot'

# Drive fechado: a letra dele nao existe, e os caminhos nao podem parar o script antes de ele abrir o Drive.
$ErrorActionPreference = 'Stop'
$livre = [char[]](90..68) | Where-Object { -not (Test-Path "${_}:\") } | Select-Object -First 1
$sync = "${livre}:\Meu Drive\minezada"; $server = $raiz
$linhas = @(Get-Content (Join-Path $raiz 'scripts/iniciar.ps1') | Where-Object { $_ -match '^\$(lock|estado|lista) = if \(\$sync\)' })
if ($linhas.Count -ne 3) { Write-Host "FALHOU: esperava 3 caminhos do Drive, achei $($linhas.Count)"; exit 1 }
try { $linhas | ForEach-Object { . ([scriptblock]::Create($_)) } } catch { Write-Host "FALHOU: Drive fechado: $_"; exit 1 }
Write-Host 'ok: Drive fechado nao para o script'
exit 0
