# Testa o trecho do Java 25 do jogar.ps1 em pastas falsas: baixa e liga; nao baixa de novo; checksum errado volta ao Java do launcher.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$txt = [IO.File]::ReadAllText((Join-Path $PSScriptRoot '../../jogar.ps1'))
$ini = $txt.IndexOf('# Java 25 do jogo'); $fim = $txt.IndexOf('# 4. Atalho opcional')
if ($ini -lt 0 -or $fim -lt $ini) { throw 'trecho do Java 25 nao achado no jogar.ps1' }
$trecho = $txt.Substring($ini, $fim - $ini)
$d = Join-Path ([IO.Path]::GetTempPath()) "minezada-teste-java-Jo$([char]0xE3)o-$PID"  # com acento, como um nome de usuario
$dados = "$d\PrismLauncher"; $inst = "$dados\instances\Minezada"; $arq = "$inst\instance.cfg"
New-Item -ItemType Directory -Force $inst | Out-Null
$base = '[General]', 'MaxMemAlloc=6144', 'name=Minezada', '[UI]', 'x=1'
function Conferir($nome, $ok) { if (-not $ok) { Write-Host "FALHOU: $nome"; $script:falhas++ } else { Write-Host "ok: $nome" } }
$falhas = 0
try {
    [IO.File]::WriteAllLines($arq, [string[]]$base)
    . ([scriptblock]::Create($trecho))
    $l = [IO.File]::ReadAllLines($arq)
    $caminho = ($l -match '^JavaPath=') -replace '^JavaPath=', ''
    Conferir 'Java 25 ligado dentro de [General]' ([array]::IndexOf($l, "JavaPath=$caminho") -lt [array]::IndexOf($l, '[UI]') -and (Test-Path -LiteralPath "$caminho"))
    Conferir 'opcoes do Java 25 gravadas' ($l -contains 'JvmArgs=-XX:+UseCompactObjectHeaders -XX:+UseStringDeduplication')
    Conferir 'resto do instance.cfg igual' (-not (Compare-Object $base @($l | Where-Object { $_ -in $base })))
    $hora = (Get-Item $javaw).LastWriteTime; $criada = (Get-Item $javaDir).CreationTime
    . ([scriptblock]::Create($trecho))
    Conferir 'segunda vez: nao baixa de novo nem repete linha' ((Get-Item $javaw).LastWriteTime -eq $hora -and (Get-Item $javaDir).CreationTime -eq $criada -and @([IO.File]::ReadAllLines($arq) -match '^JavaPath=').Count -eq 1)
    . ([scriptblock]::Create(($trecho -replace "javaVersao = '[^']+'", "javaVersao = '0.0.0+1'"))) 3>$null
    Conferir 'versao nova nao baixou: o Java 25 que ja funciona continua' (@([IO.File]::ReadAllLines($arq) -match '^JavaPath=.*minezada-25').Count -eq 1)
    Remove-Item -Recurse -Force $javaDir
    . ([scriptblock]::Create(($trecho -replace "javaSha = '\w+'", "javaSha = 'errado'"))) 3>$null
    $l = [IO.File]::ReadAllLines($arq)
    Conferir 'checksum errado: volta ao Java do launcher, sem opcoes novas' (-not ($l -match '^(JavaPath|JvmArgs|AutomaticJava|OverrideJava)') -and -not (Test-Path $javaw))
}
finally { Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue }
if ($falhas) { exit 1 }
