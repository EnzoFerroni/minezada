#!/usr/bin/env bash
# Testa o guardar_logs do iniciar.sh: tuneis.txt sem IP nem token. Uso, da raiz do repo: scripts/testes/logs-servidor.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
MINEZADA_TESTE=1 source "$repo/scripts/iniciar.sh"
t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
SYNC_DIR="$t/drive"; server="$t/server"
mkdir -p "$server/logs" "$server/crash-reports"
echo '[x] [main/INFO] [a]: ok' > "$server/logs/latest.log"
guardar_logs "$t/nada"
[ -z "$(find "$SYNC_DIR/logs" -name tuneis.txt)" ] || { echo "FALHA: tuneis.txt sem tunel"; exit 1; }
cat > "$server/logs/playit.log" <<'FIM'
2026-12-19T03:41:14.9Z  INFO playit_agent_core::tcp: New TCP Client details=NewClient { peer_addr: 203.0.113.7:12778, data_center_id: 45, tunnel_id: 1, claim_instructions: ClaimInstructions { token: abc123 } } id=8
2026-12-19T03:42:00.1Z ERROR playitd::daemon: Failed to load agent data 203.0.113.7
FIM
cat > "$server/logs/cloudflared.log" <<'FIM'
{"level":"info","connIndex":2,"location":"gru08","ip":"203.0.113.8","protocol":"quic","time":"2026-12-18T23:12:18Z","message":"Registered tunnel connection"}
{"level":"error","ip":"203.0.113.8","time":"2026-12-18T23:20:00Z","message":"Connection terminated"}
FIM
guardar_logs "$t/nada"
diff - "$(find "$SYNC_DIR/logs" -name tuneis.txt | sort | tail -n 1)" <<'FIM'
2026-12-19T03:41:14.9Z playit jogador pelo datacenter 45
2026-12-19T03:42:00.1Z playit ERROR
2026-12-18T23:12:18Z cloudflare ligado em gru08
2026-12-18T23:20:00Z cloudflare error
FIM
echo 'logs-servidor.sh: ok'
