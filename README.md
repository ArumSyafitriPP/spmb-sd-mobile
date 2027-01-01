# SPMB SD Mobile

**Sistem Penerimaan Murid Baru Sekolah Dasar**

SPMB SD Mobile merupakan aplikasi berbasis Android yang dirancang untuk mempermudah proses pendaftaran calon murid sekolah dasar secara digital.

Aplikasi ini memungkinkan orang tua atau wali melakukan pendaftaran, mengisi biodata calon murid, mengunggah dokumen, dan memantau status pendaftaran melalui perangkat mobile.

## Tech Stack

| Teknologi | Penggunaan |
|---|---|
| Flutter & Dart | Aplikasi Android |
| GetX | State Management & Navigation |
| FastAPI | Backend REST API |
| JWT | Autentikasi Pengguna |
| MariaDB | Database |
| Docker | Lingkungan Database |
| Alembic | Database Migration |

## Features

- Registrasi dan login pengguna
- Dashboard orang tua/wali
- Formulir biodata calon murid
- Unggah dokumen pendaftaran
- Informasi jalur pendaftaran
- Daftar sekolah dan kuota
- Pemantauan status pendaftaran
- Pengelolaan profil pengguna

> Beberapa fitur masih dalam tahap pengembangan dan integrasi backend.

## Project Structure

```text
SPMB_SD_Mobile/
├── spmb_sd_mobile/     # Flutter Application
├── backend/
│   ├── fastapi/        # FastAPI Backend Mobile
│   └── laravel/        # Laravel Website Admin
├── docker-compose.yml  # Database Configuration
├── PROGRESS.md         # Development Progress
└── README.md
```


## Getting Started

### 1. Clone Repository

```bash
git clone https://github.com/ArumSyafitriPP/spmb-sd-mobile.git
cd spmb-sd-mobile
```

### 2. Run Database

Pastikan Docker Desktop sudah berjalan dan konfigurasi environment sudah disiapkan.

```bash
docker compose up -d
```

### 3. Run FastAPI

Masuk ke direktori backend dan aktifkan virtual environment yang sudah disiapkan.

```powershell
cd backend/fastapi
.\venv\Scripts\python.exe -m alembic upgrade head
.\venv\Scripts\python.exe -m uvicorn main:app --reload
```

API Documentation:

`http://127.0.0.1:8000/docs`

### 4. Run Flutter

Buka terminal baru.

```bash
cd spmb_sd_mobile
flutter pub get
flutter run
```

## Development Status

**Under Development**

Pengembangan saat ini berfokus pada integrasi aplikasi Flutter dengan FastAPI dan implementasi layanan pendaftaran calon murid.

Backend autentikasi dasar telah diuji, sedangkan API biodata calon murid masih dalam tahap pengujian.

## Development Notes

Proyek ini dikembangkan untuk kebutuhan pembelajaran dan pengembangan aplikasi mobile. Dokumentasi progres tersedia pada [PROGRESS.md](PROGRESS.md).

---

**SPMB SD Mobile** — Mobile Application Development Project
