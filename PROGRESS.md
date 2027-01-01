## Update Progres — 12 Desember 2026

### Tahap Backend FastAPI dan Database

**Status: Database awal berhasil dibuat dan terhubung dengan FastAPI.**

Pekerjaan yang telah diselesaikan:

- Docker Desktop dan MariaDB 11.4 berhasil dijalankan.
- Database `spmb_sd` berhasil dibuat menggunakan Docker Compose.
- Koneksi database menggunakan akun aplikasi `spmb_user` berhasil diuji.
- FastAPI berhasil terhubung ke MariaDB menggunakan SQLAlchemy dan PyMySQL.
- File `database.py` dan konfigurasi `.env` FastAPI telah disiapkan.
- Endpoint `GET /api/database-check` berhasil diuji.
- Library PyJWT, pwdlib (Argon2), dan email-validator berhasil diinstal.
- Model `User` dibuat pada `models.py`.
- Alembic berhasil dikonfigurasi untuk migrasi database.
- Migrasi pertama `0faf1a3b4851_create_users_table.py` berhasil dijalankan.
- Tabel `users` dan `alembic_version` berhasil diperiksa melalui Navicat.
- Schema registrasi dibuat pada `schemas.py`.
- Endpoint `POST /api/auth/register` telah dibuat dan berhasil ditampilkan di Swagger UI.

### Struktur Database

Database: `spmb_sd`

Tabel yang tersedia:
- `users` — menyimpan informasi akun orang tua/wali.
- `alembic_version` — menyimpan riwayat versi migrasi Alembic.

### Status Pengujian

- Koneksi FastAPI ke MariaDB: berhasil.
- Migrasi tabel `users`: berhasil.
- Pemeriksaan tabel melalui Navicat: berhasil.
- Endpoint Register muncul di Swagger UI: berhasil.
- Pengujian Register menggunakan Execute dan penyimpanan data: belum dikonfirmasi.
- Login JWT: belum diimplementasikan.

### Rencana Pengerjaan Berikutnya

1. Menguji endpoint Register menggunakan Swagger UI.
2. Memastikan data registrasi tersimpan di tabel `users`.
3. Membuat endpoint Login menggunakan JWT.
4. Membuat endpoint profil pengguna yang dilindungi JWT.
5. Menghubungkan autentikasi FastAPI dengan aplikasi Flutter.
6. Melanjutkan pembuatan Laravel Admin baru.
7. Mengembangkan layanan Rust dan Go sesuai kebutuhan sistem.

### Catatan Arsitektur

SPMB SD Mobile dikembangkan sebagai proyek terpisah dari website Laravel SPMB SD sebelumnya.

Teknologi yang digunakan dan direncanakan:
- Flutter + GetX untuk aplikasi Android.
- FastAPI + JWT untuk backend dan autentikasi.
- MariaDB sebagai database.
- SQLAlchemy dan Alembic untuk akses serta migrasi database.
- Navicat untuk pemeriksaan database.
- Laravel + Filament untuk admin baru (belum dibuat).
- Rust untuk layanan perhitungan kuota (belum dibuat).
- Go untuk layanan notifikasi (belum dibuat).

## Update Progress - 1 Januari 2027

### Tahap 125 - Restrukturisasi Project (SELESAI)

#### Pekerjaan yang telah diselesaikan

- [x] Pemeriksaan struktur project dan Git.
- [x] Pemeriksaan perlindungan file rahasia melalui .gitignore.
- [x] Pembuatan requirements.txt untuk dependency FastAPI.
- [x] Pemeriksaan Python 3.12.6.
- [x] Penyelarasan migration Alembic dengan database MariaDB.
- [x] Backup migration yang belum digunakan.
- [x] Commit perubahan integrasi autentikasi mobile.
- [x] Pemindahan backend_fastapi menjadi backend/fastapi.
- [x] Pembuatan folder backend/laravel.
- [x] Backup virtual environment lama.
- [x] Pembuatan virtual environment baru.
- [x] Instalasi ulang seluruh dependency FastAPI.
- [x] Pemeriksaan dependency menggunakan pip check.
- [x] Pemeriksaan koneksi MariaDB.
- [x] Penyesuaian struktur dan panduan pada README.md.
- [x] Pengujian FastAPI pada lokasi baru.
- [x] Pengujian Swagger API.
- [x] Pengujian ulang aplikasi Flutter.
- [x] Commit dan push perubahan struktur ke GitHub.

#### Hasil pengujian

| Pengujian | Status |
|---|---|
| Docker MariaDB | Berhasil |
| Python Virtual Environment | Berhasil |
| Instalasi Dependency | Berhasil |
| Pip Check | Berhasil |
| Alembic Current | Berhasil |
| Import FastAPI | Berhasil |
| Swagger API | Berhasil |
| Flutter Analyze | Berhasil |
| Flutter Run | Berhasil |
| Login Mobile | Berhasil |
| Navigasi Dashboard | Berhasil |
| Profil dari Database | Berhasil |
| Logout Mobile | Berhasil |
| Login Kembali | Berhasil |

Revisi migration aktif: 1401b12748b0 (head).

#### Struktur Project Terbaru

```text
SPMB_SD_Mobile/
├── backend/
│   ├── fastapi/
│   └── laravel/
├── spmb_sd_mobile/
├── docker-compose.yml
├── .env
├── .gitignore
├── PROGRESS.md
└── README.md
```

#### Kendala dan Penyelesaian

1. Folder FastAPI terkunci oleh proses PowerShell.
   - Proses yang mengunci ditemukan melalui Resource Monitor.
   - Pemindahan folder berhasil setelah proses berhenti.

2. Instalasi dependency mengalami error TLS CA Certificate.
   - Referensi sertifikat PostgreSQL tidak valid.
   - Variabel sertifikat direset sementara pada sesi CMD.
   - Instalasi dependency berhasil tanpa menonaktifkan SSL.

#### Status Akhir Tahap 125

- Restrukturisasi project: 100% selesai.
- Database MariaDB tetap menggunakan database sebelumnya.
- Data pengguna yang sudah tersimpan tetap dipertahankan.
- FastAPI dan Flutter berhasil dijalankan kembali.
- Folder Laravel sudah dibuat, tetapi belum diinstal.
- Seluruh pengujian di atas dikonfirmasi berhasil oleh pengguna.

---

## Tahap 126 - Pembangunan Website Admin SPMB SD

Status: PERSIAPAN / BELUM IMPLEMENTASI

### Rencana Teknologi

- Laravel: Backend website.
- Filament: Admin panel.
- Docker: Lingkungan pengembangan.
- MariaDB: Database bersama.
- FastAPI + JWT: Backend aplikasi mobile.
- Flutter + GetX: Aplikasi mobile orang tua/wali.

### Rancangan UI/UX Website

Referensi desain menggunakan tampilan Filament Admin Panel
yang sederhana, minimalis, dan profesional.

Usulan desain:

- Warna utama hijau, menyesuaikan aplikasi mobile.
- Background putih dan abu-abu muda.
- Sidebar dengan ikon dan pengelompokan menu.
- Dashboard dengan kartu statistik dan grafik.
- Tabel dengan pencarian, filter, sorting, dan pagination.
- Antarmuka menggunakan Bahasa Indonesia.
- Tampilan responsif.
- Mengutamakan komponen bawaan Filament.

Desain masih berupa rancangan dan belum diimplementasikan.

### Rancangan Pembagian Hak Akses

1. Super Admin
   - Mengelola akun petugas.
   - Mengelola role dan hak akses.
   - Mengelola pengaturan sistem.
   - Melihat ringkasan sistem dan audit aktivitas.

2. Admin Dinas Pendidikan
   - Mengelola data sekolah dalam wilayahnya.
   - Mengelola periode SPMB.
   - Mengelola jalur pendaftaran.
   - Mengelola kuota sekolah.
   - Monitoring pendaftaran.
   - Mengelola seleksi dan pengumuman.
   - Mengelola laporan.

3. Operator Sekolah
   - Melihat pendaftar di sekolahnya sendiri.
   - Memverifikasi biodata dan dokumen.
   - Memantau kuota sekolah.
   - Melihat hasil seleksi.
   - Mengelola laporan sekolah.

4. Orang Tua/Wali (Mobile)
   - Mengelola akun pribadi.
   - Mengisi biodata calon murid.
   - Mengunggah dokumen persyaratan.
   - Memilih jalur dan sekolah.
   - Mengirim pendaftaran.
   - Melihat status dan hasil seleksi.

Pembagian menu dan hak akses website perlu difinalisasi
sebelum implementasi.

### Rencana Pekerjaan Selanjutnya - 2 Januari 2027

- [ ] Finalisasi desain UI/UX website.
- [ ] Finalisasi menu dan hak akses setiap role.
- [ ] Pemeriksaan Docker dan Docker image.
- [ ] Menentukan versi PHP, Laravel, dan Filament.
- [ ] Membuat konfigurasi Docker untuk Laravel.
- [ ] Instalasi Laravel pada backend/laravel.
- [ ] Konfigurasi koneksi Laravel ke MariaDB.
- [ ] Menentukan pembagian kepemilikan migration.
- [ ] Memastikan tabel FastAPI tidak tertimpa migration Laravel.
- [ ] Instalasi Filament Admin Panel.
- [ ] Pembuatan autentikasi pengguna website.
- [ ] Implementasi role dan permission.
- [ ] Pembuatan halaman login dan dashboard.
- [ ] Pengujian awal website admin.

### Pekerjaan Mobile yang Masih Tertunda

- [ ] Integrasi registrasi akun.
- [ ] Integrasi OTP sesuai kebutuhan PRD.
- [ ] Integrasi biodata calon murid.
- [ ] Penyimpanan dan pemulihan draft dari database.
- [ ] Integrasi upload dokumen.
- [ ] Pengujian keamanan dokumen antar pengguna.
- [ ] Integrasi pemilihan sekolah dan jalur.
- [ ] Integrasi pengiriman pendaftaran.
- [ ] Integrasi status dan hasil seleksi.
- [ ] Integrasi perubahan profil dan password.
- [ ] Pemulihan sesi login otomatis.
- [ ] Pengujian integrasi mobile dan website.
- [ ] Pengujian keamanan sistem.
- [ ] Persiapan deployment.

### Catatan Penting untuk Melanjutkan Project

- Tidak perlu mengulang restrukturisasi project.
- Tidak perlu membuat ulang virtual environment FastAPI.
- Tidak perlu membuat ulang database MariaDB.
- Jangan menjalankan docker compose down -v.
- Jangan menghapus volume database.
- Jangan memasukkan file .env atau venv ke GitHub.
- Jangan menjalankan migration Laravel sebelum memastikan
  tidak terjadi konflik dengan tabel FastAPI.
- Dokumen calon murid hanya dapat diakses pemilik akun
  dan petugas yang memiliki kewenangan sesuai lingkup tugas.
- Pertahankan tampilan dan fitur mobile yang sudah berhasil.
- Lanjutkan pengembangan dari Tahap 126.