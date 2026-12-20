# Testa a comparacao de versoes e faixas do montar-pack.ps1 (conferencia das dependencias dos jars).
# Uso: powershell -ExecutionPolicy Bypass -File scripts/testes/versoes.ps1
$ErrorActionPreference = 'Stop'
$arq = Join-Path $PSScriptRoot '..\montar-pack.ps1'
$ast = [Management.Automation.Language.Parser]::ParseFile($arq, [ref]$null, [ref]$null)
$ast.FindAll({ param($n) $n -is [Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -in 'Comparar-Versao', 'Na-Faixa', 'Maduras' }, $true) |
    ForEach-Object { Invoke-Expression $_.Extent.Text }

$erros = 0
function Conferir($nome, $obtido, $esperado) {
    if ($obtido -ne $esperado) { Write-Host "FALHOU: $nome (deu $obtido, esperado $esperado)"; $script:erros++ }
}
Conferir '1.0.82+mc1.21.1 = 1.0.82' (Comparar-Versao '1.0.82+mc1.21.1' '1.0.82') 0
Conferir 'beta.48 < beta.53' (Comparar-Versao '1.1.0-beta.48' '1.1.0-beta.53') -1
Conferir '1.10 > 1.9' (Comparar-Versao '1.10' '1.9') 1
Conferir '1.0 = 1' (Comparar-Versao '1.0' '1') 0
Conferir '1.0-beta < 1.0' (Comparar-Versao '1.0-beta' '1.0') -1
Conferir '1.0.1 > 1.0-rc1' (Comparar-Versao '1.0.1' '1.0-rc1') 1
Conferir 'alpha < rc' (Comparar-Versao '2.0-alpha' '2.0-rc') -1
Conferir '1.21.1-3.8.5 > 1.21-2.29.17' (Comparar-Versao '1.21.1-3.8.5' '1.21-2.29.17') 1
Conferir 'beta.53 em [1.1.0-beta.53,)' (Na-Faixa '1.1.0-beta.53' '[1.1.0-beta.53,)') $true
Conferir 'beta.48 fora de [1.1.0-beta.53,)' (Na-Faixa '1.1.0-beta.48' '[1.1.0-beta.53,)') $false
Conferir 'limite aberto' (Na-Faixa '2.0' '[1.0,2.0)') $false
Conferir 'limite fechado' (Na-Faixa '2.0' '[1.0,2.0]') $true
Conferir 'exata' (Na-Faixa '1.5' '[1.5]') $true
Conferir 'varias faixas' (Na-Faixa '3.1' '[1,2),[3,4)') $true
Conferir 'qualquer' (Na-Faixa '9' '*') $true
Conferir 'versao solta aceita tudo' (Na-Faixa '0.1' '1.0') $true
Conferir 'espaco na faixa' (Na-Faixa '21.1.215' '[21.1.0, 22)') $true
# Trava de 7 dias: datas em texto (Modrinth no PS 5.1) e em DateTime (PS 7).
$diasMin = 7
$agora = [DateTime]::UtcNow
$lista = @([pscustomobject]@{ id = 'nova'; d = $agora.AddDays(-2).ToString('o') }, [pscustomobject]@{ id = 'quase'; d = $agora.AddDays(-6.9) },
    [pscustomobject]@{ id = 'velha'; d = $agora.AddDays(-7.1).ToString('o') }, [pscustomobject]@{ id = 'antiga'; d = $agora.AddDays(-90) })
Conferir 'so as de 7 dias ou mais' (@(Maduras $lista 'd' 'id' $null 'teste').id -join ',') 'velha,antiga'
Conferir 'a que o pack ja usa fica' (@(Maduras $lista 'd' 'id' 'nova' 'teste').id -join ',') 'nova,velha,antiga'
Conferir 'so versao nova: nada serve' @(Maduras $lista[0] 'd' 'id' $null 'teste').Count 0
$semData = try { [void](Maduras @([pscustomobject]@{ id = 'x'; d = $null }) 'd' 'id' $null 'teste'); 'passou' } catch { 'parou' }
Conferir 'sem data a montagem para' $semData 'parou'
if ($erros) { exit 1 }
Write-Host 'versoes: ok'
