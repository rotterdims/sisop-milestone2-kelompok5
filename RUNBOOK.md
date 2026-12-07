# Technical Runbook — Sistem Operasi (UK5)

## Bab 1: Ikhtisar Arsitektur
- Topologi multi-tier (reverse proxy Nginx, aplikasi backend, database terisolasi), matriks port, dan defense-in-depth.

## Bab 2: Prasyarat Sistem
- OS bersih minimal (RHEL 10 / Ubuntu 24.04 LTS), spesifikasi vCPU/RAM/partisi LVM, dan konektivitas jaringan.

## Bab 3: Prosedur Deployment
- Jalankan script deployment utama dan validasi kesehatan layanan.
- Konfigurasi variabel lingkungan melalui `template.env.example` (tanpa kredensial plaintext di Git).

## Bab 4: SOP Pemeliharaan Berkala
- Rotasi log, backup database otomatis terenkripsi GPG, pemantauan storage, dan patch OS.

## Bab 5: Playbook Troubleshooting
- Service crash: `systemctl status <service> --no-pager`, `journalctl -u <service> -xe`, cek port `ss -tulpn`.
- OOM lockup & database corruption: hentikan ingress Nginx, restore backup terenkripsi jika diperlukan, verifikasi data, lalu nyalakan kembali layanan.
- Network outage: periksa interface/firewall dan konektivitas dependensi.

## Bab 6: Lampiran & Audit Trail
- Catatan audit CIS, hasil Nmap, metrik ApacheBench, dan riwayat rilis `v1.0.0-final`.
