[Internet (Port 80)] ---> [Nginx Reverse Proxy] ---> [Backend App (127.0.0.1:8000)] ---> [MariaDB (127.0.0.1:3306)]
1. Salin file template environment:
   `cp env.example .env && chmod 0600 .env`
2. Sesuaikan nilai variabel di dalam `.env`.
3. Jalankan skrip instalasi utama:
   `sudo ./deploy.sh`
4. Jalankan pengujian kesehatan sistem:
   `./tests/health_check.sh`
