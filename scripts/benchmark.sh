#!/usr/bin/env bash
# Mede os 7 perfis de grafico no Mac com o mod de teste Governor (nunca entra no pack).
# Copia a instancia Minezada do Prism para MinezadaBench, poe o jar e um mundo em saves/ e abre o
# jogo uma vez por perfil e rodada. O Governor grava 60 s girando a camera e escreve o resumo.
# Uso: bash scripts/benchmark.sh <pasta do mundo pre-gerado> [rodadas] [saida.csv]
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
die() { echo "ERRO: $*" >&2; exit 1; }

mundo="${1:-}"; rodadas="${2:-2}"; saida="${3:-$PWD/benchmark-mac.csv}"
[ -f "$mundo/level.dat" ] || die "Passe a pasta de um mundo (com level.dat)."

dados="$HOME/Library/Application Support/PrismLauncher"
orig="$dados/instances/Minezada"
inst="$dados/instances/MinezadaBench"
mc="$inst/.minecraft"
perfis="$root/modpack/arquivos/options-profiles"
jar="governor-neoforge-1.21.1-0.5.0.jar"
jarUrl="https://edge.forgecdn.net/files/9107/414/$jar"
jarSha1="f9e95f44427782d98819fffb944bc5e639bf12c7"
prism=""
for a in "$HOME/Applications/Prism Launcher.app" "/Applications/Prism Launcher.app"; do
  [ -x "$a/Contents/MacOS/prismlauncher" ] && prism="$a/Contents/MacOS/prismlauncher"
done
[ -n "$prism" ] || die "Prism Launcher nao encontrado."
[ -d "$orig/.minecraft/mods" ] || die "Instancia Minezada nao encontrada. Rode o jogar.sh antes."

# Nada de jogo ou servidor aberto: a medida seria falsa e o Enzo pode estar jogando.
if pgrep -f 'java.*(instances/Minezada|neoforge.*unix_args)' >/dev/null; then die "Tem jogo ou servidor rodando. Feche e rode de novo."; fi
pmset -g batt | grep -q "AC Power" || die "Ligue o Mac na tomada."
pgrep -x prismlauncher >/dev/null && osascript -e 'quit app "Prism Launcher"' && sleep 3

# Fecha apps visiveis para nao roubar GPU e CPU.
osascript <<'EOF' || true
tell application "System Events" to set apps to name of every process whose background only is false
repeat with a in apps
  if a is not in {"Terminal", "iTerm2", "Ghostty", "Claude", "Finder", "Prism Launcher"} then
    try
      tell application a to quit
    end try
  end if
end repeat
EOF

echo "Copiando a instancia para MinezadaBench..."
rm -rf "$inst"
cp -cR "$orig" "$inst"
# Sem o minezada.sh antes de abrir: ele atualiza o pack e mexe no options.txt.
sed -i '' -e '/^PreLaunchCommand=/d' -e '/^uuid=/d' -e 's/^name=.*/name=MinezadaBench/' "$inst/instance.cfg"
mkdir -p "$mc/saves"
rm -rf "$mc/saves/bench" "$mc/governor-bench"
cp -cR "$mundo" "$mc/saves/bench"
rm -f "$mc/saves/bench/session.lock"
# Sem playerdata: o jogador nasce no spawn, dentro da area pre-gerada, e nao onde parou no servidor.
rm -rf "$mc/saves/bench/playerdata"

cache="$root/tools/$jar"
if [ ! -f "$cache" ]; then mkdir -p "$root/tools"; curl -fsSL "$jarUrl" -o "$cache"; fi
[ "$(shasum "$cache" | cut -d' ' -f1)" = "$jarSha1" ] || { rm -f "$cache"; die "SHA-1 do Governor nao confere."; }
cp "$cache" "$mc/mods/"

# Troca no options.txt so as chaves que o perfil traz.
aplicar() {
  local p="$perfis/$1"
  python3 - "$p/options.txt" "$mc/options.txt" <<'EOF'
import sys
novo = dict(l.rstrip("\n").split(":", 1) for l in open(sys.argv[1]) if ":" in l)
# Sem teto de FPS, para ver quanto sobra em cada perfil (so na copia de teste).
novo.update(maxFps="260", enableVsync="false")
linhas = open(sys.argv[2]).read().splitlines()
saida = []
for l in linhas:
    k = l.split(":", 1)[0]
    saida.append(f"{k}:{novo.pop(k)}" if k in novo else l)
saida += [f"{k}:{v}" for k, v in novo.items()]
open(sys.argv[2], "w").write("\n".join(saida) + "\n")
EOF
  cp "$p/iris.properties" "$mc/config/iris.properties"
}

fechar() {
  pkill -f 'java.*instances/MinezadaBench' 2>/dev/null || true
  for _ in $(seq 30); do pgrep -f 'java.*instances/MinezadaBench' >/dev/null || break; sleep 1; done
  pkill -9 -f 'java.*instances/MinezadaBench' 2>/dev/null || true
  pkill -x prismlauncher 2>/dev/null || true
  sleep 5
}
trap fechar EXIT

for p in "$perfis"/*/; do
  p="$(basename "$p")"; n="${p%% *}"
  for r in $(seq "$rodadas"); do
    tag="p$n-spawn-r$r"
    echo "$(date +%H:%M) perfil $p, rodada $r"
    aplicar "$p"
    # O Prism do Mac ignora JvmArgs; o Env do instance.cfg chega ao java.
    python3 - "$inst/instance.cfg" "$tag" <<'EOF'
import json, re, sys
cfg = open(sys.argv[1]).read()
m = re.search(r"^Env=(.*)$", cfg, re.M)
env = json.loads(m[1].strip('"').replace('\\"', '"')) if m else {}
env["JAVA_TOOL_OPTIONS"] = f"-Dgovernor.bench=true -Dgovernor.bench.tag={sys.argv[2]}"
# Entre aspas: sem elas o QSettings do Prism parte o valor na virgula.
linha = 'Env="' + json.dumps(env, separators=(",", ":")).replace('"', '\\"') + '"'
cfg = cfg.replace(m[0], linha) if m else cfg.replace("[General]\n", f"[General]\nOverrideEnv=true\n{linha}\n")
open(sys.argv[1], "w").write(cfg)
EOF
    "$prism" --launch MinezadaBench --world bench >/dev/null 2>&1 &
    resumo="$mc/governor-bench/summary-$tag.json"
    abriu=0
    for _ in $(seq 600); do
      [ -f "$resumo" ] && break
      if pgrep -f 'java.*instances/MinezadaBench' >/dev/null; then abriu=1
      elif [ $abriu -eq 1 ]; then break; fi
      sleep 1
    done
    sleep 2
    fechar
    [ -f "$resumo" ] || echo "  sem resumo (jogo fechou ou passou de 10 min)"
  done
done
trap - EXIT

python3 - "$mc/governor-bench" "$saida" <<'EOF'
import csv, glob, json, os, re, sys
linhas = []
for f in sorted(glob.glob(os.path.join(sys.argv[1], "summary-*.json"))):
    m = re.search(r"summary-p(\d)-spawn-r(\d+)\.json", f)
    if not m: continue
    d = json.load(open(f))
    c = d["context"]
    linhas.append([m[1], m[2], d["mean_fps"], d["one_percent_low_fps"], d["p99_ms"], c["heap_used_mb"], c["gc_paused_ms"]])
with open(sys.argv[2], "w", newline="") as s:
    w = csv.writer(s); w.writerow(["perfil", "rodada", "fps_medio", "low_1pct", "p99_ms", "heap_usado_mb", "gc_pausa_ms"]); w.writerows(linhas)
# Avisa quando duas rodadas do mesmo perfil diferem mais de 5% no FPS medio.
por = {}
for l in linhas:
    if isinstance(l[2], (int, float)): por.setdefault(l[0], []).append(l[2])
for p, v in por.items():
    if len(v) > 1 and (max(v) - min(v)) / max(v) > 0.05: print(f"AVISO: perfil {p} varia {100 * (max(v) - min(v)) / max(v):.1f}% entre rodadas")
print(f"CSV: {sys.argv[2]}")
EOF
