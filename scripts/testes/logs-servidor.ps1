# Testa o trecho do iniciar.ps1 que guarda os logs da sessao no Drive, com pastas falsas:
# latest.log, erros.txt so com WARN/ERROR, tuneis.txt sem IP nem token, crash novo sim e velho nao, e no maximo 20 pastas.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/testes/logs-servidor.ps1
$ErrorActionPreference = 'Stop'
$t = Join-Path ([IO.Path]::GetTempPath()) "minezada-logs-$PID"
$sync = "$t\drive"; $server = "$t\server"
New-Item -ItemType Directory -Force "$server\logs", "$server\crash-reports", "$sync\logs" | Out-Null
1..22 | ForEach-Object { New-Item -ItemType Directory -Force ("$sync\logs\20200101-{0:D4}" -f $_) | Out-Null }
Set-Content "$server\logs\latest.log" "[x] [main/INFO] [a]: ok`n[x] [main/WARN] [b]: aviso`n[x] [Server thread/ERROR] [c]: erro"
Set-Content "$server\crash-reports\crash-velho.txt" 'v'
(Get-Item "$server\crash-reports\crash-velho.txt").LastWriteTime = (Get-Date).AddDays(-2)
$inicio = (Get-Date).AddMinutes(-1)
Set-Content "$server\crash-reports\crash-novo.txt" 'n'
Set-Content "$server\hs_err_pid1.log" 'h'
Set-Content "$server\logs\playit.log" '2026-12-19T03:41:14.9Z  INFO playit_agent_core::tcp: New TCP Client details=NewClient { peer_addr: 203.0.113.7:12778, data_center_id: 45, tunnel_id: 1, claim_instructions: ClaimInstructions { token: abc123 } } id=8', '2026-12-19T03:42:00.1Z ERROR playitd::daemon: Failed to load agent data 203.0.113.7'
Set-Content "$server\logs\cloudflared.log" '{"level":"info","connIndex":2,"location":"gru08","ip":"203.0.113.8","protocol":"quic","time":"2026-12-18T23:12:18Z","message":"Registered tunnel connection"}', '{"level":"error","ip":"203.0.113.8","time":"2026-12-18T23:20:00Z","message":"Connection terminated"}'

$src = Get-Content (Join-Path $PSScriptRoot '..\iniciar.ps1') -Raw
$bloco = [regex]::Match($src, '(?s)    # Logs da sessao no Drive.*?catch \{ Write-Warning "Nao guardei os logs[^\n]*\n    \}').Value
if (-not $bloco) { throw 'trecho dos logs nao encontrado no iniciar.ps1' }
Invoke-Expression $bloco

$d = (Get-ChildItem "$sync\logs" -Directory | Sort-Object Name -Descending | Select-Object -First 1).FullName
$nomes = (Get-ChildItem $d | Sort-Object Name).Name -join ' '
$erros = @(Get-Content "$d\erros.txt")
$rede = (Get-Content "$d\tuneis.txt") -join '|'
$pastas = @(Get-ChildItem "$sync\logs" -Directory).Count
Remove-Item -Recurse -Force $t
if ($nomes -ne 'crash-novo.txt erros.txt hs_err_pid1.log latest.log tuneis.txt') { throw "arquivos errados: $nomes" }
if ($erros.Count -ne 2) { throw "erros.txt com $($erros.Count) linhas" }
if ($rede -ne '2026-12-19T03:41:14.9Z playit jogador pelo datacenter 45|2026-12-19T03:42:00.1Z playit ERROR|2026-12-18T23:12:18Z cloudflare ligado em gru08|2026-12-18T23:20:00Z cloudflare error') { throw "tuneis.txt errado: $rede" }
if ($pastas -ne 20) { throw "$pastas pastas de logs" }
Write-Host 'logs-servidor.ps1: ok'
