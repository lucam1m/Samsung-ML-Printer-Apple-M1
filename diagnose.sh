#!/bin/bash
set -euo pipefail

printf '%s\n' '=== Samsung ML-1640 diagnostica ==='
printf 'macOS: '; sw_vers -productVersion
printf 'Build: '; sw_vers -buildVersion
printf 'Architettura: '; uname -m
printf '\n'

printf '%s\n' '--- CUPS ---'
lpstat -t 2>&1 || true

printf '%s\n' '--- Dispositivi rilevati ---'
lpinfo -v 2>&1 | grep -i -E 'usb|samsung' || true

printf '%s\n' '--- USB di sistema ---'
system_profiler SPUSBDataType 2>&1 | grep -i -A8 -B2 -E 'Samsung|ML-1640|Printer' || true

printf '%s\n' '--- Log CUPS recenti ---'
log show --style compact --predicate 'process == "cupsd"' --last 10m 2>&1 | tail -n 40 || true
