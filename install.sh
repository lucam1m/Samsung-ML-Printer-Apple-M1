#!/bin/bash
set -euo pipefail

PRINTER_NAME="Samsung_ML-1640"

if [[ "$(uname -m)" != "arm64" ]]; then
  echo "ERRORE: sono supportate solo macOS su Apple Silicon (arm64)." >&2
  exit 1
fi

OS_VERSION="$(sw_vers -productVersion)"
case "$OS_VERSION" in
  27.*|28.*) ;;
  *) echo "ATTENZIONE: testato per macOS 27.x; versione rilevata: $OS_VERSION" >&1 ;;
esac

if [[ "$(id -u)" -eq 0 ]]; then
  echo "ERRORE: non avviare install.sh direttamente come root." >&2
  exit 1
fi

if ! command -v lpadmin >/dev/null 2>&1; then
  echo "ERRORE: CUPS/lpadmin non disponibile." >&2
  exit 1
fi

echo "Controllo stampanti USB Samsung..."
lpinfo -v | grep -i -E 'usb|samsung' || true

mkdir -p "${HOME}/Library/Printers/Samsung-ML-1640"
cat > "${HOME}/Library/Printers/Samsung-ML-1640/README.txt" <<EOF
Samsung ML-1640 - Configurazione locale
macOS rilevato: $OS_VERSION
Architettura: $(uname -m)
Data: $(date)

Eseguire:
lpinfo -v
lpstat -t

Se lpinfo mostra una URI USB Samsung, completare il collegamento con:
sudo lpadmin -p $PRINTER_NAME -E -v '<URI>' -m 'everywhere'
EOF

echo "Configurazione base preparata."
echo "Avviare: ./diagnose.sh"
