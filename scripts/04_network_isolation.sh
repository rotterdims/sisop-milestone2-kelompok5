#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Mengisolasi bind-address MariaDB ke 127.0.0.1..."
if [ -f /etc/my.cnf.d/server.cnf ]; then
  sudo sed -i '/\[mysqld\]/a bind-address = 127.0.0.1\nskip-name-resolve' /etc/my.cnf.d/server.cnf
  sudo systemctl restart mariadb
fi

echo "[INFO] Mengonfigurasi Multi-Zone Firewalld..."
sudo firewall-cmd --zone=public --remove-port=3306/tcp --permanent || true
sudo firewall-cmd --zone=public --remove-port=8000/tcp --permanent || true

sudo firewall-cmd --zone=public --add-service=http --permanent
sudo firewall-cmd --zone=public --add-service=https --permanent
sudo firewall-cmd --zone=public --add-service=ssh --permanent

sudo firewall-cmd --zone=trusted --add-source=127.0.0.1 --permanent
sudo firewall-cmd --reload

echo "[INFO] Verifikasi port publik saat ini:"
sudo firewall-cmd --zone=public --list-all