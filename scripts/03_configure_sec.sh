#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Menutup legacy network services yang rentan..."
for svc in telnet.socket rsh.socket rexec.socket tftp.socket avahi-daemon; do
  if systemctl is-active --quiet "$svc"; then
    sudo systemctl stop "$svc" && sudo systemctl disable "$svc"
  fi
done

echo "[INFO] Menegakkan hak akses file sensitif..."
sudo chmod 0600 /etc/shadow /etc/gshadow
sudo chmod 0644 /etc/passwd /etc/group
sudo chmod 0440 /etc/sudoers

echo "[INFO] Mengunci akun sistem tidak aktif..."
for user in bin daemon adm lp sync shutdown halt mail operator games ftp; do
  if id "$user" &>/dev/null; then
    sudo passwd -l "$user" >/dev/null || true
  fi
done

echo "[INFO] Hardening selesai."