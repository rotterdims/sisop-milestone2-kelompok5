#!/usr/bin/env bash
set -euo pipefail

BASELINE="/var/log/sys_baseline.sha256"

if [ ! -f "$BASELINE" ]; then
  echo "[INFO] Membuat baseline hash SHA-256..."
  sudo sha256sum /etc/passwd /etc/shadow /etc/ssh/sshd_config /etc/nginx/nginx.conf /etc/systemd/system/webapp.service 2>/dev/null | sudo tee "$BASELINE" > /dev/null
  sudo chmod 0600 "$BASELINE"
  echo "[PASS] Baseline berhasil disimpan di $BASELINE"
  exit 0
fi

if ! sudo sha256sum --status -c "$BASELINE"; then
  logger -p auth.alert "[SECURITY ALERT] Perubahan file konfigurasi ilegal terdeteksi!"
  echo "[ALERT] TAMPERING DETECTED!"
  exit 1
else
  echo "[PASS] Integritas seluruh file konfigurasi aman."
fi