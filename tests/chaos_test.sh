#!/usr/bin/env bash
set -euo pipefail

echo "=== MEMULAI CHAOS FAULT INJECTION ==="

echo "[TEST 1] Mematikan paksa webapp.service..."
sudo systemctl kill -s SIGKILL webapp.service || true
sleep 5

if systemctl is-active --quiet webapp.service; then
  echo "[PASS] webapp.service berhasil auto-restart dalam <= 5 detik!"
else
  echo "[FAIL] webapp.service gagal pulih otomatis!"
  exit 1
fi

if [ -S /tmp/webapp.sock ]; then
  echo "[TEST 2] Menghapus /tmp/webapp.sock..."
  sudo rm -f /tmp/webapp.sock
  sudo systemctl restart webapp.service
  sleep 2
  [ -S /tmp/webapp.sock ] && echo "[PASS] Socket berhasil diregenerasi!"
fi

echo "=== CHAOS TEST SELESAI ==="