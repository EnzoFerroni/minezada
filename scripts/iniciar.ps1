# Faz tudo para hospedar: atualiza o repo, instala Java, cria config.env, instala/atualiza o pack,
# puxa o mundo da pasta sincronizada, liga os tuneis (Cloudflare e playit), roda e devolve o mundo.
# Uso: iniciar.bat   (ou: powershell -ExecutionPolicy Bypass -File scripts\iniciar.ps1 [-Forcar] [-SemGithub] [-Assumir | -Esperar | -Resgatar])
# -Assumir: pede para o host atual desligar e assume quando o mundo chegar. -Esperar: assume quando ele desligar.
# -Resgatar: o host atual caiu; assume so se a copia mais nova do mundo baixar inteira. Nunca usa o mundo daqui.
# -SemGithub: usa so o Drive, para voltar a um mundo antigo de proposito.
param([switch]$Forcar, [switch]$SemGithub, [switch]$Assumir, [switch]$Esperar, [switch]$Resgatar, [switch]$Rodar, [switch]$Auto)  # -Rodar: etapa do servidor; -Auto: sem perguntas, para a tarefa que abre ao ligar o PC
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'

$root = Split-Path $PSScriptRoot -Parent
$server = Join-Path $root 'server'
$tools = Join-Path $root 'tools'
$tar = "$env:SystemRoot\System32\tar.exe"  # bsdtar do Windows; o tar do Git Bash quebra com caminhos C:\
# zstd: bem mais rapido que o gzip, mesmo tamanho. O tar do Windows 11 tem; o de Windows antigo pode nao ter.
$tarVersao = if (Test-Path $tar) { & $tar --version }
$zstd = "$tarVersao" -match 'libzstd'
$porta = 25565
$eu = $env:COMPUTERNAME
$envFile = Join-Path $root 'config.env'

# 1. Repo atualizado: pack e scripts novos chegam sozinhos.
if (-not $Rodar -and (Test-Path (Join-Path $root '.git')) -and (Get-Command git -ErrorAction SilentlyContinue)) {
    $antes = git -C $root rev-parse HEAD
    git -C $root pull --ff-only
    if ($LASTEXITCODE) { Write-Warning 'git pull falhou; seguindo com a versao local.' }
    # O PowerShell ja leu o script antigo: com versao nova, recomeca por ela (uma vez so).
    if ((git -C $root rev-parse HEAD) -ne $antes -and -not $env:MINEZADA_REEXEC) {
        $env:MINEZADA_REEXEC = '1'
        # So o nome: com @PSBoundParameters vira "-Auto:True", que o -File do PS 5.1 recusa.
        $opcoes = @($PSBoundParameters.Keys | Where-Object { $PSBoundParameters[$_] } | ForEach-Object { "-$_" })
        & powershell -NoProfile -ExecutionPolicy Bypass -File $PSCommandPath @opcoes
        exit $LASTEXITCODE
    }
}

# Quanto falta para abrir: barra nesta janela e server/logs/.progresso, que o bot.ps1 manda para o Discord.
# As etapas estao em bot/worker.js. Igual ao progresso do iniciar.sh.
function Mostrar-Progresso($etapa, [int]$pct, $texto, [long]$feito = 0, [long]$total = 0, [int]$falta = 0) {
    $arq = Join-Path $server 'logs\.progresso'
    # O bot pode estar lendo o arquivo: perder uma noticia nao atrapalha a abertura.
    try {
        New-Item -ItemType Directory -Force (Split-Path $arq) | Out-Null
        [IO.File]::WriteAllText($arq, "$etapa $pct $feito $total $falta`n")
    } catch { Write-Verbose "progresso: $($_.Exception.Message)" }
    $script:comecou = $true
    Desenhar-Barra $etapa $pct $texto $falta
}
function Desenhar-Barra($etapa, [int]$pct, $texto, [int]$falta) {
    $fim = if ($falta -ge 90) { ", faltam uns $([math]::Ceiling($falta / 60)) min" } elseif ($falta) { ", faltam uns $falta s" }
    $linha = '[{0}] {1,3}% {2}{3}' -f ('#' * [math]::Floor($pct / 5)).PadRight(20), $pct, $texto, $fim
    # Download e mods atualizam na mesma linha; no iniciar.log (-Rodar), uma linha por noticia.
    if ($Rodar) { Write-Host $linha; return }
    if ($etapa -ne 'mods' -and $texto -notmatch ': \d+ de \d') { Fechar-Linha; Write-Host $linha; return }
    $script:linhaAberta = $true
    Write-Host "`r$($linha.PadRight(78))" -NoNewline
}
function Fechar-Linha { if ($script:linhaAberta) { Write-Host ''; $script:linhaAberta = $false } }
# Qualquer erro que para o script depois de comecar a abrir: avisa o bot, guarda o motivo (a janela aberta pelo bot fecha)
# e segue com o erro normal.
# -Auto (pedido do Discord): ninguem ve a janela, entao avisa qualquer erro desde o inicio.
$comecou = [bool]$Auto; $linhaAberta = $false
trap {
    if ($script:comecou) {
        Mostrar-Progresso 'erro' 0 'Nao abriu'
        Add-Content (Join-Path $server 'logs\bot.log') "$(Get-Date -Format s) o servidor nao abriu: $_" -ErrorAction SilentlyContinue
    }
    break
}

# Segundos que o servidor levou para carregar os mods na ultima vez (60 na primeira).
function Tempo-Carga {
    $s = "$(Get-Content (Join-Path $server 'logs\.tempo-mods') -ErrorAction SilentlyContinue | Select-Object -First 1)" -as [int]
    if ($s -gt 0) { $s } else { 60 }
}

# Troca de host: esta maquina ja se preparou; espera o outro soltar a trava e o mundo dele chegar inteiro (o
# mundo.sha256 do stop confere se o Drive terminou de sincronizar). -Assumir tambem pede o desligamento.
function Esperar-Entrega($sync, $pedir, $limite = 1200, $rc = $null) {
    $lock = Join-Path $sync 'host.lock'; $estado = Join-Path $sync 'mundo.tar.gz'; $soma = Join-Path $sync 'mundo.sha256'
    $dono = "$(Get-Content $lock -Raw -ErrorAction SilentlyContinue)".Trim()
    if ($dono -eq $eu) { return }
    # Com espelho, o mundo.sha256 e da mundo.lista (os arquivos dela o MundoDrive confere depois).
    $lista = Join-Path $sync 'mundo.lista'
    if (Test-Path $lista) { $estado = $lista }
    if ($dono -and $pedir) { Set-Content (Join-Path $sync 'pedido.txt') 'desligar'; Write-Host "Pedi para '$dono' desligar." }
    Write-Host 'Esperando o mundo chegar. Pode deixar esta janela aberta.'
    $fim = (Get-Date).AddSeconds($limite)
    while ((Get-Date) -lt $fim) {
        # Sem a trava na pasta do app, o remoto ainda pode dizer que o outro esta aberto (app atrasado).
        $remoto = "$(if (-not (Test-Path $lock)) { Ler-Dono $rc (Remoto-Mundo) })"
        if (-not (Test-Path $lock) -and -not ($remoto -match '^(\S+) aberto ' -and $matches[1] -ne $eu)) {
            if (-not (Test-Path $soma)) { return }
            $quer = "$(Get-Content $soma -Raw -ErrorAction SilentlyContinue)".Trim()
            if ((Test-Path $estado) -and (Get-FileHash $estado -ErrorAction SilentlyContinue).Hash -eq $quer) { return }
        }
        Start-Sleep 5
    }
    throw 'O mundo nao chegou a tempo. Veja se o outro host desligou e se os dois Drives estao sincronizando (e com espaco).'
}

# Link da pasta minezada no Drive: quem nao tem acesso ve o botao "Solicitar acesso".
$driveUrl = 'https://drive.google.com/drive/folders/1Kw45U0B-b906dnDsUH8bLy9nDg7HfWzh'

# Tunel playit.gg: segunda entrada (o jogador entra por ele se a Cloudflare falhar). Sem porta aberta no
# roteador e sem expor o IP do host. O segredo do agente fica em segredos/playit.txt na pasta do Drive: todo host usa
# o mesmo tunel e endereco (anotado em segredos/playit-endereco.txt). Devolve o processo do agente ja conectado, ou $null.
function Iniciar-Tunel($pasta) {
    $seg = if ($pasta) { Join-Path $pasta 'segredos/playit.txt' }
    if (-not ($seg -and (Test-Path $seg))) {
        Write-Host 'Sem tunel playit.gg (precisa da pasta do Drive): so quem esta nesta rede consegue entrar.'
        return $null
    }
    $dir = Join-Path $tools 'playit'
    $exe = Join-Path $dir 'playitd.exe'
    if (-not (Test-Path $exe)) {
        Write-Host 'Baixando o playit.gg...'
        New-Item -ItemType Directory -Force $dir | Out-Null
        Invoke-WebRequest 'https://github.com/playit-cloud/playit-agent/releases/download/v2.0.2/playitd-windows-x86_64-signed.exe' -OutFile "$exe.tmp"
        # SHA-256 publicado na release: so roda o binario se bater.
        if ((Get-FileHash "$exe.tmp" -Algorithm SHA256).Hash -ne '6e62da9f56a3bcf72e0c62c29e94609c847cc9b110c460f68b20035525985238') {
            Remove-Item "$exe.tmp"; Write-Warning 'Checksum do playit.gg nao confere; tunel nao ligado.'; return $null
        }
        Move-Item "$exe.tmp" $exe
    }
    # Agente que sobrou de uma sessao fechada sem stop (janela fechada no X).
    Get-Process playitd -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
    New-Item -ItemType Directory -Force (Join-Path $server 'logs') | Out-Null
    $log = Join-Path $server 'logs\playit.log'
    Remove-Item $log -ErrorAction SilentlyContinue
    # Certificados e pipe proprios: nada vai para a pasta do Drive nem briga com um playit instalado.
    $p = Start-Process $exe -WindowStyle Hidden -PassThru -ArgumentList '--secret-path', "`"$seg`"",
        '--socket-path', '\\.\pipe\minezada-playit', '--cert-dir', "`"$(Join-Path $dir 'certs')`"", '-l', "`"$log`""
    Write-Host 'Ligando o tunel playit.gg...'
    for ($i = 0; $i -lt 40 -and -not ((Test-Path $log) -and (Select-String -Quiet 'playit connected' $log)); $i++) { Start-Sleep -Milliseconds 500 }
    if (-not (Select-String -Quiet 'playit connected' $log -ErrorAction SilentlyContinue)) {
        Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
        Write-Warning "O tunel playit.gg nao conectou (detalhes em $log)."
        return $null
    }
    $end = Join-Path $pasta 'segredos/playit-endereco.txt'
    Write-Host "Endereco do servidor (tunel): $(if (Test-Path $end) { (Get-Content $end -Raw).Trim() } else { 'veja no painel do playit.gg' })"
    $p
}

# Tunel da Cloudflare: endereco principal (minezada.dpdns.org). O jogador conecta como HTTPS na 443 (o mod
# Modflared liga o cloudflared nele), entao passa em rede de faculdade e Wi-Fi publico. O host so faz conexao
# de saida (porta 7844). O token fica em segredos/cloudflare.txt na pasta do Drive. Devolve o processo conectado, ou $null.
function Iniciar-Cloudflare($pasta) {
    $tok = if ($pasta) { Join-Path $pasta 'segredos/cloudflare.txt' }
    if (-not ($tok -and (Test-Path $tok))) { Write-Host 'Sem tunel da Cloudflare (precisa de segredos/cloudflare.txt na pasta do Drive).'; return $null }
    $dir = Join-Path $tools 'cloudflared'
    $exe = Join-Path $dir 'cloudflared.exe'
    # Versao fixa com o SHA-256 do release oficial. Atualizar: trocar a versao e o hash (campo digest da API).
    if (-not ((Test-Path $exe) -and (Get-FileHash $exe -Algorithm SHA256).Hash -eq '2493dbc168923bb3e59e5e7716f71deced92992eea9acd6e9d74f84ac7751343')) {
        Write-Host 'Baixando o cloudflared...'
        New-Item -ItemType Directory -Force $dir | Out-Null
        Invoke-WebRequest 'https://github.com/cloudflare/cloudflared/releases/download/2026.10.7/cloudflared-windows-amd64.exe' -OutFile "$exe.tmp"
        if ((Get-FileHash "$exe.tmp" -Algorithm SHA256).Hash -ne '2493dbc168923bb3e59e5e7716f71deced92992eea9acd6e9d74f84ac7751343') {
            Remove-Item "$exe.tmp"; Write-Warning 'Checksum do cloudflared nao confere; tunel nao ligado.'; return $null
        }
        Move-Item -Force "$exe.tmp" $exe
    }
    Get-Process cloudflared -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
    New-Item -ItemType Directory -Force (Join-Path $server 'logs') | Out-Null
    $log = Join-Path $server 'logs\cloudflared.log'
    Remove-Item $log -ErrorAction SilentlyContinue
    # --token-file: o token nao aparece na lista de processos. Opcoes globais antes do "run".
    # So IPv4: o IPv6 do roteador de casa some por 1-2 s e derrubava todos que entraram pela Cloudflare (13/12).
    $p = Start-Process $exe -WindowStyle Hidden -PassThru -ArgumentList 'tunnel', '--no-autoupdate', '--edge-ip-version', '4', '--logfile', "`"$log`"", 'run', '--token-file', "`"$tok`""
    Write-Host 'Ligando o tunel da Cloudflare...'
    for ($i = 0; $i -lt 40 -and -not ((Test-Path $log) -and (Select-String -Quiet 'Registered tunnel connection' $log)); $i++) { Start-Sleep -Milliseconds 500 }
    if (-not (Select-String -Quiet 'Registered tunnel connection' $log -ErrorAction SilentlyContinue)) {
        Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
        Write-Warning "O tunel da Cloudflare nao conectou (detalhes em $log)."
        return $null
    }
    Write-Host 'Endereco do servidor: minezada.dpdns.org (tunel da Cloudflare)'
    $p
}

# rclone: fala direto com a API do Drive (sem esperar o app sincronizar). Login em segredos/rclone.conf (escopo
# drive.file: so ve a pasta minezada-mundo, que ele mesmo criou). Sem o login, o mundo segue pelo app do Drive.
# Devolve o comando (exe e opcoes) ou $null.
function Preparar-Rclone($pasta) {
    $conf = if ($pasta) { Join-Path $pasta 'segredos/rclone.conf' }
    if (-not ($conf -and (Test-Path $conf)) -or $env:SEM_RCLONE -eq '1') { return $null }
    $dir = Join-Path $tools 'rclone'
    $exe = Join-Path $dir 'rclone.exe'
    # Versao fixa com o SHA-256 do SHA256SUMS oficial. Atualizar: trocar a versao e o hash.
    $sha = 'DD427474E0CDB8BF1461C742340C893F153EC7BEDE92E5C1C80659248EC1DFA8'
    if ((Get-Content (Join-Path $dir 'versao') -ErrorAction SilentlyContinue) -ne '1.76.1' -or -not (Test-Path $exe)) {
        Write-Host 'Baixando o rclone...'
        New-Item -ItemType Directory -Force $dir | Out-Null
        $zip = Join-Path $dir 'rc.zip'
        try { Invoke-WebRequest 'https://github.com/rclone/rclone/releases/download/v1.76.1/rclone-v1.76.1-windows-amd64.zip' -OutFile $zip }
        catch { Write-Warning "Nao baixei o rclone: $($_.Exception.Message)"; return $null }
        if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $sha) {
            Remove-Item $zip; Write-Warning 'Checksum do rclone nao confere; mundo segue pelo app do Drive.'; return $null
        }
        $tmp = Join-Path $dir 'rc'
        Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
        Expand-Archive $zip $tmp
        Move-Item -Force (Get-ChildItem $tmp -Recurse -Filter 'rclone.exe' | Select-Object -First 1).FullName $exe
        Remove-Item -Recurse -Force $tmp, $zip
        Set-Content (Join-Path $dir 'versao') '1.76.1'
    }
    # Copia local: o rclone regrava o token ao renovar, e dois hosts nao devem escrever no mesmo arquivo do Drive.
    Copy-Item -Force $conf (Join-Path $dir 'rclone.conf')
    , @($exe, '--config', (Join-Path $dir 'rclone.conf'), '--drive-use-trash=false')
}

function Remoto-Mundo { if ($env:MUNDO_REMOTO) { $env:MUNDO_REMOTO } else { 'minezada:minezada-mundo' } }

# Baixa minezada-mundo (rclone) para o espelho local server/.espelho: so os obj/ que faltam, a lista por ultimo.
# Devolve $false se o rclone falhar.
function Baixar-Rclone($rc) {
    $esp = Join-Path $server '.espelho'
    $remoto = Remoto-Mundo
    $r = $rc[1..($rc.Count - 1)]
    New-Item -ItemType Directory -Force (Join-Path $esp 'mundo') | Out-Null
    Remove-Item (Join-Path $esp 'mundo.lista') -ErrorAction SilentlyContinue
    # Pasta ainda vazia (primeiro envio nao aconteceu): nada a baixar, o mundo vem da pasta do app.
    $tem = & $rc[0] @r lsf "$($remoto.Split(':')[0]):" --dirs-only --include "/$($remoto.Split(':', 2)[1])/"
    if ($LASTEXITCODE) { return $false }
    if (-not $tem) { return $true }
    Mostrar-Progresso 'baixar' 15 'Baixando o mundo'
    $mods = Tempo-Carga
    $ErrorActionPreference = 'Continue'  # no PS 5.1, com Stop, o stderr do rclone viraria erro fatal
    # --check-first: compara tudo antes de baixar, para o total nao crescer no meio.
    & $rc[0] @r sync $remoto (Join-Path $esp 'mundo') --exclude /mundo.lista --check-first --use-json-log --stats=2s --stats-log-level=NOTICE 2>&1 | ForEach-Object {
        if ("$_" -notmatch '"stats":\{"bytes":(\d+).*"eta":(null|\d+),"fatalError".*"totalBytes":(\d+)') { Write-Host "$_"; return }
        $bytes = [long]$Matches[1]; $total = [long]$Matches[3]
        if (-not $total) { return }
        # O que falta depois do download: carregar os mods.
        $falta = if ($Matches[2] -eq 'null') { 0 } else { [int]$Matches[2] + $mods }
        $feitoMb = [math]::Floor($bytes / 1MB); $totalMb = [math]::Floor($total / 1MB)
        Mostrar-Progresso 'baixar' (15 + [math]::Floor(45 * $bytes / $total)) "Baixando o mundo: $feitoMb de $totalMb MB" $feitoMb $totalMb $falta
    }
    $falhou = $LASTEXITCODE
    $ErrorActionPreference = 'Stop'
    Fechar-Linha
    if ($falhou) { return $false }
    if (& $rc[0] @r lsf $remoto --files-only --include /mundo.lista) {
        & $rc[0] @r copyto "$remoto/mundo.lista" (Join-Path $esp 'mundo.lista') | Out-Host
        if ($LASTEXITCODE) { return $false }
    }
    $true
}

# Sobe o espelho local para minezada-mundo: obj/ novos, depois a lista e so entao apaga os velhos (sem lixeira). Nessa
# ordem, uma queda no meio do envio deixa no Drive o mundo de antes ou o novo, nunca uma lista com arquivo faltando.
# Confere o dono de novo antes da lista: a internet pode ter voltado no meio do envio.
# So usa de fora Ler-Dono e Outro-Remoto: a copia da sessao roda esta funcao em um Start-Job, que recebe as duas.
function Enviar-Rclone($rc, $esp, $remoto, $eu, $visto, $extra = @()) {
    $r = @($rc[1..($rc.Count - 1)]) + $extra
    & $rc[0] @r copy (Join-Path $esp 'mundo') $remoto --exclude /mundo.lista | Out-Host
    if ($LASTEXITCODE) { return $false }
    if (Outro-Remoto $rc $remoto $eu $visto) { return $false }
    & $rc[0] @r copyto (Join-Path $esp 'mundo.lista') "$remoto/mundo.lista" | Out-Host
    if ($LASTEXITCODE) { return $false }
    & $rc[0] @r sync (Join-Path $esp 'mundo') $remoto --exclude /mundo.lista | Out-Host
    -not $LASTEXITCODE
}

# Dono do mundo no remoto do rclone, em minezada-mundo-dono.txt: "nome aberto id" ou "nome fechado id". Fica ao lado da
# pasta do mundo porque o rclone nao ve o host.lock (escopo drive.file) e o sync apagaria um arquivo dentro dela.
# server/.dono-visto guarda a linha do remoto quando esta maquina abriu; "?" = nao deu para saber, e ai so vale a pasta do app.
# Ler-Dono devolve a linha, '' se ninguem gravou ainda e $null sem rclone ou sem internet. Igual ao iniciar.sh.
function Ler-Dono($rc, $remoto) {
    if (-not $rc) { return $null }
    $ErrorActionPreference = 'Continue'  # no PS 5.1, com Stop, o stderr do rclone viraria erro fatal
    $r = $rc[1..($rc.Count - 1)]
    $linha = & $rc[0] @r --contimeout 5s --timeout 10s --retries 1 --low-level-retries 2 cat "$remoto-dono.txt" 2>$null
    # 3 e 4 = o arquivo nao existe.
    if ($LASTEXITCODE -in 3, 4) { return '' }
    if ($LASTEXITCODE) { return $null }
    "$(@($linha)[0])".Trim()
}

# Nome de quem assumiu depois que esta maquina abriu; vazio se ninguem.
function Outro-Remoto($rc, $remoto, $eu, $visto) {
    if ($visto -eq '?') { return '' }
    $linha = Ler-Dono $rc $remoto
    $nome = "$linha".Split(' ')[0]
    if ($nome -and $linha -ne $visto -and $nome -ne $eu) { $nome } else { '' }
}

function Dono-Visto { "$(Get-Content (Join-Path $server '.dono-visto') -ErrorAction SilentlyContinue | Select-Object -First 1)".Trim() }

# A pasta do app tem um mundo mais novo que o do rclone? Igual ao pasta_mais_nova do iniciar.sh.
function Testar-Pasta($rc, $lista, $listaRc) {
    if (-not $lista -or $lista.LastWriteTimeUtc -le $listaRc.LastWriteTimeUtc) { return $false }
    $sessao = "$(Get-Content (Join-Path $sync 'mundo.dono') -ErrorAction SilentlyContinue | Select-Object -First 1)".Trim()
    if ($sessao -in '', '?') { return $true }
    if ($sessao -eq ("$(Ler-Dono $rc (Remoto-Mundo))".Trim() -replace '^(\S+) .* (\S+)$', '$1 $2')) { return $true }
    # Outro host assumiu depois: vale o remoto, e o da pasta, que tambem tem jogo novo, fica guardado.
    $de = $sessao -replace ' \S+$', ''
    $guardado = Join-Path $sync "backups\conflito-$(Get-Date -Format yyyyMMdd-HHmmss)"
    New-Item -ItemType Directory -Force $guardado | Out-Null
    Move-Item (Join-Path $sync 'mundo'), (Join-Path $sync 'mundo.lista') $guardado -ErrorAction Stop
    Remove-Item (Join-Path $sync 'mundo.dono'), (Join-Path $sync 'mundo.sha256') -ErrorAction SilentlyContinue
    Write-Warning "'$de' jogou sem o Drive e outro host assumiu depois. Vale o mundo do Drive; o de '$de' ficou em $guardado"
    $false
}

# Gravar-Dono aberto | fechado. O id muda a cada abertura. Sem BOM e com LF: o iniciar.sh le o mesmo arquivo.
function Gravar-Dono($rc, $estado) {
    if (-not $rc) { return $false }
    $ErrorActionPreference = 'Continue'
    if ($estado -eq 'aberto') { $script:sessao = "$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())-$PID" }
    $novo = Join-Path $server '.dono-novo'
    [IO.File]::WriteAllText($novo, "$eu $estado $(if ($script:sessao) { $script:sessao } else { '0' })`n")
    $r = $rc[1..($rc.Count - 1)]
    & $rc[0] @r --contimeout 5s --timeout 10s --ignore-times copyto $novo "$(Remoto-Mundo)-dono.txt" 2>$null | Out-Null
    -not $LASTEXITCODE
}

function Marcar-Aberto($rc) {
    $visto = Join-Path $server '.dono-visto'
    if (Gravar-Dono $rc 'aberto') { Copy-Item -Force (Join-Path $server '.dono-novo') $visto; return }
    if ($rc) { Write-Warning 'Nao gravei no Drive que o servidor abriu aqui.' }
    $linha = Ler-Dono $rc (Remoto-Mundo)
    [IO.File]::WriteAllText($visto, "$(if ($null -eq $linha) { '?' } else { $linha })`n")
}

# Na abertura, corrige o dono (lido do host.lock) pelo remoto: a pasta do app pode estar atrasada.
function Conferir-Dono($rc, $dono) {
    if (-not $rc) { return $dono }
    $linha = Ler-Dono $rc (Remoto-Mundo)
    if ($null -eq $linha) {
        Write-Warning 'Sem resposta do Drive. Nao conferi se outro host assumiu; uso a trava da pasta do app.'
        return $dono
    }
    $nome, $estado = $linha.Split(' ')
    if (-not $nome -or $nome -eq $eu) { return $dono }
    if ($dono -eq $eu) {
        if ((Dono-Visto) -in '?', $linha) { return $dono }
        Write-Warning "'$nome' assumiu o servidor depois da queda daqui. O mundo desta maquina e antigo e nao vai ser usado."
        $dono = ''
    }
    if (@($estado)[0] -eq 'aberto') { $nome } else { $dono }
}

function Achar-Drive {
    Get-PSDrive -PSProvider FileSystem |
        ForEach-Object { "$($_.Root)Meu Drive\minezada"; "$($_.Root)My Drive\minezada" } |
        Where-Object { Test-Path $_ } | Select-Object -First 1
}

# Instala o Google Drive, abre o login e a pasta, e espera ela aparecer. Devolve o caminho ou $null.
function Configurar-Drive {
    Write-Host ''
    Write-Host "Recomendado: Google Drive com a pasta 'minezada'. Ele guarda o mundo compartilhado, entao"
    Write-Host 'qualquer pessoa pode hospedar e continuar de onde a outra parou. Sem ele o mundo fica so aqui.'
    $r = Read-Host 'Configurar o Google Drive agora? [S/n]'
    if ($r -match '^[nN]') { Add-Content $envFile 'SEM_DRIVE=1'; return $null }
    $app = "$env:ProgramFiles\Google\Drive File Stream\launch.bat"
    if (-not (Test-Path $app)) {
        Write-Host 'Instalando o Google Drive...'
        # Out-Host: sem ele o texto do winget vira parte do caminho que a funcao devolve (e vai para o config.env).
        winget install -e --id Google.GoogleDrive --silent --accept-source-agreements --accept-package-agreements | Out-Host
        # 1610/3010: o Windows espera um reinicio (ex: Drive desinstalado ha pouco) e o instalador recusa rodar.
        if (-not (Test-Path $app)) {
            Write-Host ''
            Write-Host 'O Google Drive nao instalou. Reinicie o PC e rode o iniciar de novo, ou baixe em'
            Write-Host 'https://www.google.com/drive/download/ e instale; depois continue aqui.'
        }
    }
    if (Test-Path $app) { Start-Process $app }
    Start-Process $driveUrl
    Write-Host ''
    Write-Host '1. Entre com a sua conta Google no Google Drive que abriu.'
    Write-Host "2. No navegador: clique com o botao direito na pasta 'minezada' > Organizar > Adicionar atalho > Meu Drive. Se a pasta e sua, pule este passo."
    Write-Host "   Sem acesso? Clique em 'Solicitar acesso' e avise o Enzo."
    Write-Host 'Esperando a pasta aparecer neste PC (Enter para pular e jogar com o mundo so aqui)...'
    while ($true) {
        $d = Achar-Drive
        if ($d) { return $d }
        for ($i = 0; $i -lt 10; $i++) {
            if ([Console]::KeyAvailable -and [Console]::ReadKey($true).Key -eq 'Enter') {
                Write-Host 'Pulado: na proxima vez o script pergunta de novo.'
                return $null
            }
            Start-Sleep -Milliseconds 500
        }
    }
}

# 2. config.env na primeira vez, com o que der para detectar.
if (-not (Test-Path $envFile)) {
    Write-Host 'Primeira vez nesta maquina: criando config.env.'
    $gb = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
    $ram = if ($gb -ge 24) { '8G' } elseif ($gb -ge 12) { '6G' } else { '4G' }
    Set-Content $envFile -Encoding ascii @("RAM=$ram", 'SYNC_DIR=""', 'JAVA=java')
}

$cfg = @{ RAM = '6G'; SYNC_DIR = ''; JAVA = 'java'; SEM_DRIVE = ''; VAZIO_MINUTOS = '30' }
foreach ($l in Get-Content $envFile) {
    if ($l -match '^\s*([A-Z_]+)\s*=\s*(.*?)\s*$') { $cfg[$matches[1]] = $matches[2].Trim('"') }
}

# Pasta do Drive: acha sozinho; faltou, oferece instalar e configurar ("n" nao pergunta mais).
if (-not $Rodar -and -not $cfg.SYNC_DIR) {
    $achado = Achar-Drive
    if (-not $achado -and $cfg.SEM_DRIVE -ne '1') { $achado = Configurar-Drive }
    if ($achado) {
        Write-Host "Pasta do Google Drive: $achado"
        $cfg.SYNC_DIR = $achado
        Set-Content $envFile -Encoding ascii (@(Get-Content $envFile | Where-Object { $_ -notmatch '^\s*SYNC_DIR\s*=' }) + "SYNC_DIR=`"$achado`"")
    }
}

# 3. JDK 21+ (NeoForge 1.21.1; o JDK roda o scripts/Whitelist.java direto). Java 8/17 antigo ou so JRE contam
# como faltando: baixa o Temurin 25 para tools/, sem winget nem administrador (igual ao iniciar.sh).
function Java-Ok($j) {
    $ErrorActionPreference = 'Continue'  # o java -version escreve no stderr; com 'Stop' o PS 5.1 aborta
    if (-not (Get-Command $j -ErrorAction SilentlyContinue)) { return $false }
    $v = (& $j -version 2>&1 | Out-String)
    return ([regex]::Match($v, 'version "(\d+)').Groups[1].Value -as [int]) -ge 21 -and ((& $j --list-modules 2>$null) -match '^jdk\.compiler')
}
if (-not (Java-Ok $cfg.JAVA)) {
    $jdk = Join-Path $tools 'jdk\bin\java.exe'
    if (-not (Java-Ok $jdk)) {
        Write-Host 'Instalando Java 25...'
        New-Item -ItemType Directory -Force $tools | Out-Null
        $zip = Join-Path $tools 'jdk.zip'; $tmp = Join-Path $tools 'jdk-tmp'
        Remove-Item -Recurse -Force $tmp, (Join-Path $tools 'jdk') -ErrorAction SilentlyContinue
        # curl: mostra a barra do download.
        # Versao e SHA-256 fixos, a mesma no iniciar.sh.
        & curl.exe -fL --progress-bar -o $zip 'https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_windows_hotspot_25.0.5.1_2.zip'
        if ($LASTEXITCODE) { throw 'O Java nao baixou. Confira a internet e rode de novo.' }
        if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne '849d380ab0a64d9098e7d3a2de28beb73841c3b255c8284f019ccd8748c5eb5b') {
            Remove-Item $zip; throw 'Checksum do Java nao confere; nada foi instalado.'
        }
        New-Item -ItemType Directory $tmp | Out-Null
        & $tar -xf $zip -C $tmp
        Move-Item (Get-ChildItem $tmp -Directory | Select-Object -First 1).FullName (Join-Path $tools 'jdk')
        Remove-Item -Recurse -Force $zip, $tmp
    }
    if (-not (Java-Ok $jdk)) { throw 'Java nao instalado. Veja docs/hospedar.md' }
    $cfg.JAVA = $jdk
}
# 4. Pack -> servidor.
# Sem Join-Path: com o Drive fechado o G: nao existe, e ele pararia o script antes de abrir o Drive (passo 5).
$sync = $cfg.SYNC_DIR
$lock = if ($sync) { "$sync\host.lock" }
$estado = if ($sync) { "$sync\mundo.tar.gz" }
# Whitelist e admins: lista na pasta do Drive (vale para todos os hosts) ou, sem Drive, no servidor.
$lista = if ($sync) { "$sync\jogadores.txt" } else { Join-Path $server 'jogadores.txt' }
$neo = [regex]::Match((Get-Content (Join-Path $root 'modpack/pack/pack.toml') -Raw), 'neoforge = "(.+?)"').Groups[1].Value
if (-not $neo) { throw 'Versao do NeoForge nao encontrada em modpack/pack/pack.toml.' }
if (-not $Rodar) {
    # Servidor ja rodando nesta maquina (atalho clicado duas vezes): nao mexe no mundo dele.
    if (Get-NetTCPConnection -LocalPort $porta -State Listen -ErrorAction SilentlyContinue) { $comecou = $false; throw "Ja tem um servidor rodando nesta maquina (porta $porta em uso)." }
    # So daqui em diante e uma abertura: com o servidor ja aberto, o Discord nao recebe nada.
    Mostrar-Progresso 'preparar' 2 'Conferindo os mods'
    # Instalador oficial do NeoForge e packwiz, igual ao iniciar.sh (e ao jogo de cada jogador).
    New-Item -ItemType Directory -Force $server | Out-Null
    if (-not (Test-Path (Join-Path $server "libraries/net/neoforged/neoforge/$neo/win_args.txt"))) {
        Write-Host "Instalando NeoForge $neo..."
        $inst = Join-Path $server 'neoforge-installer.jar'
        Invoke-WebRequest "https://maven.neoforged.net/releases/net/neoforged/neoforge/$neo/neoforge-$neo-installer.jar" -OutFile $inst
        # Hash gravado pelo montar-pack quando a versao do NeoForge muda.
        if ("$neo $((Get-FileHash $inst -Algorithm SHA256).Hash)" -ne (Get-Content (Join-Path $root 'modpack/neoforge.sha256') -Raw).Trim()) {
            Remove-Item $inst; throw 'Checksum do NeoForge nao confere; nada foi instalado.'
        }
        Push-Location $server
        & $cfg.JAVA -jar $inst --installServer . | Out-Null
        $ok = -not $LASTEXITCODE
        Pop-Location
        Remove-Item $inst, "$inst.log" -ErrorAction SilentlyContinue
        if (-not $ok) { throw 'Instalacao do NeoForge falhou.' }
    }
    # Servidor montado pelo mrpack-install antigo: limpa os mods para o packwiz assumir sem duplicar.
    if (-not (Test-Path (Join-Path $server 'packwiz.json'))) { Remove-Item -Recurse -Force (Join-Path $server 'mods') -ErrorAction SilentlyContinue }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $z = [IO.Compression.ZipFile]::OpenRead((Join-Path $root 'modpack/minezada-prism.zip'))
    foreach ($e in $z.Entries | Where-Object { $_.FullName -in '.minecraft/packwiz-installer-bootstrap.jar', '.minecraft/packwiz-installer.jar' }) {
        [IO.Compression.ZipFileExtensions]::ExtractToFile($e, (Join-Path $server $e.Name), $true)
    }
    $z.Dispose()
    # Idempotente: sem mudanca no pack, nao baixa nada. "-s server" pula os mods so de cliente.
    $packToml = 'file:///' + ((Join-Path $root 'modpack/pack/pack.toml') -replace '\\', '/' -replace ' ', '%20')
    Push-Location $server
    & $cfg.JAVA -jar packwiz-installer-bootstrap.jar --bootstrap-no-update --bootstrap-main-jar packwiz-installer.jar -g -s server $packToml | ForEach-Object {
        # "(12/300) Downloaded ..." vira barra; o resto aparece como veio.
        if ($_ -notmatch '^\((\d+)/(\d+)\) ') { Fechar-Linha; Write-Host $_; return }
        $n = [int]$Matches[1]; $de = [int]$Matches[2]
        Mostrar-Progresso 'preparar' (2 + [math]::Floor(5 * $n / [math]::Max($de, 1))) "Baixando os mods: $n de $de"
    }
    $ok = -not $LASTEXITCODE
    Fechar-Linha
    Pop-Location
    if (-not $ok) { throw 'Instalacao dos mods falhou.' }
    $eula = Join-Path $server 'eula.txt'
    if (-not ((Test-Path $eula) -and (Select-String -Quiet 'eula=true' $eula))) {
        $r = Read-Host 'Voce aceita o EULA do Minecraft (https://aka.ms/MinecraftEULA)? [s/N]'
        if ($r -ne 's') { throw 'EULA nao aceito.' }
        Set-Content $eula 'eula=true'
    }
    # Livro de missoes: apaga o antigo antes de copiar (capitulo que saiu do repo ficava sem nome). O progresso fica no mundo.
    Remove-Item -Recurse -Force (Join-Path $server 'config\ftbquests\quests') -ErrorAction SilentlyContinue
    Copy-Item (Join-Path $root 'server-config\*') $server -Recurse -Force

    # 5. Mundo da pasta sincronizada, com trava para so um host por vez.
    $sync = $cfg.SYNC_DIR
    if ($sync) {
        # Drive fechado: a pasta some ou fica com a copia velha, e o servidor abriria o mundo antigo e depois
        # o enviaria por cima do bom. Igual ao iniciar.sh: abre o Drive e espera o Enter.
        $app = "$env:ProgramFiles\Google\Drive File Stream\launch.bat"
        # -Auto logo depois do login: o Drive abre sozinho com o Windows, espera ele em vez de abrir outro.
        # Fora do inicio automatico (primeiro byte impar no Gerenciador de Tarefas) ele nao vem: abre logo abaixo.
        $driveNoLogin = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' -ErrorAction SilentlyContinue).GoogleDriveFS
        if ($Auto -and -not ($driveNoLogin -and $driveNoLogin[0] % 2)) { for ($i = 0; $i -lt 180 -and -not (Get-Process GoogleDriveFS -ErrorAction SilentlyContinue); $i++) { Start-Sleep 1 } }
        if ($sync -match '\\(Meu|My) Drive\\' -and (Test-Path $app) -and -not (Get-Process GoogleDriveFS -ErrorAction SilentlyContinue)) {
            Write-Host 'O Google Drive estava fechado. Abrindo agora...'
            Mostrar-Progresso 'drive' 8 'Esperando o Google Drive sincronizar (uns 90 s)'
            Start-Process $app
            for ($i = 0; $i -lt 120 -and -not (Test-Path $sync); $i++) { Start-Sleep 1 }
            if ($Auto) { Start-Sleep 90 } else { Read-Host 'Espere o icone do Drive na bandeja parar de sincronizar e aperte Enter' | Out-Null }
        }
        if (-not (Test-Path $sync)) { throw "SYNC_DIR nao existe: $sync" }
        $lock = Join-Path $sync 'host.lock'
        $estado = Join-Path $sync 'mundo.tar.gz'
        $rc = Preparar-Rclone $sync
        if ($Assumir -or $Esperar) { Mostrar-Progresso 'entrega' 10 'Esperando o outro computador entregar o mundo'; Esperar-Entrega $sync $Assumir -rc $rc }
        $dono = if (Test-Path $lock) { "$(Get-Content $lock -Raw)".Trim() } else { '' }
        $dono = Conferir-Dono $rc $dono
        if ($dono -and $dono -ne $eu -and -not ($Forcar -or $Resgatar)) {
            throw "Servidor ja esta ativo em '$dono'. Se tiver certeza que nao esta, rode com -Forcar."
        }
        # Espaco antes de pegar a trava: sem ele o stop nao grava o mundo, ou o Drive nao sobe. Cada stop cria o mundo
        # e um backup novos; folga de 4 mundos, no minimo 2 GB. No Drive de letra propria o Windows mostra a cota da conta.
        $mundoBytes = [long](Get-Item $estado -ErrorAction SilentlyContinue).Length
        $precisa = [Math]::Max(2GB, 4 * $mundoBytes)
        foreach ($p in $server, $sync) {
            $livre = (New-Object IO.DriveInfo ([IO.Path]::GetPathRoot([IO.Path]::GetFullPath($p)))).AvailableFreeSpace
            if ($livre -lt $precisa -and -not $Forcar) {
                throw ("Pouco espaco em {0}: {1:N1} GB livres, preciso de {2:N1} GB. Libere espaco (no Drive: lixeira e arquivos grandes) ou deixe outra pessoa hospedar." -f $p, ($livre / 1GB), ($precisa / 1GB))
            }
        }
        # Trava ja era desta maquina = ultima sessao caiu sem enviar; o mundo local e o mais novo.
        $origem = $null
        if ($dono -ne $eu) {
            if ($Resgatar -and -not $rc) { throw 'Sem o rclone nao sei qual e a copia mais nova do mundo. Nao abri.' }
            if ($rc -and -not (Baixar-Rclone $rc)) {
                if ($Resgatar) { throw 'O mundo mais novo nao baixou. Nao abri, para nao voltar a um mundo antigo.' }
                Write-Warning 'O rclone nao baixou o mundo; uso a pasta do app do Drive.'; $rc = $null
            }
            if ($Resgatar -and -not (Test-Path (Join-Path $server '.espelho/mundo.lista'))) { throw 'A copia do mundo no Drive nao esta inteira. Nao abri.' }
            Mostrar-Progresso 'montar' 62 'Conferindo o mundo'
            $bk = Join-Path $sync 'backups'
            # Espelho (mundo.lista) ganha do mundo.tar.gz de antes dele, se for mais novo.
            $listaApp = Get-Item (Join-Path $sync 'mundo.lista') -ErrorAction SilentlyContinue
            $tarItem = Get-Item $estado -ErrorAction SilentlyContinue
            # Espelho do rclone (ja baixado para server/.espelho) ganha do que esta na pasta do app. So perde para uma
            # mundo.lista mais nova la: o ultimo stop foi sem internet para o rclone e o mundo seguiu pela pasta.
            $listaRc = if ($rc) { Get-Item (Join-Path $server '.espelho/mundo.lista') -ErrorAction SilentlyContinue }
            if ($listaRc -and -not (Testar-Pasta $rc $listaApp $listaRc)) { $origem = $listaRc }
            elseif ($listaApp -and (-not $tarItem -or $listaApp.LastWriteTimeUtc -gt $tarItem.LastWriteTimeUtc)) { $origem = $listaApp }
            elseif (Test-Path $estado) {
                $origem = Get-Item $estado
                # Copia da sessao (a cada 30 min) mais nova que o mundo.tar.gz = o ultimo host caiu antes do stop.
                $sessao = Get-Item (Join-Path $bk 'sessao-atual.tar.gz') -ErrorAction SilentlyContinue
                if ($sessao -and $sessao.LastWriteTimeUtc -gt $origem.LastWriteTimeUtc) { $origem = $sessao }
            }
            else { $origem = Get-ChildItem $bk -Filter '*.tar.gz' -ErrorAction SilentlyContinue | Sort-Object LastWriteTimeUtc | Select-Object -Last 1 }
            # Reserva no GitHub: pega o caso do host com Drive cheio, cujo envio nunca chega aqui.
            $gh = Join-Path $server '.mundo-github'
            Remove-Item -Recurse -Force $gh -ErrorAction SilentlyContinue
            if (-not $SemGithub) {
                $depois = if ($origem) { ([DateTimeOffset]$origem.LastWriteTimeUtc).ToUnixTimeSeconds() } else { 0 }
                # Copia de antes do ultimo reset nao volta.
                $id = Get-Content (Join-Path $root 'modpack/arquivos/mundo-id.txt') -ErrorAction SilentlyContinue | Select-Object -First 1
                if ($id -match '(\d{8}-\d{4})') {
                    $reset = [datetime]::ParseExact($Matches[1], 'yyyyMMdd-HHmm', $null)
                    $depois = [Math]::Max($depois, ([DateTimeOffset]$reset).ToUnixTimeSeconds())
                }
                # tar sem zstd nao abre .tar.zst: o MundoGithub so olha os .tar.gz.
                if (-not $zstd) { $env:MUNDO_SO_GZ = '1' }
                & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoGithub.java') --baixar $sync $gh $depois
                # Pasta com mundo.lista, como o espelho do Drive; copia antiga (.tar.gz ou .tar.zst) vem como arquivo.
                if (Test-Path "$gh\mundo.lista") { $origem = Get-Item "$gh\mundo.lista" }
                elseif (Test-Path -PathType Leaf $gh) { $origem = Get-Item -Force $gh }
            }
            if (-not $origem -and (Test-Path (Join-Path $server 'world')) -and -not $Forcar) {
                throw "Nenhum mundo na pasta do Drive, e o desta maquina pode ser antigo. Espere o Drive sincronizar. Para usar o daqui mesmo assim: -Forcar."
            }
        }
        # Queda de energia pode estragar arquivos no meio da gravacao: troca so eles pela copia da sessao.
        if ($dono -eq $eu -and (Test-Path (Join-Path $server 'world'))) {
            Write-Host 'A ultima sessao nao terminou direito. Conferindo o mundo...'
            & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoDrive.java') conferir $server (Join-Path $server '.espelho') | Out-Host
            if ($LASTEXITCODE) { Write-Warning 'Nao consegui conferir o mundo.' }
        }
        if ($origem) {
            Write-Host "Baixando o mundo: $($origem.Name), de $($origem.LastWriteTime)."
            $origem = $origem.FullName
            # Extrai a parte e confere antes de mexer no mundo local ou pegar a trava: um arquivo corrompido
            # nao pode virar o mundo desta maquina (ele seria enviado por cima do bom no proximo stop).
            $novo = Join-Path $server '.mundo-novo'
            Remove-Item -Recurse -Force $novo -ErrorAction SilentlyContinue
            New-Item -ItemType Directory -Force $novo | Out-Null
            if ((Split-Path -Leaf $origem) -eq 'mundo.lista') {
                # Espelho: copia daqui o que ja esta igual e baixa do Drive so o que mudou. 3 = o Drive ainda esta
                # sincronizando: tenta de novo por ate 20 minutos.
                Remove-Item -Recurse -Force $novo
                $fim = (Get-Date).AddSeconds(1200)
                while ($true) {
                    & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoDrive.java') baixar (Split-Path $origem) $novo $server | Out-Host
                    if (-not $LASTEXITCODE) { break }
                    if ($LASTEXITCODE -ne 3 -or (Get-Date) -gt $fim) {
                        throw 'Nao deu para baixar o mundo do Drive. Espere o icone parar de sincronizar e rode de novo.'
                    }
                    Start-Sleep 10
                }
            }
            else { & $tar -xf $origem -C $novo }
            if ($LASTEXITCODE -or -not (Test-Path (Join-Path $novo 'world'))) {
                Remove-Item -Recurse -Force $novo
                throw "Mundo corrompido ($origem). Copie o mais novo de $sync\backups por cima do mundo.tar.gz e rode com -SemGithub."
            }
            $w = Join-Path $server 'world'
            if (Test-Path $w) {
                Remove-Item -Recurse -Force "$w.bak" -ErrorAction SilentlyContinue
                Rename-Item $w 'world.bak'
            }
            Get-ChildItem -Force $novo | ForEach-Object {
                Remove-Item -Recurse -Force (Join-Path $server $_.Name) -ErrorAction SilentlyContinue
                Move-Item $_.FullName $server
            }
            Remove-Item -Recurse -Force $novo
            Remove-Item -Recurse -Force (Join-Path $server '.mundo-github') -ErrorAction SilentlyContinue
        }
        # shortcut: a trava depende da nuvem ja ter sincronizado; dois hosts iniciando no mesmo minuto podem passar os dois.
        Set-Content $lock $eu
    }
    # Mesma logica no Windows e no Mac: scripts/Whitelist.java, rodado com o Java do servidor.
    & $cfg.JAVA (Join-Path $PSScriptRoot 'Whitelist.java') $lista $server
    if ($LASTEXITCODE) { Write-Warning 'Falha ao atualizar a whitelist.' }
    # Foto da lista de servidores: fica no Drive (tem nicks, fora do repo publico). PNG 64x64.
    if ($sync -and (Test-Path (Join-Path $sync 'server-icon.png'))) { Copy-Item (Join-Path $sync 'server-icon.png') $server -Force }

    # Etapa do servidor num PowerShell escondido, fora desta janela: fechar esta janela nao derruba nada. O servidor
    # abre na janela propria do Minecraft; fechar ela no X salva e para como o stop, e ai o mundo vai para o Drive.
    $log = Join-Path $server 'logs\iniciar.log'
    New-Item -ItemType Directory -Force (Split-Path $log) | Out-Null
    $filho = Start-Process powershell -PassThru -WindowStyle Hidden -RedirectStandardOutput $log -RedirectStandardError "$log.erros" -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-Rodar'
    Write-Host ''
    Write-Host 'Servidor abrindo na janela "Minecraft server". Endereco: minezada.dpdns.org'
    Write-Host 'Para desligar: feche a janela do servidor ou digite stop nela. O mundo vai sozinho para o Drive.'
    Write-Host "Esta janela pode ser fechada. Registro da rede e do envio do mundo: $log"
    # A barra continua aqui com o que o outro processo grava, ate abrir ou dar erro.
    $antes = ''
    $textos = @{ tuneis = 'Ligando a conexao'; mods = 'Carregando os mods'; pronto = 'Servidor aberto. Podem entrar.'; erro = "Nao abriu. Motivo em $log" }
    do {
        $saiu = $filho.HasExited  # antes de ler: a ultima noticia dele ainda aparece
        $linha = "$(Get-Content (Join-Path $server 'logs\.progresso') -ErrorAction SilentlyContinue | Select-Object -First 1)"
        $etapa, $pct, $null, $null, $falta = $linha.Split(' ')
        if ($linha -ne $antes -and $textos[$etapa]) { Desenhar-Barra $etapa $pct $textos[$etapa] $falta; $antes = $linha }
        if ($etapa -in 'pronto', 'erro') { break }
        if (-not $saiu) { Start-Sleep 1 }
    } until ($saiu)
    Fechar-Linha
    exit
}

# Impede o Windows de suspender enquanto o servidor roda (tela pode apagar).
Add-Type -Name Energia -Namespace Minezada -MemberDefinition '[DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint f);'
[void][Minezada.Energia]::SetThreadExecutionState(2147483649)  # 0x80000001 = ES_CONTINUOUS | ES_SYSTEM_REQUIRED (hex vira negativo no PS 5.1)

# Pede a consulta do selo agora (scripts/Selo.java), sem esperar o horario do GitHub. Sem segredos/dispatch.txt no Drive, nada.
function Avisar-Selo($motivo) {
    if (-not $sync -or -not (Test-Path (Join-Path $sync 'segredos/dispatch.txt'))) { return }
    Start-Process -WindowStyle Hidden -FilePath $cfg.JAVA -ArgumentList @("`"$(Join-Path $PSScriptRoot 'Selo.java')`"", "`"$sync`"", $motivo)
}

# Copia do mundo com o servidor ligado, para a pagina (o do Drive so muda no stop). Sai do server/.espelho, que a copia
# da sessao atualizou ha poucos minutos: nao pausa a gravacao. So para o GitHub: copias no Drive enchiam a lixeira dele.
# Se o PC cair, o proximo host baixa de la. Sem segredos/github.txt, nada.
# Outro host assumiu (-Forcar) enquanto esta maquina estava sem internet: o mundo bom agora e o dele, e o daqui nao pode
# ir por cima. Se ele ja fechou, a trava sumiu, mas o ultimo-host.txt continua com o nome dele. Devolve o nome do
# outro; vazio se ninguem assumiu. Por ultimo confere no remoto, que nao depende de o app do Drive ter sincronizado.
function Trava-Alheia {
    if (-not $sync) { return '' }
    foreach ($f in 'host.lock', 'ultimo-host.txt') {
        $d = "$(Get-Content (Join-Path $sync $f) -Raw -ErrorAction SilentlyContinue)".Trim()
        if ($d -and $d -ne $eu) { return $d }
    }
    Outro-Remoto $rcDono (Remoto-Mundo) $eu (Dono-Visto)
}

function Foto-Github {
    if ((Trava-Alheia) -or -not $sync -or -not (Test-Path (Join-Path $sync 'segredos/github.txt')) -or -not (Test-Path (Join-Path $server '.espelho\mundo.lista'))) { return }
    Start-Process -WindowStyle Hidden -FilePath $cfg.JAVA -ArgumentList @("`"$(Join-Path $PSScriptRoot 'MundoGithub.java')`"", "`"$server\.espelho`"", "`"$sync`"")
}

# Copia da sessao em server/.espelho: so o que mudou; com rclone, sobe para o Drive em segundo plano. save-off para o
# jogo nao gravar no meio da copia, save-all flush para o que esta na memoria ir para o disco; sem "Saved the game" em um
# minuto, desiste. Anda um passo a cada volta do laco (30 s) e a copia roda escondida: o laco nao para.
$foto = @{ Fase = ''; Antes = 0; Volta = 0; Copia = $null; Envio = $null }
function Foto-Passo([switch]$Comecar) {
    $wlog = Join-Path $server 'logs\latest.log'
    $salvos = @(Select-String -SimpleMatch 'Saved the game' $wlog -ErrorAction SilentlyContinue).Count
    if ($Comecar) {
        if ($foto.Fase -or ($foto.Envio -and $foto.Envio.State -eq 'Running')) { return }
        try { $proc.StandardInput.WriteLine('save-off'); $proc.StandardInput.WriteLine('save-all flush') } catch { return }
        $foto.Fase = 'salvando'; $foto.Antes = $salvos; $foto.Volta = $voltas
        return
    }
    if ($foto.Fase -eq 'salvando') {
        if ($salvos -gt $foto.Antes) {
            try {
                $foto.Copia = Start-Process -PassThru -WindowStyle Hidden -FilePath $cfg.JAVA -ErrorAction Stop -ArgumentList "`"$(Join-Path $PSScriptRoot 'MundoDrive.java')`"", 'enviar', "`"$server`"", "`"$server\.espelho`""
                $null = $foto.Copia.Handle  # sem pegar o Handle antes de sair, o ExitCode do Start-Process vem vazio
                $foto.Fase = 'copiando'
                return
            }
            catch { Write-Warning "Copia da sessao nao comecou: $($_.Exception.Message)" }
        }
        # Sem copia ou sem "Saved the game" em um minuto: volta a salvar e desiste desta vez.
        if ($salvos -gt $foto.Antes -or $voltas - $foto.Volta -ge 2) {
            try { $proc.StandardInput.WriteLine('save-on') } catch { }
            $foto.Fase = ''
        }
        return
    }
    if ($foto.Fase -ne 'copiando' -or -not $foto.Copia.HasExited) { return }
    try { $proc.StandardInput.WriteLine('save-on') } catch { }
    $foto.Fase = ''
    if ($foto.Copia.ExitCode) { Write-Warning 'A copia da sessao falhou; tento de novo na proxima.'; return }
    $rc = Preparar-Rclone $sync
    if (-not $rc -or (Trava-Alheia)) { return }
    if ($foto.Envio) { Remove-Job $foto.Envio -Force }
    # Limite de 2 MB/s: o envio nao toma a internet de quem esta jogando.
    $funcoes = [scriptblock]::Create("function Ler-Dono {${function:Ler-Dono}}; function Outro-Remoto {${function:Outro-Remoto}}")
    $foto.Envio = Start-Job -InitializationScript $funcoes -ScriptBlock ${function:Enviar-Rclone} -ArgumentList $rc, (Join-Path $server '.espelho'), (Remoto-Mundo), $eu, (Dono-Visto), @('--bwlimit', '2M')
}

# Servidor vazio por VAZIO_MINUTOS (config.env; 0 desliga isso): manda stop, que salva e envia o mundo como sempre.
# Pergunta "list" a cada 2 minutos e le a resposta antes da proxima. So vale resposta nova; o "]: " na frente da
# frase impede que o chat se passe pelo servidor.
$vazio = @{ Desde = $null; Respostas = 0 }
function Conferir-Vazio($t) {
    $limite = 0
    if (-not [int]::TryParse($cfg.VAZIO_MINUTOS, [ref]$limite)) { $limite = 30 }
    if ($limite -le 0 -or $t % 4 -gt 1) { return }
    $linhas = @(Select-String -Pattern '\]: There are (\d+) of a max' (Join-Path $server 'logs\latest.log') -ErrorAction SilentlyContinue)
    if ($t % 4 -eq 0) {
        $vazio.Respostas = $linhas.Count
        try { $proc.StandardInput.WriteLine('list') } catch { }
        return
    }
    if ($linhas.Count -le $vazio.Respostas) { return }
    if ($linhas[-1].Matches[0].Groups[1].Value -ne '0') { $vazio.Desde = $null; return }
    if (-not $vazio.Desde) { $vazio.Desde = Get-Date }
    if (((Get-Date) - $vazio.Desde).TotalMinutes -lt $limite) { return }
    Write-Host "Ninguem no servidor ha $limite minutos: desligando."
    $vazio.Desde = $null
    try { $proc.StandardInput.WriteLine('stop') } catch { }
}

# Pedido pela pasta do Drive, para quem nao esta na frente do host: pedido.txt com "reiniciar" ou "desligar".
$pedido = if ($sync) { Join-Path $sync 'pedido.txt' }
$reiniciar = $false
if ($pedido) { Remove-Item $pedido -ErrorAction SilentlyContinue }  # sobra de antes nao vale
function Conferir-Pedido {
    if (-not $pedido -or -not (Test-Path $pedido)) { return }
    $p = "$(Get-Content $pedido -Raw -ErrorAction SilentlyContinue)".Trim()
    if ($p -ne 'reiniciar' -and $p -ne 'desligar') { return }
    Remove-Item $pedido -ErrorAction SilentlyContinue
    Write-Host "Pedido pela pasta do Drive: $p."
    $script:reiniciar = $p -eq 'reiniciar'
    try { $proc.StandardInput.WriteLine('stop') } catch { }
}

# Fica no Drive depois de fechar: quem abriu antes e volta sem internet ve que outro ja jogou (Trava-Alheia). Antes do
# try: o finally ja le este arquivo.
$rcDono = $null
if ($sync) {
    try { Set-Content (Join-Path $sync 'ultimo-host.txt') $eu } catch { Write-Warning 'Nao gravei o ultimo-host.txt na pasta do Drive.' }
    $rcDono = Preparar-Rclone $sync
    Marcar-Aberto $rcDono
}
Push-Location $server
try {
    # 6. Rede: tuneis da Cloudflare e do playit. Quem esta nesta maquina entra por localhost; o resto, pelo tunel.
    # Dentro do try: se algo falhar daqui em diante, o finally desliga os tuneis, devolve o mundo e solta a trava.
    Mostrar-Progresso 'tuneis' 70 'Ligando a conexao'
    $cf = Iniciar-Cloudflare $cfg.SYNC_DIR
    $tunel = Iniciar-Tunel $cfg.SYNC_DIR
    if (-not ($cf -or $tunel)) { Write-Warning 'Nenhum tunel conectou: so esta maquina consegue entrar (localhost).' }
    Write-Host "Iniciando servidor com $($cfg.RAM) de RAM, na janela propria (fechar ela ou digitar stop salva e desliga)."
    # Flags do Aikar: coleta de lixo G1 ajustada para servidor de Minecraft (menos travadas).
    $flags = '-XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1' -split ' '
    # Sem "nogui": a janela do Minecraft server tem campo de comando, e fechar ela no X salva e para.
    # A entrada do java fica com este script: se o jogadores.txt mudar, libera os novos e manda whitelist reload
    # (issue #16). Se o whitelist.json ou o ops.json mudar (/whitelist add ou /op no jogo), copia o nick para a
    # lista antes. Confere a cada 30 s.
    $psi = New-Object Diagnostics.ProcessStartInfo $cfg.JAVA
    $psi.Arguments = (@("-Xms$($cfg.RAM)", "-Xmx$($cfg.RAM)") + $flags + "@libraries/net/neoforged/neoforge/$neo/win_args.txt") -join ' '
    $psi.WorkingDirectory = $server
    $psi.UseShellExecute = $false
    $psi.RedirectStandardInput = $true
    $proc = [Diagnostics.Process]::Start($psi)
    # Quem hospeda e usa o PC junto: o servidor passa na frente dos outros programas.
    try { $proc.PriorityClass = 'AboveNormal' } catch { }
    $wl = Join-Path $PSScriptRoot 'Whitelist.java'
    $datas = { param($arqs) ($arqs | ForEach-Object { if (Test-Path $_) { (Get-Item $_).LastWriteTimeUtc.Ticks } }) -join ',' }
    $jsons = (Join-Path $server 'whitelist.json'), (Join-Path $server 'ops.json')
    $visto = & $datas $lista; $vistoJogo = & $datas $jsons
    # Selo avisado quando o servidor termina de abrir e a cada 10 minutos; foto do mundo a cada 30. O latest.log da
    # sessao anterior ainda tem o "Done": so conta o log escrito depois do start.
    $inicio = Get-Date; $pronto = 0; $voltas = 0
    $wlog = Join-Path $server 'logs\latest.log'
    $mods = Tempo-Carga
    # Abrindo, confere a cada 10 s para a barra andar; depois, a cada 30 s.
    while (-not $proc.WaitForExit($(if ($pronto) { 30000 } else { 10000 }))) {
        $voltas++
        Conferir-Pedido
        if (-not $pronto) {
            if ((Test-Path $wlog) -and (Get-Item $wlog).LastWriteTime -ge $inicio -and (Select-String -Quiet -SimpleMatch 'Done (' $wlog)) {
                $pronto = $voltas
                $durou = [int]((Get-Date) - $inicio).TotalSeconds
                Set-Content (Join-Path $server 'logs\.tempo-mods') $durou
                Mostrar-Progresso 'pronto' 100 'Servidor aberto'
                Avisar-Selo 'ligou'
                # Explosao dropa tudo que quebra (creeper, TNT, cama no Nether). Vale no mundo; reaplicado a cada partida.
                try { foreach ($r in 'mobExplosionDropDecay', 'tntExplosionDropDecay', 'blockExplosionDropDecay') { $proc.StandardInput.WriteLine("gamerule $r false") }; $proc.StandardInput.WriteLine('gamerule playersSleepingPercentage 1'); $proc.StandardInput.WriteLine('gamerule showDeathMessages true') }
                catch { Write-Warning "Nao apliquei as regras de explosao: $($_.Exception.Message)" }
            }
            else {
                # Sem porcentagem no NeoForge: compara com o tempo da ultima vez.
                $s = [math]::Min($mods, [int]((Get-Date) - $inicio).TotalSeconds)
                Mostrar-Progresso 'mods' (75 + [math]::Floor(24 * $s / $mods)) 'Carregando os mods' 0 0 ($mods - $s)
            }
        }
        else {
            $t = $voltas - $pronto
            Conferir-Vazio $t
            if ($t % 20 -eq 0) { Avisar-Selo 'ligado' }
            # Copia da sessao logo ao abrir e a cada 10 minutos, longe da foto da pagina (a cada 30).
            if ($t % 60 -eq 0) { Foto-Github }
            if ($t -eq 1 -or $t % 20 -eq 10) { Foto-Passo -Comecar } else { Foto-Passo }
        }
        $jogo = & $datas $jsons
        if ($jogo -ne $vistoJogo) {
            $vistoJogo = $jogo
            & $cfg.JAVA $wl --do-jogo $lista $server | ForEach-Object { Write-Host $_ }
        }
        $agora = & $datas $lista
        if ($agora -eq $visto) { continue }
        $visto = $agora
        Write-Host 'jogadores.txt mudou: atualizando a whitelist.'
        $saida = @(& $cfg.JAVA $wl $lista $server)
        $saida | ForEach-Object { Write-Host $_ }
        $vistoJogo = & $datas $jsons
        # Sem "op Nick" aqui: o servidor resolve nick offline em minusculas e daria admin a outro UUID.
        if ($saida -like 'Admin (op): *') { Write-Host 'Admin novo vale no proximo start (ou /op Nick no jogo com a pessoa online).' }
        try { $proc.StandardInput.WriteLine('whitelist reload') } catch { Write-Warning "Nao consegui avisar o servidor: $($_.Exception.Message)" }
    }
}
finally {
    Pop-Location
    if (-not $pronto) { Mostrar-Progresso 'erro' 0 'O servidor fechou antes de terminar de abrir' }
    # Quanto durou cada etapa do stop, no iniciar.log.
    $etapa = [Diagnostics.Stopwatch]::StartNew()
    function Mostrar-Tempo($nome) {
        Write-Host ('{0:dd/MM HH:mm} Tempo de {1}: {2:n0} s' -f (Get-Date), $nome, $etapa.Elapsed.TotalSeconds)
        $etapa.Restart()
    }
    [void][Minezada.Energia]::SetThreadExecutionState(2147483648)  # 0x80000000 = volta ao normal
    foreach ($t in $cf, $tunel) { if ($t) { Stop-Process -Id $t.Id -Force -ErrorAction SilentlyContinue } }
    if ($sync -and (Test-Path (Join-Path $sync 'segredos/dispatch.txt'))) {
        & $cfg.JAVA (Join-Path $PSScriptRoot 'Selo.java') $sync 'desligou' | ForEach-Object { Write-Host $_ }
    }
    # Logs da sessao no Drive (logs/AAAAMMDD-HHMM): latest.log, logs da virada do dia (.log.gz), crashes, erros.txt so com WARN/ERROR e tuneis.txt. Guarda as 20 ultimas.
    if ($sync) {
        try {
            $desde = if ($inicio) { $inicio } else { (Get-Date).AddHours(-12) }
            $dl = Join-Path $sync "logs\$(Get-Date -Format yyyyMMdd-HHmm)"
            New-Item -ItemType Directory -Force $dl | Out-Null
            $ll = Join-Path $server 'logs\latest.log'
            if (Test-Path $ll) {
                Copy-Item $ll $dl
                Select-String -Path $ll -Pattern '/(WARN|ERROR|FATAL)\]' | ForEach-Object Line | Set-Content (Join-Path $dl 'erros.txt')
            }
            # Tuneis: so hora, datacenter e queda. O log inteiro tem IP de jogador e token, nao vai para o Drive.
            $rede = @(foreach ($arq in 'playit.log', 'cloudflared.log') {
                    $a = Join-Path $server "logs\$arq"
                    if (Test-Path $a) {
                        switch -Regex (Get-Content $a) {
                            '^(\S+) .*New TCP Client.*data_center_id: (\d+)' { "$($Matches[1]) playit jogador pelo datacenter $($Matches[2])"; continue }
                            '^(\d\S+) +(WARN|ERROR) ' { "$($Matches[1]) playit $($Matches[2])"; continue }
                            '"location":"(\w+)".*"time":"([^"]+)".*Registered tunnel' { "$($Matches[2]) cloudflare ligado em $($Matches[1])"; continue }
                            '"level":"(warn|error)".*"time":"([^"]+)"' { "$($Matches[2]) cloudflare $($Matches[1])" }
                        }
                    }
                })
            if ($rede) { Set-Content (Join-Path $dl 'tuneis.txt') $rede }
            @(Get-ChildItem (Join-Path $server 'crash-reports') -ErrorAction SilentlyContinue) + @(Get-ChildItem $server -Filter 'hs_err_pid*.log') + @(Get-ChildItem (Join-Path $server 'logs') -Filter '*.log.gz' -ErrorAction SilentlyContinue) |
                Where-Object { $_ -and $_.LastWriteTime -ge $desde } | Copy-Item -Destination $dl
            Get-ChildItem (Join-Path $sync 'logs') -Directory | Sort-Object Name -Descending | Select-Object -Skip 20 | Remove-Item -Recurse -Force
            Write-Host "Logs da sessao em $dl"
        }
        catch { Write-Warning "Nao guardei os logs: $($_.Exception.Message)" }
    }
    # Copia da sessao ainda rodando: espera, para as duas nao mexerem no mesmo espelho.
    $etapa.Restart()
    if ($foto.Copia -and -not $foto.Copia.HasExited) { [void]$foto.Copia.WaitForExit(120000) }
    if ($foto.Envio) { [void](Wait-Job $foto.Envio -Timeout 600); Remove-Job $foto.Envio -Force }
    Mostrar-Tempo 'espera da copia em andamento'
    function Guardar-Conflito($outro) {
        $guardado = Join-Path $server "world.conflito-$(Get-Date -Format yyyyMMdd-HHmmss)"
        Move-Item (Join-Path $server 'world') $guardado
        Write-Warning "'$outro' assumiu o servidor. O mundo daqui nao foi enviado, para nao apagar o dele. Guardei em $guardado"
    }
    $outro = Trava-Alheia
    if ($outro) { Guardar-Conflito $outro }
    elseif ($sync) {
        # Espelho: so os arquivos que mudaram (MundoDrive.java); a versao antiga de cada um vai para backups/espelho-*.
        # Com rclone, o espelho fica em server/.espelho e sobe pela API; sem ele (ou se falhar), vai pela pasta do app.
        $ok = $false
        $rc = Preparar-Rclone $sync  # -Rodar e outro processo: prepara de novo
        if ($rc) {
            Write-Host 'Enviando mundo para o Drive (rclone)...'
            & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoDrive.java') enviar $server (Join-Path $server '.espelho') | Out-Host
            $falhou = $LASTEXITCODE
            Mostrar-Tempo 'copia para o espelho'
            $subiu = -not $falhou -and (Enviar-Rclone $rc (Join-Path $server '.espelho') (Remoto-Mundo) $eu (Dono-Visto))
            Mostrar-Tempo 'envio ao Drive'
            if ($subiu) {
                $ok = $true
                # O espelho antigo do app do Drive sai: a copia certa agora e a minezada-mundo.
                Remove-Item -Recurse -Force (Join-Path $sync 'mundo'), (Join-Path $sync 'mundo.lista'), (Join-Path $sync 'mundo.sha256'), (Join-Path $sync 'mundo.dono') -ErrorAction SilentlyContinue
            }
            else {
                $outro = Trava-Alheia
                if ($outro) { Guardar-Conflito $outro } else { Write-Warning 'O rclone falhou; enviando pela pasta do app do Drive.' }
            }
        }
        if (-not $ok -and -not $outro) {
            Write-Host 'Enviando mundo para a pasta sincronizada...'
            & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoDrive.java') enviar $server $sync | Out-Host
            $falhou = $LASTEXITCODE
            Mostrar-Tempo 'copia para a pasta do Drive'
            if (-not $falhou) {
                $ok = $true
                Set-Content (Join-Path $sync 'mundo.sha256') (Get-FileHash (Join-Path $sync 'mundo.lista')).Hash
                # Nome e id da sessao que gravou na pasta do app (Testar-Pasta). Sem BOM: o iniciar.sh le o mesmo arquivo.
                [IO.File]::WriteAllText((Join-Path $sync 'mundo.dono'), ((Dono-Visto) -replace '^(\S+) .* (\S+)$', '$1 $2') + "`n")
            }
        }
        if ($outro) { }
        elseif (-not $ok) {
            Write-Warning "Falha ao enviar o mundo. Trava mantida em $eu; rode de novo nesta maquina."
        }
        else {
            # O mundo.tar.gz de antes do espelho vira backup (o Drive so renomeia); sessao-atual e de versoes antigas.
            $bk = Join-Path $sync 'backups'
            New-Item -ItemType Directory -Force $bk | Out-Null
            if (Test-Path $estado) {
                $antes = (Get-Item $estado).LastWriteTime.ToString('yyyyMMdd-HHmm')
                Move-Item -Force $estado (Join-Path $bk "mundo-$antes.tar.gz")
            }
            Remove-Item (Join-Path $bk 'sessao-atual.tar.gz') -ErrorAction SilentlyContinue
            # Antes da trava: quem espera a trava sumir ja encontra o remoto fechado.
            if ($rc -and -not (Gravar-Dono $rc 'fechado')) { Write-Warning "Nao gravei no Drive que o servidor fechou. Se outro host disser que '$eu' esta ativo, abra nele com -Forcar." }
            Remove-Item $lock
            Write-Host 'Pronto. Outro host ja pode iniciar.'
            # Depois da trava: ao GitHub vai so o que mudou desde a copia completa do dia. Sem rclone, o server/.espelho
            # ainda nao tem o fim da sessao.
            if (Test-Path (Join-Path $sync 'segredos/github.txt')) {
                if (-not $rc) {
                    & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoDrive.java') enviar $server (Join-Path $server '.espelho') | Out-Host
                    Mostrar-Tempo 'copia para o espelho'
                }
                & $cfg.JAVA (Join-Path $PSScriptRoot 'MundoGithub.java') (Join-Path $server '.espelho') $sync | ForEach-Object { Write-Host $_ }
                Mostrar-Tempo 'envio ao GitHub'
            }
        }
    }
}

# Reiniciar: so depois do mundo enviado (trava solta). Abre o iniciar do comeco, que atualiza o repo e o pack.
if ($reiniciar -and -not (Test-Path $lock)) {
    $env:MINEZADA_REEXEC = $null
    Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`""
}
