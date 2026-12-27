# Liga o host ao bot do Discord: a cada 30 s pergunta ao Worker se ha pedido para esta maquina.
# "ligar" abre o iniciar.ps1 -Auto; "desligar" (so com 0 jogadores) ou "forcar" (dono) grava pedido.txt no Drive.
# Roda escondido pela tarefa "Minezada bot" ao entrar no Windows. Le URL e HOST_TOKEN de segredos/bot-host.txt.
param([int]$Porta = 25565, [string]$Tunel = 'https://mc.minezada.dpdns.org')
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
$root = Split-Path $PSScriptRoot
$cfg = @{}
Get-Content (Join-Path $root 'config.env') | Where-Object { $_ -match '^\s*(\w+)\s*=\s*"?(.*?)"?\s*$' } | ForEach-Object { $cfg[$Matches[1]] = $Matches[2] }
$sync = $cfg.SYNC_DIR
if (-not $sync) { throw 'config.env sem SYNC_DIR.' }
$log = Join-Path $root 'server\logs\bot.log'
New-Item -ItemType Directory -Force (Split-Path $log) | Out-Null

# Sem Join-Path: no login o Drive ainda nao montou o G: e ele derrubaria o bot aqui, fora do try.
$lista = "$sync\jogadores.txt"
function Na-Lista($nick) { [bool](Select-String -Quiet -Pattern "^[^A-Za-z0-9_#]*$nick(\s|#|$)" -LiteralPath $lista) }
# Nicks recusados pela whitelist nesta sessao do servidor e que nao estao no jogadores.txt (os 5 ultimos, com virgula).
function Ler-Recusado($arquivo) {
    if (-not (Test-Path -LiteralPath $lista)) { return '' }
    $nicks = @(Select-String -LiteralPath $arquivo -ErrorAction SilentlyContinue -Pattern '^\[[^\]]*\] \[[^\]]*\] \[[^\]]*ServerLoginPacketListenerImpl[^\]]*\]: Disconnecting (\w{3,16}) \(.*\): You are not white-listed on this server!' |
        ForEach-Object { $_.Matches[0].Groups[1].Value })
    [array]::Reverse($nicks)
    $vistos = @{}
    (@($nicks | Where-Object { -not $vistos[$_] -and ($vistos[$_] = $true) -and -not (Na-Lista $_) }) | Select-Object -First 5) -join ','
}
# Grava no jogadores.txt quem o dono aprovou no Discord ("Nick" ou "Nick sem-original"). Nick que ja esta la nao muda.
function Liberar-Aprovado($aprovados) {
    if (-not $aprovados -or -not (Test-Path -LiteralPath $lista)) { return }
    foreach ($linha in ($aprovados -split ',' | Where-Object { $_ -match '^[A-Za-z0-9_]{3,16}( sem-original)?$' })) {
        if (Na-Lista ($linha -split ' ')[0]) { continue }
        # Arquivo sem quebra no fim: o nick novo grudaria no ultimo. ASCII puro, entao o BOM e os acentos de antes ficam como estao.
        $atual = [IO.File]::ReadAllText($lista)
        [IO.File]::AppendAllText($lista, $(if ($atual -and -not $atual.EndsWith("`n")) { "`r`n" }) + "$linha`r`n")
        Add-Content $log "$(Get-Date -Format s) aprovado no Discord: $linha"
    }
}
# 101 = servidor aberto em algum lugar; 5xx = tunel sem servidor; outro = sem internet aqui.
function Codigo-Tunel($url) {
    & curl.exe -s -o NUL -m 8 --http1.1 -w '%{http_code}' -H 'Connection: Upgrade' -H 'Upgrade: websocket' -H 'Sec-WebSocket-Version: 13' -H "Sec-WebSocket-Key: $([Convert]::ToBase64String([guid]::NewGuid().ToByteArray()))" $url
}

function Memoria-Livre { [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1KB) }  # em MB

# Esta maquina pode receber o servidor de outro host: ASSUMIR=1 no config.env e memoria para o servidor mais 2 GB.
function Pode-Assumir($cfg) {
    if ("$($cfg.ASSUMIR)" -ne '1') { return 0 }
    $mb = if ($cfg.RAM -match '^(\d+)([GM])$') { [int]$Matches[1] * $(if ($Matches[2] -eq 'G') { 1024 } else { 1 }) } else { 6144 }
    [int]((Memoria-Livre) -ge $mb + 2048)
}

# Opcao do iniciar.ps1 para a troca de host pedida no Discord; vazio = nao abre. Na queda, so com o tunel sem servidor:
# o host antigo pode ter voltado depois da pergunta.
function Opcao-Troca($acao) {
    if ($acao -eq 'assumir') { '-Esperar' }
    elseif ($acao -eq 'resgatar' -and "$(Codigo-Tunel $Tunel)" -match '^5\d\d$') { '-Resgatar' }
}
# Progresso da abertura que o iniciar.ps1 grava, pronto para a URL. Vazio se nao ha abertura nos ultimos 3 min.
function Ler-Progresso($arquivo) {
    $a = Get-Item -LiteralPath $arquivo -Force -ErrorAction SilentlyContinue
    if (-not $a -or ((Get-Date) - $a.LastWriteTime).TotalMinutes -ge 3) { return '' }
    if ("$(Get-Content -LiteralPath $arquivo -Raw -ErrorAction SilentlyContinue)" -notmatch '^([a-z]+) (\d+) (\d+) (\d+) (\d+)\s*$') { return '' }
    "&etapa=$($Matches[1])&pct=$($Matches[2])&feito=$($Matches[3])&total=$($Matches[4])&falta=$($Matches[5])"
}
# URL e token do Worker. Com o Drive fechado vale a copia local, que so este usuario do Windows abre (DPAPI).
function Ler-Segredo($origem, $copia) {
    if (Test-Path -LiteralPath $origem) {
        $texto = [IO.File]::ReadAllText($origem)
        # Arquivo pela metade (Drive sincronizando) nao troca a copia boa.
        if ($texto -match '(?m)^\s*URL\s*=\s*\S' -and $texto -match '(?m)^\s*HOST_TOKEN\s*=\s*\S') {
            if ($texto -cne $script:segredo) {
                [Net.NetworkCredential]::new('', $texto).SecurePassword | ConvertFrom-SecureString | Set-Content -LiteralPath $copia
                $script:segredo = $texto
            }
            return $texto
        }
    }
    if (-not (Test-Path -LiteralPath $copia)) { throw 'sem bot-host.txt: abra o Google Drive uma vez para criar a copia local.' }
    [Net.NetworkCredential]::new('', (Get-Content -LiteralPath $copia | ConvertTo-SecureString)).Password
}
# A ultima sessao daqui nao fechou? O iniciar grava "NOME aberto id" ao abrir e "NOME fechado id" no stop. Nao depende do Drive.
function Caiu-Aqui { "$(Get-Content -LiteralPath (Join-Path $root 'server\.dono-novo') -ErrorAction SilentlyContinue | Select-Object -First 1)" -like "$env:COMPUTERNAME aberto *" }
if ($env:BOT_TESTE) { return }

# PC voltou de uma queda com a trava ainda em nome dele: a sessao caiu sem stop, entao reabre o servidor (uma vez so).
# Espera 3 min para o Drive sincronizar a trava e so abre se o tunel disser que nao ha servidor em outra maquina.
$ligado = Get-Date
$conferiuQueda = $false; $abriuDrive = $false
$mandado = ''; $prog = ''
while ($true) {
    try {
        $seg = @{}
        (Ler-Segredo "$sync\segredos\bot-host.txt" (Join-Path $root 'server\.bot-host')) -split '\r?\n' | Where-Object { $_ -match '^\s*(\w+)\s*=\s*(.+?)\s*$' } | ForEach-Object { $seg[$Matches[1]] = $Matches[2] }
        $rodando = [bool](Get-NetTCPConnection -LocalPort $Porta -State Listen -ErrorAction SilentlyContinue)
        # Jogadores online pela ultima resposta do 'list' que o iniciar manda a cada 2 min (-1 = nao sei).
        $jogadores = -1
        # Pronto = o servidor terminou de abrir (a porta abre antes do mundo carregar).
        $pronto = $false
        $fora = ''
        if ($rodando) {
            $fora = Ler-Recusado (Join-Path $root 'server\logs\latest.log')
            $pronto = [bool](Select-String -Quiet -Pattern '\]: Done \(' (Join-Path $root 'server\logs\latest.log') -ErrorAction SilentlyContinue)
            $ult = Select-String -Pattern '\]: There are (\d+) of a max' (Join-Path $root 'server\logs\latest.log') -ErrorAction SilentlyContinue | Select-Object -Last 1
            # So vale resposta de ate 200 s (o list vem a cada 2 min; sem ele a contagem velha nao serve). Hora do log = hora local.
            if ($ult -and $ult.Line -match ' (\d\d:\d\d:\d\d)[.,]\d+\]') {
                $idade = ((Get-Date) - [datetime]::ParseExact($Matches[1], 'HH:mm:ss', $null)).TotalSeconds
                if ($idade -ge 0 -and $idade -le 200) { $jogadores = [int]$ult.Matches[0].Groups[1].Value }
            }
        }
        # Caiu com o Drive fora do inicio automatico: abre ele, senao a conferencia abaixo nunca acontece. 1 min de folga para
        # ele abrir sozinho com o Windows.
        if (-not $conferiuQueda -and -not $abriuDrive -and -not $rodando -and ((Get-Date) - $ligado).TotalMinutes -ge 1 -and -not (Test-Path -LiteralPath $sync) -and (Caiu-Aqui)) {
            $abriuDrive = $true
            $app = "$env:ProgramFiles\Google\Drive File Stream\launch.bat"
            if ((Test-Path $app) -and -not (Get-Process GoogleDriveFS -ErrorAction SilentlyContinue)) {
                Add-Content $log "$(Get-Date -Format s) a sessao caiu sem stop: abrindo o Google Drive"
                Start-Process -WindowStyle Hidden $app
            }
        }
        # Sem o Drive nao da para ler a trava: confere quando ele abrir.
        if (-not $conferiuQueda -and ((Get-Date) - $ligado).TotalMinutes -ge 3 -and (Test-Path -LiteralPath $sync)) {
            $trava = "$(Get-Content "$sync\host.lock" -Raw -ErrorAction SilentlyContinue)".Trim()
            $abrindo = Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" | Where-Object { $_.CommandLine -match 'iniciar\.ps1' }
            if ($trava -ne $env:COMPUTERNAME -or $rodando -or $abrindo) { $conferiuQueda = $true }
            else {
                # 101 = servidor aberto em algum lugar; 5xx = tunel sem servidor; outro (sem internet): tenta na proxima volta.
                $codigo = Codigo-Tunel $Tunel
                if ($codigo -match '^(101|5\d\d)$') { $conferiuQueda = $true }
                if ($codigo -match '^5\d\d$') {
                    Add-Content $log "$(Get-Date -Format s) a sessao caiu sem stop: reabrindo o servidor"
                    Start-Process powershell -ArgumentList '-ExecutionPolicy', 'Bypass', '-File', "`"$root\scripts\iniciar.ps1`"", '-Auto'
                }
            }
        }
        # Voltou de uma queda (trava ainda daqui): nos primeiros 10 min nao diz "fechado", senao o bot oferece a troca de host
        # enquanto esta maquina reabre.
        if (-not $rodando -and ((Get-Date) - $ligado).TotalMinutes -lt 10 -and $(if (Test-Path -LiteralPath $sync) { "$(Get-Content "$sync\host.lock" -Raw -ErrorAction SilentlyContinue)".Trim() -eq $env:COMPUTERNAME } else { Caiu-Aqui })) { Start-Sleep 30; continue }
        # So o que mudou: cada envio edita a mensagem do Discord.
        $prog = Ler-Progresso (Join-Path $root 'server\logs\.progresso')
        $novo = if ($prog -ne $mandado) { $prog }
        $r = Invoke-RestMethod "$($seg.URL)/host?nome=pc&rodando=$([int]$rodando)&pronto=$([int]$pronto)&jogadores=$jogadores&fora=$fora&assumir=$(Pode-Assumir $cfg)$novo" -Headers @{ Authorization = "Bearer $($seg.HOST_TOKEN)" } -TimeoutSec 20
        $mandado = $prog
        Liberar-Aprovado $r.liberar
        if ($r.acao) { Add-Content $log "$(Get-Date -Format s) $($r.acao) pedido por $($r.quem)" }
        # O bot repete o pedido quando o servidor demora: nao abre dois.
        $jaAbrindo = $r.acao -eq 'ligar' -and (Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" | Where-Object { $_.CommandLine -match 'iniciar\.ps1.*-(Auto|Rodar)' })
        if ($r.acao -eq 'ligar' -and -not $rodando -and -not $jaAbrindo) {
            # Desligamento por ociosidade ja marcado (5 min de aviso) fecharia o servidor no meio. Pelo cmd: sem nada marcado o shutdown escreve erro.
            cmd /c 'shutdown /a >nul 2>&1'
            Start-Process powershell -ArgumentList '-ExecutionPolicy', 'Bypass', '-File', "`"$root\scripts\iniciar.ps1`"", '-Auto'
        } elseif (-not $rodando -and $r.acao -in 'assumir', 'resgatar') {
            $opcao = Opcao-Troca $r.acao
            $abrindo = Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" | Where-Object { $_.CommandLine -match 'iniciar\.ps1' }
            if (-not $opcao -or $abrindo) { Add-Content $log "$(Get-Date -Format s) $($r.acao): nao abri (servidor ja aberto, abrindo ou sem internet)" }
            else { Start-Process powershell -ArgumentList '-ExecutionPolicy', 'Bypass', '-File', "`"$root\scripts\iniciar.ps1`"", '-Auto', $opcao }
        } elseif ($rodando -and ($r.acao -eq 'forcar' -or ($r.acao -eq 'desligar' -and $jogadores -eq 0))) {
            Set-Content (Join-Path $sync 'pedido.txt') 'desligar'
        }
    } catch {
        Add-Content $log "$(Get-Date -Format s) erro: $($_.Exception.Message)"
    }
    # Abrindo: mais rapido, para a barra andar.
    Start-Sleep $(if ($prog -and $prog -notmatch 'etapa=(pronto|erro)') { 10 } else { 30 })
}
