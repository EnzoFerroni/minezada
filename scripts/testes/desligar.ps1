# Testa o desligar do iniciar.ps1 (etapa -Rodar) em pastas falsas: fechar normal envia o mundo e solta a trava; se outro
# host assumiu, aberto ou ja fechado, o mundo daqui fica guardado e nada e enviado. O servidor e um Java que so sai.
$ErrorActionPreference = 'Stop'
$repo = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$neo = [regex]::Match((Get-Content (Join-Path $repo 'modpack/pack/pack.toml') -Raw), 'neoforge = "(.+?)"').Groups[1].Value
$falhas = 0
function Conferir($nome, $ok) {
    if ($ok) { Write-Host "ok   $nome" } else { Write-Host "FALHA $nome"; $script:falhas++ }
}

foreach ($caso in 'normal', 'aberto', 'fechado') {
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
    # O outro host assume com o servidor daqui ligado, por isso quem troca os arquivos e o servidor falso.
    Set-Content (Join-Path $t 'Falso.java') @'
import java.nio.file.*;
public class Falso {
    public static void main(String[] a) throws Exception {
        Path s = Path.of(a[1]);
        if (!Files.readString(s.resolve("ultimo-host.txt")).strip().equals(System.getenv("COMPUTERNAME"))) System.exit(9);
        if (a[0].equals("aberto")) Files.writeString(s.resolve("host.lock"), "OUTRO\n");
        if (a[0].equals("fechado")) Files.delete(s.resolve("host.lock"));
        if (!a[0].equals("normal")) Files.writeString(s.resolve("ultimo-host.txt"), "OUTRO\n");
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
    $enviou = Test-Path (Join-Path $sync 'mundo.lista')
    $guardado = @(Get-ChildItem $server -Directory -Filter 'world.conflito-*')
    Conferir "${caso}: o servidor falso rodou" (Test-Path (Join-Path $server 'rodou.txt'))
    if ($caso -eq 'normal') {
        Conferir 'normal: enviou o mundo' $enviou
        Conferir 'normal: soltou a trava' (-not $trava)
        Conferir 'normal: mundo continua no lugar' ((Test-Path (Join-Path $server 'world/level.dat')) -and -not $guardado)
    }
    else {
        Conferir "${caso}: nao enviou o mundo" (-not $enviou)
        Conferir "${caso}: trava do outro intacta" ($trava -eq $(if ($caso -eq 'aberto') { 'OUTRO' } else { '' }))
        Conferir "${caso}: mundo daqui guardado" ($guardado.Count -eq 1 -and (Test-Path (Join-Path $guardado[0].FullName 'region/r.0.0.mca')) -and -not (Test-Path (Join-Path $server 'world')))
        Conferir "${caso}: avisou quem assumiu" ($saida -match "'OUTRO' assumiu")
    }
    if ($falhas -gt $antes) { Write-Host $saida }
    Remove-Item -Recurse -Force $t
}
if ($falhas) { throw "$falhas falha(s)" }
Write-Host 'Tudo certo.'
