# Mede o FPS de cada perfil de grafico em uma copia da instancia Minezada (MinezadaBench) com o mod Governor.
# Uso: scripts/benchmark.ps1 [-Rodadas 2] [-Perfis '1 - Minimo','3 - Medio'] [-Memoria 6144]
# Resultado: <scratch>/bench/resultado.csv (uma linha por perfil e rodada).
param(
    [int]$Rodadas = 2,
    [string[]]$Perfis,
    [int]$Memoria = 0,
    [string]$JavaExtra = '',
    [string]$Nome = '',
    [string]$Saida = (Join-Path $env:TEMP 'minezada-bench')
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$prism = Join-Path $env:APPDATA 'PrismLauncher'
$orig = Join-Path $prism 'instances/Minezada'
$inst = Join-Path $prism 'instances/MinezadaBench'
$mc = Join-Path $inst '.minecraft'
$gov = 'https://edge.forgecdn.net/files/9107/414/governor-neoforge-1.21.1-0.5.0.jar'
$govSha1 = 'F9E95F44427782D98819FFFB944BC5E639BF12C7'
$mundo = 'bench'

if (Get-Process javaw, java -ErrorAction SilentlyContinue) { throw 'Tem java aberto (jogo ou servidor). Feche antes.' }
New-Item -ItemType Directory -Force $Saida | Out-Null
# Navegadores pesam na RAM e na GPU: fecha antes de medir.
Get-Process brave, chrome, msedge, firefox -ErrorAction SilentlyContinue | ForEach-Object { $_.CloseMainWindow() | Out-Null }

# Copia da instancia sem saves, logs e dados do servidor. Sem PreLaunchCommand: o minezada.ps1 nao mexe na copia.
if (-not (Test-Path $mc)) {
    Write-Host 'Copiando a instancia...'
    robocopy $orig $inst /E /NFL /NDL /NJH /NJS /XD saves logs crash-reports Distant_Horizons_server_data xaero screenshots | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy falhou ($LASTEXITCODE)" }
}
$cfg = Join-Path $inst 'instance.cfg'
# Troca chaves do instance.cfg sempre dentro de [General]: o Prism ignora o que fica em outra secao.
function Set-Geral([string]$tirar, [string[]]$por) {
    $l = @(Get-Content $cfg | Where-Object { $_ -notmatch "^($tirar)=" })
    $i = [array]::IndexOf($l, '[General]')
    Set-Content $cfg ($l[0..$i] + $por + $l[($i + 1)..($l.Count - 1)]) -Encoding ASCII
}
Set-Geral 'PreLaunchCommand|OverrideCommands|name' 'name=MinezadaBench'
if ($Memoria) { Set-Geral 'MaxMemAlloc|OverrideMemory' 'OverrideMemory=true', "MaxMemAlloc=$Memoria" }

$jar = Join-Path $mc 'mods/governor-neoforge-1.21.1-0.5.0.jar'
if (-not (Test-Path $jar)) { Invoke-WebRequest $gov -OutFile $jar }
if ((Get-FileHash $jar -Algorithm SHA1).Hash -ne $govSha1) { Remove-Item $jar; throw 'SHA1 do Governor nao confere' }

# Mundo: copia do mundo do Drive (nunca o original).
$save = Join-Path $mc "saves/$mundo"
if (-not (Test-Path $save)) {
    # Mundo do Drive: a pasta vem do SYNC_DIR do config.env (o mesmo do iniciar).
    $sync = (Select-String -Path (Join-Path $root 'config.env') -Pattern '^SYNC_DIR="?([^"]*)"?' -ErrorAction SilentlyContinue).Matches.Groups[1].Value
    $tar = if ($sync) { Get-Item (Join-Path $sync 'mundo.tar.gz') -ErrorAction SilentlyContinue }
    if (-not $tar) { throw 'Sem mundo.tar.gz: confira o SYNC_DIR no config.env' }
    $tmp = Join-Path $Saida 'mundo'
    New-Item -ItemType Directory -Force $tmp | Out-Null
    tar -xzf $tar.FullName -C $tmp
    $lvl = Get-ChildItem $tmp -Recurse -Filter level.dat | Select-Object -First 1
    New-Item -ItemType Directory -Force (Split-Path $save) | Out-Null
    Move-Item $lvl.DirectoryName $save
    # Sem playerdata o jogador nasce no spawn, dentro da area pre-gerada (senao o jogo gera chunk durante a medida).
    Remove-Item (Join-Path $save 'playerdata') -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $tmp
}

$todos = Get-ChildItem (Join-Path $root 'modpack/arquivos/options-profiles') -Directory | Sort-Object Name
if ($Perfis) { $todos = $todos | Where-Object { $Perfis -contains $_.Name } }
$opt = Join-Path $mc 'options.txt'
$exe = Join-Path $env:LOCALAPPDATA 'Programs/PrismLauncher/prismlauncher.exe'
$resultado = Join-Path $Saida 'resultado.csv'
$bench = Join-Path $mc 'governor-bench'

foreach ($r in 1..$Rodadas) {
    foreach ($p in $todos) {
        # Tag so com letras e numeros: espaco quebra o argumento do Java.
        $tag = ($p.Name + $Nome -replace '[^A-Za-z0-9]+', '') + "-r$r"
        # Aplica o perfil: troca as chaves do options.txt e copia o iris.properties.
        $novo = @{}
        Get-Content (Join-Path $p.FullName 'options.txt') | ForEach-Object { $k, $v = $_ -split ':', 2; $novo[$k] = $v }
        # Sem teto: mede quanto sobra em cada perfil.
        $novo['maxFps'] = '260'; $novo['enableVsync'] = 'false'
        # Le em UTF-8: lendo em ANSI, nome de pacote com acento dobra de tamanho a cada rodada.
        $atual = Get-Content $opt -Encoding UTF8 | ForEach-Object { $k = ($_ -split ':', 2)[0]; if ($novo.ContainsKey($k)) { "${k}:$($novo[$k])"; $novo.Remove($k) } else { $_ } }
        $atual += $novo.GetEnumerator() | ForEach-Object { "$($_.Key):$($_.Value)" }
        # Sem BOM: com BOM a linha version: nao e lida e o jogo abre a tela de acessibilidade.
        [IO.File]::WriteAllLines($opt, [string[]]$atual, (New-Object Text.UTF8Encoding $false))
        Copy-Item (Join-Path $p.FullName 'iris.properties') (Join-Path $mc 'config/iris.properties') -Force

        $sum = Join-Path $bench "summary-$tag.json"
        Remove-Item $sum -ErrorAction SilentlyContinue
        # O Prism nao repassa JAVA_TOOL_OPTIONS: o Governor vai pelos JvmArgs da instancia.
        Set-Geral 'OverrideJavaArgs|JvmArgs' 'OverrideJavaArgs=true', "JvmArgs=$JavaExtra -Dgovernor.bench=true -Dgovernor.bench.tag=$tag".Trim()
        # Prism aberto nao herda a variavel nova.
        Get-Process prismlauncher -ErrorAction SilentlyContinue | Stop-Process -Force
        Write-Host "$(Get-Date -Format HH:mm:ss) $tag"
        Start-Process $exe -ArgumentList '--launch', 'MinezadaBench', '--world', $mundo
        $limite = (Get-Date).AddMinutes(8)
        while (-not (Test-Path $sum) -and (Get-Date) -lt $limite) { Start-Sleep 5 }
        Start-Sleep 3
        Get-Process javaw, java -ErrorAction SilentlyContinue | ForEach-Object { $_.CloseMainWindow() | Out-Null }
        Start-Sleep 15
        Get-Process javaw, java -ErrorAction SilentlyContinue | Stop-Process -Force
        if (-not (Test-Path $sum)) { Write-Warning "$tag sem resultado"; continue }
        $j = Get-Content $sum -Raw | ConvertFrom-Json
        [pscustomobject]@{ perfil = $p.Name + $Nome; rodada = $r; fps = $j.mean_fps; low1 = $j.one_percent_low_fps; p99_ms = $j.p99_ms
            max_ms = $j.max_ms; heap_mb = $j.context.heap_used_mb; gc_pct = $j.context.gc_paused_pct_of_run; chunks = $j.context.chunk_gate } |
            Export-Csv $resultado -Append -NoTypeInformation -Encoding UTF8
    }
}
Get-Process prismlauncher -ErrorAction SilentlyContinue | Stop-Process -Force
Write-Host "Pronto: $resultado"
