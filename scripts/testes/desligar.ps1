# Testa o desligar do iniciar.ps1 (etapa -Rodar) em pastas falsas: fechar normal envia o mundo e solta a trava; se outro
# host assumiu, aberto ou ja fechado, o mundo daqui fica guardado e nada e enviado. O servidor e um Java que so sai.
# Casos remoto-*: rclone de verdade com uma pasta no lugar do Drive, e a pasta do app atrasada (so o remoto sabe do outro).
$ErrorActionPreference = 'Stop'
$repo = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$neo = [regex]::Match((Get-Content (Join-Path $repo 'modpack/pack/pack.toml') -Raw), 'neoforge = "(.+?)"').Groups[1].Value
$falhas = 0
$rclone = Join-Path ([IO.Path]::GetTempPath()) "minezada-rclone-$PID"
function Conferir($nome, $ok) {
    if ($ok) { Write-Host "ok   $nome" } else { Write-Host "FALHA $nome"; $script:falhas++ }
}

foreach ($caso in 'normal', 'aberto', 'fechado', 'remoto-normal', 'remoto-aberto', 'remoto-fechado') {
    $t = Join-Path ([IO.Path]::GetTempPath()) "minezada-desligar-$caso-$PID"
    $sync = Join-Path $t 'drive'; $server = Join-Path $t 'server'
    $libs = Join-Path $server "libraries/net/neoforged/neoforge/$neo"
    New-Item -ItemType Directory -Force (Join-Path $t 'modpack/pack'), $sync, $libs, (Join-Path $server 'world/region'), (Join-Path $server 'logs') | Out-Null
    Copy-Item (Join-Path $repo 'scripts') $t -Recurse
    Copy-Item (Join-Path $repo 'modpack/pack/pack.toml') (Join-Path $t 'modpack/pack')
    Set-Content (Join-Path $t 'config.env') @('RAM=256M', "SYNC_DIR=`"$sync`"", 'JAVA=java', 'SEM_DRIVE=1')
    Set-Content (Join-Path $server 'world/level.dat') 'mundo daqui'
    Set-Content (Join-Path $server 'world/region/r.0.0.mca') 'terreno daqui'
    Set-Content (Join-Path $sync 'host.lock') $env:COMPUTERNAME
    $remoto = $caso -like 'remoto-*'
    $env:MUNDO_REMOTO = (Join-Path $t 'remoto/mundo') -replace '\\', '/'
    New-Item -ItemType Directory -Force $env:MUNDO_REMOTO | Out-Null
    if ($remoto) {
        New-Item -ItemType Directory -Force (Join-Path $sync 'segredos') | Out-Null
        Set-Content (Join-Path $sync 'segredos/rclone.conf') ''
        # Baixado no primeiro caso: os outros usam a copia.
        if (Test-Path $rclone) { New-Item -ItemType Directory -Force (Join-Path $t 'tools') | Out-Null; Copy-Item $rclone (Join-Path $t 'tools/rclone') -Recurse }
    }
    # O outro host assume com o servidor daqui ligado, por isso quem troca os arquivos e o servidor falso.
    Set-Content (Join-Path $t 'Falso.java') @'
import java.nio.file.*;
public class Falso {
    public static void main(String[] a) throws Exception {
        Path s = Path.of(a[1]);
        if (!Files.readString(s.resolve("ultimo-host.txt")).strip().equals(System.getenv("COMPUTERNAME"))) System.exit(9);
        Path dono = Path.of(System.getenv("MUNDO_REMOTO") + "-dono.txt");
        if (a[0].startsWith("remoto-") && !Files.readString(dono).startsWith(System.getenv("COMPUTERNAME") + " aberto ")) System.exit(8);
        if (a[0].equals("remoto-aberto") || a[0].equals("remoto-fechado")) Files.writeString(dono, "OUTRO " + a[0].substring(7) + " 9\n");
        if (a[0].equals("aberto")) Files.writeString(s.resolve("host.lock"), "OUTRO\n");
        if (a[0].equals("fechado")) Files.delete(s.resolve("host.lock"));
        if (a[0].equals("aberto") || a[0].equals("fechado")) Files.writeString(s.resolve("ultimo-host.txt"), "OUTRO\n");
        Files.writeString(Path.of("rodou.txt"), a[0]);
    }
}
'@
    Set-Content (Join-Path $libs 'win_args.txt') ('"{0}" {1} "{2}"' -f ((Join-Path $t 'Falso.java') -replace '\\', '/'), $caso, ($sync -replace '\\', '/'))

    $ErrorActionPreference = 'Continue'  # avisos do filho no stderr nao podem parar o teste
    $saida = & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $t 'scripts/iniciar.ps1') -Rodar 2>&1 | Out-String
    $ErrorActionPreference = 'Stop'
    $antes = $falhas
    $trava = "$(Get-Content (Join-Path $sync 'host.lock') -Raw -ErrorAction SilentlyContinue)".Trim()
    $enviou = (Test-Path (Join-Path $sync 'mundo.lista')) -or (Test-Path "$env:MUNDO_REMOTO/mundo.lista")
    $dono = "$(Get-Content "$env:MUNDO_REMOTO-dono.txt" -ErrorAction SilentlyContinue)"
    $guardado = @(Get-ChildItem $server -Directory -Filter 'world.conflito-*')
    Conferir "${caso}: o servidor falso rodou" (Test-Path (Join-Path $server 'rodou.txt'))
    if ($caso -like '*normal') {
        Conferir "${caso}: enviou o mundo" $enviou
        Conferir "${caso}: soltou a trava" (-not $trava)
        if ($remoto) { Conferir "${caso}: fechou no remoto" ($dono -like "$env:COMPUTERNAME fechado *") }
        Conferir "${caso}: mundo continua no lugar" ((Test-Path (Join-Path $server 'world/level.dat')) -and -not $guardado)
    }
    else {
        Conferir "${caso}: nao enviou o mundo" (-not $enviou)
        Conferir "${caso}: trava do outro intacta" ($trava -eq $(if ($remoto) { $env:COMPUTERNAME } elseif ($caso -eq 'aberto') { 'OUTRO' } else { '' }))
        if ($remoto) { Conferir "${caso}: dono no remoto intacto" ($dono -like 'OUTRO *') }
        Conferir "${caso}: mundo daqui guardado" ($guardado.Count -eq 1 -and (Test-Path (Join-Path $guardado[0].FullName 'region/r.0.0.mca')) -and -not (Test-Path (Join-Path $server 'world')))
        Conferir "${caso}: avisou quem assumiu" ($saida -match "'OUTRO' assumiu")
    }
    if ($falhas -gt $antes) { Write-Host $saida }
    if ($remoto -and -not (Test-Path $rclone)) { Copy-Item (Join-Path $t 'tools/rclone') $rclone -Recurse }
    Remove-Item -Recurse -Force $t
}
# Abertura: o dono lido do host.lock, corrigido pelo remoto.
$ast = [Management.Automation.Language.Parser]::ParseFile((Join-Path $repo 'scripts/iniciar.ps1'), [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -in 'Ler-Dono', 'Outro-Remoto', 'Dono-Visto', 'Conferir-Dono', 'Remoto-Mundo' }, $true)) { . ([scriptblock]::Create($f.Extent.Text)) }
$t = Join-Path ([IO.Path]::GetTempPath()) "minezada-dono-$PID"; $server = $t; $eu = 'EU'; $env:MUNDO_REMOTO = "$t/mundo"
New-Item -ItemType Directory -Force $t | Out-Null
$exe = Join-Path $rclone 'rclone.exe'
$rc = @($exe, '--config', (Join-Path $t 'rclone.conf'))
$WarningPreference = 'SilentlyContinue'
Conferir 'abertura: remoto vazio nao muda nada' ((Conferir-Dono $rc 'EU') -eq 'EU')
Set-Content "$t/.dono-visto" 'EU aberto 1'
Set-Content "$t/mundo-dono.txt" 'OUTRO aberto 2'
Conferir 'abertura: outro aberto depois da queda daqui' ((Conferir-Dono $rc 'EU') -eq 'OUTRO')
Conferir 'abertura: trava do outro ainda nao sincronizou' ((Conferir-Dono $rc '') -eq 'OUTRO')
Set-Content "$t/mundo-dono.txt" 'OUTRO fechado 2'
Conferir 'abertura: outro ja fechou, baixa o mundo' ((Conferir-Dono $rc 'EU') -eq '')
Set-Content "$t/.dono-visto" 'OUTRO fechado 2'
Conferir 'abertura: queda depois do outro, mundo daqui' ((Conferir-Dono $rc 'EU') -eq 'EU')
Conferir 'abertura: sem internet nao muda nada' ((Conferir-Dono @($exe, '--config', "$t/rclone.conf", '--opcao-que-nao-existe') 'EU') -eq 'EU')
Remove-Item -Recurse -Force $t, $rclone
if ($falhas) { throw "$falhas falha(s)" }
Write-Host 'Tudo certo.'
exit 0  # o ultimo caso deixa o codigo de erro do rclone
