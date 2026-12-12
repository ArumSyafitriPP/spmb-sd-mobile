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