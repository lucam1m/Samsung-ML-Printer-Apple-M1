#!/bin/bash
set -euo pipefail

PRINTER_NAME="Samsung_ML-1640"

if command -v lpstat >/dev/null 2>&1; then
  sudo lpadmin -x "$PRINTER_NAME" 2>/dev/null || true
fi

rm -rf "${HOME}/Library/Printers/Samsung-ML-1640"
echo "Rimossa la configurazione locale per $PRINTER_NAME."
