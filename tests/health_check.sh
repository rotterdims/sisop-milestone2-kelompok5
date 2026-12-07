#!/usr/bin/env bash
set -euo pipefail

echo "[TEST] Memeriksa status systemd services..."
for svc in mariadb nginx webapp; do
    if systemctl is-active --quiet "$svc"; then
        echo "[PASS] Service $svc aktif."
    else
        echo "[FAIL] Service $svc TIDAK aktif!" >&2
        exit 1
    fi
done

echo "[TEST] Memeriksa endpoint HTTP melalui Nginx (Port 80)..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1/health)
if [ "$HTTP_CODE" -eq 200 ]; then
    echo "[PASS] Reverse proxy merespons HTTP 200 OK."
else
    echo "[FAIL] Endpoint mengembalikan status $HTTP_CODE!" >&2
    exit 1
fi

echo "[SUCCESS] Seluruh pengujian kesehatan sistem lulus!"
