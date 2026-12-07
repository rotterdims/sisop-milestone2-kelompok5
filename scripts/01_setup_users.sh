#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

error_handler() {
    echo "[ERROR] 01_setup_users.sh gagal di baris $1 (Perintah: '$2')" >&2
    exit 1
}
trap 'error_handler $LINENO "$BASH_COMMAND"' ERR

echo "[INFO] Memulai setup system user dan direktori..."

if ! getent group webapp >/dev/null 2>&1; then
    groupadd -r webapp
    echo "[SUCCESS] Group 'webapp' berhasil dibuat."
else
    echo "[INFO] Group 'webapp' sudah tersedia."
fi

if ! id -u webapp >/dev/null 2>&1; then
    useradd -r -g webapp -s /sbin/nologin -d /var/www/webapp -c "Web Application Daemon" webapp
    echo "[SUCCESS] User 'webapp' berhasil dibuat."
else
    echo "[INFO] User 'webapp' sudah tersedia."
fi

mkdir -p /var/www/webapp/data /var/log/webapp
chown -R webapp:webapp /var/www/webapp /var/log/webapp
chmod 0750 /var/www/webapp /var/www/webapp/data /var/log/webapp

echo "[SUCCESS] Setup user dan direktori selesai."
