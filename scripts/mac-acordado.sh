#!/bin/bash
# Mac acordado com a tampa fechada, so na tomada. Na bateria volta a dormir, para nao esquentar na mochila.
# Uso: sudo ./scripts/mac-acordado.sh [--remover]
set -eu
[ "$(uname)" = Darwin ] || { echo "So no Mac." >&2; exit 1; }
[ "$(id -u)" -eq 0 ] || { echo "Rode com sudo." >&2; exit 1; }
nome=org.minezada.acordado
plist="/Library/LaunchDaemons/$nome.plist"
launchctl bootout "system/$nome" 2>/dev/null || true

if [ "${1:-}" = --remover ]; then
  rm -f "$plist"
  pmset -a disablesleep 0
  echo "Removido: o Mac volta a dormir com a tampa fechada."
  exit 0
fi

# O comando fica dentro do plist (do root): um script na pasta do usuario rodando como root seria uma brecha.
# Tirou da tomada com a tampa ja fechada: o macOS pode nao dormir sozinho, entao manda dormir.
cat > "$plist" <<'FIM'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>Label</key>
	<string>org.minezada.acordado</string>
	<key>ProgramArguments</key>
	<array>
		<string>/bin/sh</string>
		<string>-c</string>
		<string>PATH=/usr/bin:/bin:/usr/sbin:/sbin
antes=
while :; do
  case "$(pmset -g ps)" in *"'AC Power'"*) agora=1 ;; *) agora=0 ;; esac
  if [ "$agora" != "$antes" ] &amp;&amp; pmset -a disablesleep "$agora"; then
    antes=$agora
    if [ "$agora" = 0 ] &amp;&amp; ioreg -r -k AppleClamshellState -d 1 | grep -q '"AppleClamshellState" = Yes'; then pmset sleepnow; fi
  fi
  sleep 10
done</string>
	</array>
	<key>RunAtLoad</key>
	<true/>
	<key>KeepAlive</key>
	<true/>
</dict>
</plist>
FIM
chown root:wheel "$plist"
chmod 644 "$plist"
launchctl bootstrap system "$plist"
sleep 3
pmset -g | grep SleepDisabled
echo "Pronto: na tomada, o Mac fica acordado com a tampa fechada."
