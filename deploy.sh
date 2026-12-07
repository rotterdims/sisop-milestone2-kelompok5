#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

error_handler() {
    echo "[CRITICAL ERROR] Deployment gagal di baris $1 pada perintah: '$2'!" >&2
    exit 1
}
trap 'error_handler $LINENO "$BASH_COMMAND"' ERR
trap 'echo "[INFO] Deployment dibatalkan oleh pengguna."; exit 130' INT TERM

echo "=================================================="
echo "   MEMULAI AUTOMATED DEPLOYMENT (MILESTONE 2)     "
echo "=================================================="

if [ "$EUID" -ne 0 ]; then
    echo "[ERROR] Harap jalankan skrip ini menggunakan sudo: sudo ./deploy.sh" >&2
    exit 1
fi

if [ -f .env ]; then
    chmod 0600 .env
    set -a
    # shellcheck disable=SC1091
    source .env
    set +a
else
    echo "[ERROR] File .env tidak ditemukan! Jalankan: cp env.example .env && chmod 0600 .env" >&2
    exit 1
fi

: "${APP_PORT:?Variabel APP_PORT wajib didefinisikan di .env!}"
: "${DOMAIN_NAME:?Variabel DOMAIN_NAME wajib didefinisikan di .env!}"
: "${DB_NAME:?Variabel DB_NAME wajib didefinisikan di .env!}"
: "${DB_USER:?Variabel DB_USER wajib didefinisikan di .env!}"
: "${DB_PASS:?Variabel DB_PASS wajib didefinisikan di .env!}"

chmod +x scripts/*.sh tests/*.sh

bash scripts/01_setup_users.sh
bash scripts/02_install_deps.sh
bash scripts/03_configure_sec.sh

echo "[INFO] Memasang aplikasi backend dan unit systemd..."
cp -r app/* /var/www/webapp/
chown -R webapp:webapp /var/www/webapp
chmod -R 0750 /var/www/webapp

cp systemd/webapp.service /etc/systemd/system/webapp.service
systemctl daemon-reload
systemctl enable --now webapp.service
systemctl restart webapp.service

echo "=================================================="
echo "   DEPLOYMENT SELESAI! STATUS SERVICE:            "
echo "=================================================="
systemctl is-active mariadb nginx webapp.service
