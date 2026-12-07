#!/usr/bin/env bash
set -euo pipefail

echo "=== MEMULAI HEALTH CHECK OTOMATIS ==="

curl -sSf http://127.0.0.1/ > /dev/null && echo "[PASS] Nginx Gateway merespons 200 OK"
systemctl is-active --quiet webapp.service && echo "[PASS] Backend Webapp Service Active"
sudo mysqladmin -u root ping --silent && echo "[PASS] MariaDB Server Active & Responding"

SWAP_USED=$(free | awk '/Swap/{print $3}')
[ "$SWAP_USED" -lt 500000 ] && echo "[PASS] Swap Space Normal (< 500MB)"