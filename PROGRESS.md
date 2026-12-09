## Progres Pengembangan

**Terakhir Diperbarui:** 10 Desember 2026  
**Tahap Pengembangan:** Frontend (Flutter + GetX)

### Fitur yang Sudah Selesai

- [x] Konfigurasi proyek Flutter dan GetX
- [x] Halaman Beranda Publik
- [x] Tampilan Login dan Registrasi Akun
- [x] Halaman Lupa Kata Sandi
- [x] Dashboard Orang Tua/Wali
- [x] Formulir Biodata Calon Murid dan Validasi Input
- [x] Kalender Tanggal Lahir dengan Bahasa Indonesia
- [x] Pemilihan Dokumen PDF, JPG, dan PNG (maksimal 5 MB)
- [x] Halaman Pemilihan Jalur Pendaftaran
- [x] Halaman Pemilihan Sekolah Tujuan dan Pencarian Sekolah
- [x] Halaman Konfirmasi Data Pendaftaran
- [x] Halaman Status Pendaftaran (Mode Simulasi)
- [x] Pengelolaan Data Pendaftaran Sementara Menggunakan GetX
- [x] Navigasi Antarhalaman Pendaftaran

### Fitur yang Belum Selesai

- [ ] Pengaturan Status Belum Mendaftar dan Mode Simulasi
- [ ] Pemulihan Data Biodata Saat Melakukan Perubahan
- [ ] Validasi Dokumen Berdasarkan Jalur Pendaftaran
- [ ] Penyempurnaan Navigasi Dashboard
- [ ] Pengembangan Halaman Profil dan Fitur Frontend Lainnya
- [ ] Integrasi Autentikasi dan API Menggunakan FastAPI
- [ ] Integrasi Database dan Website Administrasi Laravel
- [ ] Integrasi Login dengan Akun Google
- [ ] Pengujian Aplikasi Secara Menyeluruh
- [ ] Pembuatan APK Android

### Batasan Pengembangan Saat Ini

- Aplikasi masih dalam tahap pengembangan frontend.
- Data pendaftaran disimpan sementara menggunakan GetX Controller.
- Dokumen baru dapat dipilih dari perangkat dan belum dikirim ke server.
- Proses pengiriman pendaftaran masih menggunakan simulasi.
- Nomor registrasi, tanggal pengajuan, dan status verifikasi masih berupa data contoh.
- Aplikasi Flutter belum terintegrasi dengan backend FastAPI.

### Rencana Pengembangan Berikutnya

**Tahap Selanjutnya: Penyempurnaan Halaman Status Pendaftaran**

1. Membuat tampilan ketika pengguna belum memiliki pendaftaran.
2. Menambahkan kondisi simulasi untuk pengujian status pendaftaran.
3. Menyempurnakan penyimpanan sementara dan pemulihan data formulir.
4. Menyelesaikan halaman frontend lainnya sesuai desain Figma.
5. Mempersiapkan integrasi Flutter dengan FastAPI.

### Teknologi yang Digunakan

- **Flutter & Dart:** Pengembangan aplikasi Android.
- **GetX:** Navigasi dan pengelolaan state aplikasi.
- **FastAPI:** Pengembangan backend dan layanan API.
- **Laravel:** Sistem administrasi berbasis website.

### Catatan Pengembangan

Pengembangan antarmuka aplikasi mengacu pada desain UI/UX
SPMB SD Mobile yang dibuat menggunakan Figma.

Seluruh halaman yang telah selesai akan dipertahankan dan
disempurnakan secara bertahap tanpa mengubah struktur utama aplikasi.

Integrasi backend akan dilakukan setelah pengembangan frontend
dan pengujian navigasi selesai.

### Titik terakhir pengerjaan

Halaman Status Pendaftaran

Tampilan sudah berhasil sesuai Figma, termasuk tombol Cek Status dan timeline. Pekerjaan berikutnya adalah membedakan kondisi Belum Mendaftar dengan Mode Simulasi / Sudah Mendaftar, agar tidak muncul nomor registrasi seolah-olah pengguna sudah mengirim pendaftaran.
