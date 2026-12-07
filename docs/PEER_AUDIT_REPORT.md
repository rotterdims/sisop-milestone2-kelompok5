# Laporan Peer Audit & Resilience Testing (Milestone 3)

## 1. Identitas Tim
- **Tim Penguji (Auditor):** Kelompok 5
- **Tim Pengembang (Auditee):** Kelompok [Isi Nomor Kelompok Mitra]
- **IP Target VM:** `[Isi IP VM Mitra]`
- **Tanggal Pengujian:** 7 Desember 2026

## 2. Hasil Uji Replikasi (`deploy.sh`)
- **Status Eksekusi:** [Lulus / Gagal]
- **Waktu Eksekusi:** [X] menit [Y] detik
- **Catatan Intervensi Manual:** [Ada / Tidak ada]

## 3. Matriks Pemindaian Port (Nmap)
Perintah: `nmap -p- -sV -T4 <IP_MITRA>`
| Port | State | Service | Status Kepatuhan (Zero-Trust) |
| :--- | :--- | :--- | :--- |
| 22/tcp | open | ssh | SESUAI |
| 80/tcp | open | http | SESUAI |
| 3306/tcp | closed/filtered | mysql | SESUAI (Terisolasi) |

## 4. Hasil Uji Beban (ApacheBench)
Perintah: `ab -n 5000 -c 100 http://<IP_MITRA>/`
- **Requests per second (RPS):** [Isi angka] req/sec
- **Time per request (mean):** [Isi angka] ms
- **Failed requests:** [Target: 0]

## 5. Hasil Chaos Engineering & Self-Healing
- **Kill MariaDB (`pkill -9 mariadbd`):** [Apakah web menampilkan custom 503 tanpa stack trace?]
- **Kill Backend Service:** [Apakah pulih otomatis < 10 detik?]

## 6. Temuan Vulnerability & Rekomendasi Remidiasi
1. **[CRITICAL/HIGH/MEDIUM]** [Judul Temuan]
   - **Deskripsi:** [Jelaskan celah yang ditemukan]
   - **Rekomendasi Perbaikan:** [Langkah teknis perbaikan]