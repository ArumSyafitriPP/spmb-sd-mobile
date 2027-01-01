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

## Update Progres — 1 Januari 2027

### Backend FastAPI dan Autentikasi

**Status: Backend autentikasi dasar berhasil dibuat dan diuji.**

Pekerjaan yang telah diselesaikan:
- Register pengguna menggunakan MariaDB.
- Login dengan JWT Access Token.
- Password hashing menggunakan Argon2.
- Endpoint profil pengguna yang dilindungi JWT.
- Refresh Token dengan masa berlaku 7 hari.
- Access Token dengan masa berlaku 2 jam.
- Refresh Token Rotation.
- Logout dengan pencabutan Refresh Token.
- Pengujian autentikasi melalui Swagger UI.

### Database Calon Murid

**Status: Model dan tabel calon murid berhasil dibuat.**

- Model `CalonMurid` ditambahkan pada `models.py`.
- Schema biodata dibuat pada `schemas.py`.
- Migrasi Alembic `1401b12748b0` berhasil dijalankan.
- Tabel `calon_murids` berhasil diperiksa di Navicat.
- Data calon murid dihubungkan dengan akun orang tua/wali melalui `user_id`.

Tabel database saat ini:
- `users`
- `refresh_sessions`
- `calon_murids`
- `alembic_version`

### API Calon Murid

Endpoint yang sudah dibuat:
- `POST /api/calon-murid`
- `GET /api/calon-murid`
- `GET /api/calon-murid/{calon_murid_id}`
- `PUT /api/calon-murid/{calon_murid_id}`

Seluruh endpoint sudah muncul di Swagger UI.

**Catatan pengujian:** Pengujian penyimpanan biodata belum tercatat berhasil secara pasti. Pengujian sebelumnya mengalami HTTP 401, sedangkan pengujian JWT terbaru melalui `GET /api/auth/me` sudah berhasil dengan HTTP 200.

### Flutter Android

- Antarmuka aplikasi telah dibuat.
- Perangkat vivo Y20 berhasil terhubung melalui Wireless Debugging.
- APK debug berhasil dibangun.
- Instalasi di HP tertunda karena ruang penyimpanan internal tidak mencukupi.
- Integrasi Flutter dengan FastAPI belum selesai.

### Rencana Tahap Berikutnya

1. Memastikan pengujian akhir API calon murid.
2. Menyempurnakan penyimpanan draft pendaftaran.
3. Menambahkan valid