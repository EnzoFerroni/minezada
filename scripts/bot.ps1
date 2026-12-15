# Liga o host ao bot do Discord: a cada 30 s pergunta ao Worker se ha pedido para esta maquina.
# "ligar" abre o iniciar.ps1 -Auto; "desligar" (so com 0 jogadores) ou "forcar" (dono) grava pedido.txt no Drive.
# Roda escondido pela tarefa "Minezada bot" ao entrar no Windows. Le URL e HOST_TOKEN de segredos/bot-host.txt.
param([int]$Porta = 25565)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
$root = Split-Path $PSScriptRoot
$cfg = @{}
Get-Content (Join-Path $root 'config.env') | Where-Object { $_ -match '^\s*(\w+)\s*=\s*"?(.*?)"?\s*$' } | ForEach-Object { $cfg[$Matches[1]] = $Matches[2] }
$sync = $cfg.SYNC_DIR
if (-not $sync) { throw 'config.env sem SYNC_DIR.' }
$log = Join-Path $root 'server\logs\bot.log'
New-Item -ItemType Directory -Force (Split-Path $log) | Out-Null

while ($true) {
    try {
        $seg = @{}
        Get-Content (Join-Path $sync 'segredos\bot-host.txt') | Where-Object { $_ -match '^\s*(\w+)\s*=\s*(.+?)\s*$' } | ForEach-Object { $seg[$Matches[1]] = $Matches[2] }
        $rodando = [bool](Get-NetTCPConnection -LocalPort $Porta -State Listen -ErrorAction SilentlyContinue)
        # Jogadores online pela ultima resposta do 'list' que o iniciar manda a cada 2 min (-1 = nao sei).
        $jogadores = -1
        # Pronto = o servidor terminou de abrir (a porta abre antes do mundo carregar).
        $pronto = $false
        if ($rodando) {
            $pronto = [bool](Select-String -Quiet -Pattern '\]: Done \(' (Join-Path $root 'server\logs\latest.log') -ErrorAction SilentlyContinue)
            $ult = Select-String -Pattern '\]: There are (\d+) of a max' (Join-Path $root 'server\logs\latest.log') -ErrorAction SilentlyContinue | Select-Object -Last 1
            # So vale resposta de ate 200 s (o list vem a cada 2 min; sem ele a contagem velha nao serve). Hora do log = hora local.
            if ($ult -and $ult.Line -match ' (\d\d:\d\d:\d\d)[.,]\d+\]') {
                $idade = ((Get-Date) - [datetime]::ParseExact($Matches[1], 'HH:mm:ss', $null)).TotalSeconds
                if ($idade -ge 0 -and $idade -le 200) { $jogadores = [int]$ult.Matches[0].Groups[1].Value }
            }
        }
        $r = Invoke-RestMethod "$($seg.URL)/host?nome=pc&rodando=$([int]$rodando)&pronto=$([int]$pronto)&jogadores=$jogadores" -Headers @{ Authorization = "Bearer $($seg.HOST_TOKEN)" } -TimeoutSec 20
        if ($r.acao) { Add-Content $log "$(Get-Date -Format s) $($r.acao) pedido por $($r.quem)" }
        if ($r.acao -eq 'ligar' -and -not $rodando) {
            Start-Process powershell -ArgumentList '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $root 'scripts\iniciar.ps1'), '-Auto'
        } elseif ($rodando -and ($r.acao -eq 'forcar' -or ($r.acao -eq 'desligar' -and $jogadores -eq 0))) {
            Set-Content (Join-Path $sync 'pedido.txt') 'desligar'
        }
    } catch {
        Add-Content $log "$(Get-Date -Format s) erro: $($_.Exception.Message)"
    }
    Start-Sleep 30
}
