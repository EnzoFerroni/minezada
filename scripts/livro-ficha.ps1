# Ficha curta de um mod para escrever missoes: itens e blocos (id, ingles, portugues), conquistas e onde o livro
# ja usa o mod. Le os jars de tools/jars (baixados pelo montar-pack). Uso: livro-ficha.ps1 <slug> [filtro]
param([Parameter(Mandatory)] [string] $Slug, [string] $Filtro = '')
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path $PSScriptRoot -Parent
$toml = [IO.File]::ReadAllText((Join-Path $root "modpack/pack/mods/$Slug.pw.toml"))
$sha = [regex]::Match($toml, 'hash = "([0-9a-f]+)"').Groups[1].Value
$jar = Join-Path $root "tools/jars/$sha.jar"
if (-not (Test-Path $jar)) { throw "Sem $jar (rode o montar-pack)" }

function Ler($e) { $r = New-Object IO.StreamReader $e.Open(); $t = $r.ReadToEnd(); $r.Dispose(); $t }
function Chaves($txt) { $h = @{}; foreach ($m in [regex]::Matches($txt, '"([^"\\]+)"\s*:\s*"((?:[^"\\]|\\.)*)"')) { $h[$m.Groups[1].Value] = $m.Groups[2].Value }; $h }

$z = [IO.Compression.ZipFile]::OpenRead($jar)
$en = @{}; $pt = @{}; $conq = @()
foreach ($e in $z.Entries) {
    if ($e.FullName -match '^assets/[^/]+/lang/en_us\.json$') { $h = Chaves (Ler $e); foreach ($k in $h.Keys) { $en[$k] = $h[$k] } }
    elseif ($e.FullName -match '^assets/[^/]+/lang/pt_br\.json$') { $h = Chaves (Ler $e); foreach ($k in $h.Keys) { $pt[$k] = $h[$k] } }
    elseif ($e.FullName -match '^data/([^/]+)/advancements?/(.+)\.json$' -and $e.FullName -notmatch '/recipes/') { $conq += "$($matches[1]):$($matches[2])" }
}
$z.Dispose()
# Traducao do nosso pacote vale por cima da do jar.
foreach ($f in Get-ChildItem (Join-Path $root 'modpack/arquivos/resourcepacks/minezada-pt-br/assets') -Recurse -Filter pt_br.json -ErrorAction SilentlyContinue) {
    $pt2 = Chaves ([IO.File]::ReadAllText($f.FullName)); foreach ($k in $pt2.Keys) { $pt[$k] = $pt2[$k] } }

"# $Slug ($((Split-Path $jar -Leaf)))"
"## Itens e blocos (id | en | pt)"
foreach ($k in $en.Keys | Where-Object { $_ -match '^(item|block)\.([a-z0-9_]+)\.([a-z0-9_]+)$' } | Sort-Object) {
    $null = $k -match '^(item|block)\.([a-z0-9_]+)\.([a-z0-9_]+)$'
    $linha = "$($matches[2]):$($matches[3]) | $($en[$k]) | $(if ($pt[$k]) { $pt[$k] } else { '-' })"
    if (-not $Filtro -or $linha -match $Filtro) { $linha }
}
"## Conquistas"
$conq | Sort-Object | Where-Object { -not $Filtro -or $_ -match $Filtro }
"## No livro (arquivo: linhas que citam o mod)"
$ns = @($en.Keys | ForEach-Object { if ($_ -match '^(?:item|block)\.([a-z0-9_]+)\.') { $matches[1] } } | Sort-Object -Unique)
foreach ($f in Get-ChildItem (Join-Path $PSScriptRoot 'livro') -Recurse -Filter *.ps1) {
    $n = @(Select-String -Path $f.FullName -Pattern (($ns | ForEach-Object { [regex]::Escape("'$_`:") }) -join '|')).Count
    if ($n) { "$($f.Directory.Name)/$($f.Name): $n" }
}
