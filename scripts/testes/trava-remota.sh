#!/usr/bin/env bash
# Testa a trava no remoto do rclone (iniciar.sh): o host antigo que volta com a pasta do app do Drive atrasada nao usa
# nem envia o mundo velho. O rclone e falso e o remoto e uma pasta temporaria. Uso: scripts/testes/trava-remota.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
MINEZADA_TESTE=1 source "$repo/scripts/iniciar.sh"
t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
falhou=0
confere() { if [ "$2" = "$3" ]; then echo "ok    $1"; else printf 'FALHA %s\n  esperado: %s\n  veio: %s\n' "$1" "$2" "$3"; falhou=1; fi; }

# So o que o iniciar.sh usa. $t/sem-internet = falha tudo; $t/assumiu = outro host assume no meio do envio.
cat > "$t/rclone" <<EOF
#!/usr/bin/env bash
[ ! -e "$t/sem-internet" ] || exit 1
a=()
while [ \$# -gt 0 ]; do
  case "\$1" in --contimeout | --timeout | --retries | --low-level-retries | --bwlimit | --exclude) shift ;; --*) ;; *) a+=("\$1") ;; esac
  shift
done
case "\${a[0]}" in
  cat) [ -f "\${a[1]}" ] || exit 3; cat "\${a[1]}" ;;
  copyto) cp "\${a[1]}" "\${a[2]}" ;;
  copy | sync) mkdir -p "\${a[2]}"; cp -R "\${a[1]}/." "\${a[2]}/"
    [ ! -e "$t/assumiu" ] || echo "outro aberto 9" > "$t/remoto/mundo-dono.txt" ;;
esac
EOF
# MundoDrive falso: o envio copia o mundo para o espelho.
cat > "$t/java" <<'EOF'
#!/bin/sh
case "$1" in *MundoDrive*) mkdir -p "$4/mundo"; cp "$3/world/level.dat" "$4/mundo/obj"; cp "$3/world/level.dat" "$4/mundo.lista" ;; esac
EOF
chmod +x "$t/rclone" "$t/java"
JAVA="$t/java"; rc=("$t/rclone"); eu=teste; server="$t/server"; SYNC_DIR="$t/sync"; MUNDO_REMOTO="$t/remoto/mundo"
dono_txt="$t/remoto/mundo-dono.txt"

# Pasta do app atrasada: a trava e o ultimo-host.txt ainda tem o nome daqui. No remoto, o mundo e o novo.
novo() {
  rm -rf "$server" "$SYNC_DIR" "$t/remoto" "$t/sem-internet" "$t/assumiu"
  mkdir -p "$server/world" "$SYNC_DIR" "$MUNDO_REMOTO"
  echo velho > "$server/world/level.dat"; echo novo > "$MUNDO_REMOTO/mundo.lista"
  echo teste > "$SYNC_DIR/host.lock"; echo teste > "$SYNC_DIR/ultimo-host.txt"
}
envia() { (enviar_mundo) > "$t/saida" 2>&1 || true; }
guardado() { cat "$server"/world.conflito-*/level.dat 2>/dev/null || true; }
abre() { dono="$1"; conferir_dono 2> "$t/aviso"; }

novo; marcar_aberto; echo "outro aberto 2" > "$dono_txt"; envia
confere "outro aberto: nao envia" novo "$(cat "$MUNDO_REMOTO/mundo.lista")"
confere "outro aberto: guarda o mundo daqui" velho "$(guardado)"
confere "outro aberto: nao mexe no dono" "outro aberto 2" "$(cat "$dono_txt")"
novo; marcar_aberto; echo "outro fechado 2" > "$dono_txt"; envia
confere "outro ja fechou: nao envia" novo "$(cat "$MUNDO_REMOTO/mundo.lista")"
novo; marcar_aberto; touch "$t/assumiu"; envia
confere "assumido no meio do envio: nao troca a lista" novo "$(cat "$MUNDO_REMOTO/mundo.lista")"
confere "assumido no meio do envio: guarda o mundo daqui" velho "$(guardado)"
confere "assumido no meio do envio: nao vai pela pasta do app" nao "$([ -e "$SYNC_DIR/mundo.lista" ] && echo sim || echo nao)"
novo; marcar_aberto; envia
confere "sem outro host: envia" velho "$(cat "$MUNDO_REMOTO/mundo.lista")"
confere "sem outro host: fecha no remoto" "teste fechado" "$(cut -d' ' -f1,2 "$dono_txt")"
confere "sem outro host: solta a trava" nao "$([ -e "$SYNC_DIR/host.lock" ] && echo sim || echo nao)"

novo; marcar_aberto; abre teste
confere "queda sem troca: mundo daqui" teste "$dono"
echo "outro aberto 2" > "$dono_txt"; abre teste
confere "queda e outro aberto: trava do outro" outro "$dono"
echo "outro fechado 2" > "$dono_txt"; abre teste
confere "queda e outro ja fechou: baixa o mundo" "" "$dono"
echo "outro aberto 2" > "$dono_txt"; abre ""
confere "trava do outro ainda nao sincronizou" outro "$dono"
rm "$dono_txt"; abre teste
confere "remoto sem dono (versao antiga)" teste "$dono"
touch "$t/sem-internet"; abre teste
confere "sem internet: como antes" teste "$dono"
confere "sem internet: avisa" 1 "$(grep -c 'sem resposta do Drive' "$t/aviso")"

# Abriu com o remoto dizendo "outro fechado" e nao conseguiu gravar: a linha velha nao conta como outro host.
novo; echo "outro fechado 1" > "$dono_txt"; echo "outro fechado 1" > "$server/.dono-visto"; envia
confere "linha que ja estava la ao abrir: envia" velho "$(cat "$MUNDO_REMOTO/mundo.lista")"
novo; echo "outro fechado 1" > "$dono_txt"; touch "$t/sem-internet"; marcar_aberto 2> /dev/null; rm "$t/sem-internet"; abre teste
confere "abriu sem internet e caiu: mundo daqui" teste "$dono"

# Remoto fora no stop: o mundo vai pela pasta do app. Na abertura, com o remoto de volta, vence o mais novo.
volta() { mkdir -p "$server/.espelho"; cp "$MUNDO_REMOTO/mundo.lista" "$server/.espelho/"; touch -t 202601010000 "$server/.espelho/mundo.lista"; sem_github=1; root="$t"; ler_dono; escolher_mundo 2> "$t/aviso"; }
novo; marcar_aberto; touch "$t/sem-internet"; envia; rm "$t/sem-internet"
confere "remoto fora no stop: vai pela pasta do app" velho "$(cat "$SYNC_DIR/mundo.lista")"
volta
confere "remoto de volta: vence a pasta, mais nova" "$SYNC_DIR/mundo.lista" "$origem"
echo "outro fechado 2" > "$dono_txt"; volta
confere "outro foi dono depois: vence o remoto" "$server/.espelho/mundo.lista" "$origem"
confere "outro foi dono depois: guarda a copia da pasta" velho "$(cat "$SYNC_DIR"/backups/conflito-*/mundo/obj 2>/dev/null)"
confere "outro foi dono depois: avisa" 1 "$(grep -c "AVISO: 'teste' jogou sem o Drive" "$t/aviso")"

# --esperar: sem a trava na pasta do app, ainda espera o remoto fechar.
limite_entrega=2; passo_entrega=1
novo; rm "$SYNC_DIR/host.lock"; echo "outro aberto 2" > "$dono_txt"
confere "esperar: outro ainda aberto" nao "$( (esperar_entrega 0) > /dev/null 2>&1 && echo sim || echo nao)"
echo "outro fechado 2" > "$dono_txt"
confere "esperar: outro fechou" sim "$( (esperar_entrega 0) > /dev/null 2>&1 && echo sim || echo nao)"
exit $falhou
