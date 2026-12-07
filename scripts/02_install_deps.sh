#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

error_handler() {
    echo "[ERROR] 02_install_deps.sh gagal di baris $1 (Perintah: '$2')" >&2
    exit 1
}
trap 'error_handler $LINENO "$BASH_COMMAND"' ERR

echo "[INFO] Mendeteksi sistem operasi dan menginstal dependensi..."

if [ -f /etc/os-release ]; then
    # shellcheck disable=SC1091
    source /etc/os-release
    OS_ID="${ID:-unknown}"
else
    echo "[CRITICAL] File /etc/os-release tidak ditemukan!" >&2
    exit 1
fi

case "$OS_ID" in
    ubuntu|debian)
        echo "[INFO] Keluarga Debian/Ubuntu terdeteksi ($OS_ID). Menjalankan apt-get..."
        export DEBIAN_FRONTEND=noninteractive
        apt-get update -y
        apt-get install -y nginx mariadb-server python3 python3-pip python3-flask gettext-base ufw
        ;;
    rhel|rocky|almalinux|fedora)
        echo "[INFO] Keluarga RHEL terdeteksi ($OS_ID). Menjalankan dnf..."
        dnf install -y nginx mariadb-server python3 python3-pip gettext firewalld
        pip3 install --quiet flask
        ;;
    *)
        echo "[CRITICAL] Distro '$OS_ID' belum didukung oleh skrip ini!" >&2
        exit 1
        ;;
esac

echo "[SUCCESS] Seluruh paket dependensi berhasil terinstal."
