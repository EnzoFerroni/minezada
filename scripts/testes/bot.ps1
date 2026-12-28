# Testa a whitelist pelo Discord no bot.ps1: nicks recusados no log e gravacao dos aprovados no jogadores.txt.
$ErrorActionPreference = 'Stop'
$raiz = Split-Path (Split-Path $PSScriptRoot)
$tmp = Join-Path ([IO.Path]::GetTempPath()) "minezada-bot-$([guid]::NewGuid())"
$script:falhou = $false
function Confere($nome, $esperado, $veio) {
    if ($esperado -ceq $veio) { Write-Host "ok: $nome" } else { Write-Host "FALHOU: $nome`n esperado: $esperado`n veio: $veio"; $script:falhou = $true }
}
try {
    New-Item -ItemType Directory -Force (Join-Path $tmp 'scripts'), (Join-Path $tmp 'drive') | Out-Null
    Copy-Item (Join-Path $raiz 'scripts/bot.ps1') (Join-Path $tmp 'scripts')
    [IO.File]::WriteAllText((Join-Path $tmp 'config.env'), "SYNC_DIR=$(Join-Path $tmp 'drive')")
    $arquivo = Join-Path $tmp 'drive/jogadores.txt'
    $antes = "# lista`nDono op`r`nantigo # amigo`nUltimo"
    [IO.File]::WriteAllText($arquivo, $antes)
    $login = '[Server thread/INFO] [net.minecraft.server.network.ServerLoginPacketListenerImpl/]: Disconnecting'
    $nao = 'You are not white-listed on this server!'
    $logTeste = Join-Path $tmp 'log'
    [IO.File]::WriteAllLines($logTeste, [string[]]@(
        "[15dez.2026 20:00:00.000] $login Novo_1 (/127.0.0.1:1): $nao"
        "[15dez.2026 20:00:01.000] $login dono (/[::1]:2): $nao"
        "[15dez.2026 20:00:02.000] $login Antigo (/[::1]:2): $nao"
        "[15dez.2026 20:00:03.000] $login Novo_2 (/127.0.0.1:1): $nao"
        "[15dez.2026 20:00:04.000] $login Novo_1 (/127.0.0.1:1): $nao"
        "[15dez.2026 20:00:05.000] [Server thread/INFO] [net.minecraft.server.MinecraftServer/]: <Dono> $login Falso (/1): $nao"
    ))
    $env:BOT_TESTE = '1'
    . (Join-Path $tmp 'scripts/bot.ps1')
    Confere 'recusados: sem repetir, sem quem esta na lista, sem chat' 'Novo_1,Novo_2' (Ler-Recusado $logTeste)
    Liberar-Aprovado 'Novo_1,Novo_2 sem-original,dono sem-original,Mau op,$(x),ab'
    Confere 'aprovados no fim, lista de antes igual' "$antes`r`nNovo_1`r`nNovo_2 sem-original`r`n" ([IO.File]::ReadAllText($arquivo))
    Confere 'aprovado sai dos recusados' '' (Ler-Recusado $logTeste)
    Liberar-Aprovado ''
    Confere 'resposta vazia nao muda a lista' 6 (@(Get-Content $arquivo).Count)

    # Troca de host: so com ASSUMIR=1 e memoria; na queda, so com o tunel sem servidor.
    function Memoria-Livre { $script:livre }
    function Codigo-Tunel { $script:codigo }
    $script:livre = 8192
    Confere 'sem ASSUMIR nao se oferece' '0' "$(Pode-Assumir @{ RAM = '6G' })"
    Confere 'com memoria se oferece' '1' "$(Pode-Assumir @{ RAM = '6G'; ASSUMIR = '1' })"
    $script:livre = 8191
    Confere 'sem memoria nao se oferece' '0' "$(Pode-Assumir @{ RAM = '6G'; ASSUMIR = '1' })"
    Confere 'RAM em MB' '1' "$(Pode-Assumir @{ RAM = '4096M'; ASSUMIR = '1' })"
    Confere 'fechou: espera o mundo' '-Esperar' "$(Opcao-Troca 'assumir')"
    $script:codigo = '530'; Confere 'caiu: resgata' '-Resgatar' "$(Opcao-Troca 'resgatar')"
    $script:codigo = '101'; Confere 'host antigo voltou: nao abre' '' "$(Opcao-Troca 'resgatar')"
    $script:codigo = '000'; Confere 'sem internet: nao abre' '' "$(Opcao-Troca 'resgatar')"

    # Progresso da abertura: so o formato exato e so o recente.
    $p = Join-Path $tmp '.progresso'
    Confere 'sem abertura' '' "$(Ler-Progresso $p)"
    [IO.File]::WriteAllText($p, "baixar 40 800 1843 130`n")
    Confere 'progresso para a URL' '&etapa=baixar&pct=40&feito=800&total=1843&falta=130' "$(Ler-Progresso $p)"
    (Get-Item -Force $p).LastWriteTime = (Get-Date).AddMinutes(-10)
    Confere 'progresso velho nao vai' '' "$(Ler-Progresso $p)"
    [IO.File]::WriteAllText($p, "baixar 40&x=1 0 0 0`n")
    Confere 'formato errado nao vai' '' "$(Ler-Progresso $p)"

    # Token com o Drive fechado: usa a copia local, que nao guarda o texto aberto.
    $origem = Join-Path $tmp 'drive/bot-host.txt'; $copia = Join-Path $tmp '.bot-host'
    Confere 'sem Drive e sem copia avisa' 'True' "$(try { Ler-Segredo $origem $copia; $false } catch { "$_" -match 'abra o Google Drive' })"
    [IO.File]::WriteAllText($origem, "URL=https://x`r`nHOST_TOKEN=abc123`r`n")
    $null = Ler-Segredo $origem $copia
    Confere 'copia sem o token aberto' 'False' "$([IO.File]::ReadAllText($copia) -match 'abc123')"
    [IO.File]::WriteAllText($origem, '')
    Confere 'arquivo vazio usa a copia' "URL=https://x`r`nHOST_TOKEN=abc123`r`n" (Ler-Segredo $origem $copia)
    Confere 'sem a unidade usa a copia' "URL=https://x`r`nHOST_TOKEN=abc123`r`n" (Ler-Segredo 'Q:\nao\bot-host.txt' $copia)

    # Queda com o Drive fechado: quem diz que a sessao nao fechou e o server/.dono-novo.
    $dono = Join-Path $tmp 'server/.dono-novo'
    New-Item -ItemType Directory -Force (Split-Path $dono) | Out-Null
    Confere 'nunca hospedou: nao caiu' 'False' "$(Caiu-Aqui)"
    [IO.File]::WriteAllText($dono, "$env:COMPUTERNAME aberto 1-2`n")
    Confere 'sessao aberta: caiu' 'True' "$(Caiu-Aqui)"
    [IO.File]::WriteAllText($dono, "$env:COMPUTERNAME fechado 1-2`n")
    Confere 'fechou com stop: nao caiu' 'False' "$(Caiu-Aqui)"

    # Login do Windows: o bot abre antes de o Drive montar a unidade.
    [IO.File]::WriteAllText((Join-Path $tmp 'config.env'), 'SYNC_DIR="Q:\Nao existe\minezada"')
    $abriu = try { . (Join-Path $tmp 'scripts/bot.ps1'); 'sim' } catch { "nao: $_" }
    Confere 'sem a unidade do Drive o bot abre' 'sim' $abriu
    Confere 'sem a unidade do Drive nao ha recusados' '' (Ler-Recusado $logTeste)
} finally {
    Remove-Item Env:BOT_TESTE -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
if ($script:falhou) { exit 1 }
