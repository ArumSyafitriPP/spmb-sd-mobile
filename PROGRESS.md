## Update Progres — 10 Desember 2026

### A. Penyempurnaan Frontend Flutter

**Status: Selesai untuk pengujian utama**

Penyempurnaan yang telah dilakukan:

- Pemulihan biodata calon murid ketika pengguna membuka kembali formulir.
- Validasi dokumen umum: KK, Akta Kelahiran, dan Foto Calon Murid.
- Validasi dokumen pendukung sesuai jalur Domisili, Afirmasi, dan Mutasi.
- Penghapusan dokumen pendukung lama ketika pengguna mengganti jalur.
- Navigasi Draft Pendaftaran berdasarkan tahapan yang belum diselesaikan.
- Pengujian halaman informasi, sekolah dan kuota, hasil seleksi, profil, serta informasi daftar ulang.

**Hasil pengujian terbaru:**
- Validasi jalur pendaftaran: 6/6 skenario berhasil.
- Navigasi Draft Pendaftaran: 4/4 skenario berhasil.
- Total: 10/10 skenario pengujian terbaru berhasil.

**Catatan:** Data frontend masih disimpan sementara melalui GetX. Pengujian integrasi API dan penyimpanan permanen belum dilakukan.

### B. Persiapan Backend FastAPI

**Status: API dasar berhasil dijalankan**

Lingkungan pengembangan:
- Python 3.12.6.
- FastAPI 0.165.2.
- Uvicorn 0.55.0.
- Virtual environment `backend_fastapi/venv`.
- Editor backend: Visual Studio Code.

File `backend_fastapi/main.py` telah dibuat dengan endpoint:

- `GET /` — pemeriksaan respons awal API.
- `GET /api/health` — pemeriksaan kesehatan layanan.

Pengujian melalui browser:
- Halaman utama FastAPI berhasil menampilkan respons JSON.
- Swagger UI pada `/docs` berhasil dibuka dan menampilkan endpoint.

### C. Persiapan Docker dan MariaDB

**Status: Konfigurasi awal selesai**

- Docker Desktop 29.4.1 terpasang dan Docker Engine berhasil diakses.
- File `docker-compose.yml` telah dikonfigurasi untuk layanan MariaDB.
- File `.env` digunakan untuk konfigurasi rahasia.
- `.gitignore` telah diperiksa untuk mengabaikan file rahasia, virtual environment, dan cache Python.
- Perintah `docker compose config --quiet` berhasil tanpa error.

**Belum dilakukan:**
- Menjalankan container MariaDB untuk proyek ini.
- Membuat tabel database.
- Menghubungkan FastAPI ke MariaDB.
- Membuat autentikasi JWT.
- Menghubungkan Flutter dengan API.
- Mengintegrasikan website Laravel.

### D. Keputusan Arsitektur yang Ditunda

Pengembangan backend dihentikan sementara untuk mengonfirmasi kebutuhan penggunaan teknologi tambahan:

- Laravel.
- Rust (perlu konfirmasi kebutuhan dan perannya).
- Go / Golang (perlu konfirmasi kebutuhan dan perannya).

Belum diputuskan apakah ketiga teknologi tersebut wajib digunakan bersama, merupakan alternatif, atau menangani layanan berbeda.

**Keputusan sementara:** tidak mengubah struktur backend maupun database sampai kebutuhan teknologi dikonfirmasi.

### E. Tahap Selanjutnya

1. Mengonfirmasi ketentuan Laravel, Rust, dan Go dari teman atau dosen.
2. Menentukan arsitektur integrasi Flutter, FastAPI, Laravel, Rust, Go, dan MariaDB sesuai kebutuhan sebenarnya.
3. Memeriksa struktur database website Laravel yang akan diintegrasikan.
4. Menjalankan dan menguji MariaDB setelah arsitektur disepakati.
5. Mengimplementasikan autentikasi JWT dan API pendaftaran.
6. Menghubungkan Flutter dengan backend dan melakukan pengujian integrasi.

**Status akhir sesi:** Pengembangan dihentikan sementara pada tahap persiapan backend dan database. Proyek siap dilanjutkan setelah keputusan arsitektur diperoleh.