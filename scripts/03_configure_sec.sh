#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

error_handler() {
    echo "[ERROR] 03_configure_sec.sh gagal di baris $1 (Perintah: '$2')" >&2
    exit 1
}
trap 'error_handler $LINENO "$BASH_COMMAND"' ERR

echo "[INFO] Mengonfigurasi keamanan database, Nginx, dan firewall..."

systemctl enable --now mariadb

if [ -d /etc/mysql/mariadb.conf.d ]; then
    cp configs/database.cnf /etc/mysql/mariadb.conf.d/99-custom-hardening.cnf
elif [ -d /etc/my.cnf.d ]; then
    cp configs/database.cnf /etc/my.cnf.d/99-custom-hardening.cnf
fi
systemctl restart mariadb

mariadb -u root << SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
SQL
echo "[SUCCESS] Database '${DB_NAME}' dan user '${DB_USER}' siap."

envsubst '${APP_PORT} ${DOMAIN_NAME}' < configs/nginx.conf.template > /etc/nginx/conf.d/webapp.conf
rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl enable --now nginx
systemctl reload nginx
echo "[SUCCESS] Konfigurasi Nginx berhasil diterapkan."

if command -v ufw >/dev/null 2>&1; then
    ufw allow 22/tcp >/dev/null
    ufw allow 80/tcp >/dev/null
    ufw deny 3306/tcp >/dev/null
    echo "y" | ufw enable >/dev/null || true
    echo "[SUCCESS] UFW Firewall aktif (Port 80 dibuka, 3306 diblokir)."
elif command -v firewall-cmd >/dev/null 2>&1; then
    systemctl enable --now firewalld
    firewall-cmd --permanent --add-service=http >/dev/null
    firewall-cmd --permanent --remove-port=3306/tcp >/dev/null 2>&1 || true
    firewall-cmd --reload >/dev/null
    echo "[SUCCESS] Firewalld aktif (HTTP dibuka, 3306 tertutup)."
fi