## Progres Pengembangan

**Terakhir Diperbarui:** 10 Desember 2026  
**Tahap Pengembangan:** Frontend Flutter + GetX  
**Status Proyek:** Penyempurnaan dan Persiapan Pengujian Frontend

### 1. Fitur yang Sudah Dikembangkan

#### Konfigurasi Proyek
- [x] Konfigurasi Flutter dan Dart di Android Studio.
- [x] Integrasi GetX untuk navigasi dan pengelolaan state.
- [x] Konfigurasi emulator Android.
- [x] Persiapan virtual environment Python dan instalasi FastAPI.
- [x] Instalasi package `file_picker` untuk pemilihan dokumen.
- [x] Konfigurasi bahasa Indonesia pada kalender tanggal lahir.

#### Autentikasi dan Dashboard
- [x] Halaman Beranda Publik.
- [x] Tampilan Login.
- [x] Tampilan Registrasi Akun Orang Tua/Wali.
- [x] Validasi input formulir autentikasi.
- [x] Halaman Lupa Password.
- [x] Dashboard Orang Tua/Wali sesuai desain Figma.
- [x] Navigasi Dashboard menuju Biodata Calon Murid.
- [x] Navigasi Dashboard menuju Status Pendaftaran.
- [x] Navigasi Dashboard menuju Profil Orang Tua/Wali.
- [x] Navigasi avatar Dashboard menuju halaman Profil.

#### Alur Pendaftaran Calon Murid
- [x] Formulir Biodata Calon Murid dan validasi input.
- [x] Kalender tanggal lahir menggunakan bahasa Indonesia.
- [x] Halaman Upload Dokumen Persyaratan.
- [x] Pemilihan dokumen PDF, JPG, dan PNG maksimal 5 MB.
- [x] Menampilkan, mengganti, dan menghapus dokumen yang dipilih.
- [x] Halaman Pemilihan Jalur Domisili, Afirmasi, dan Mutasi.
- [x] Halaman Pemilihan Sekolah Tujuan.
- [x] Fitur pencarian sekolah tujuan.
- [x] Halaman Konfirmasi Data Pendaftaran.
- [x] Menampilkan ringkasan biodata, dokumen, jalur, dan sekolah tujuan.
- [x] Navigasi tombol Ubah menuju tahapan pendaftaran terkait.
- [x] Dialog simulasi pengiriman pendaftaran.
- [x] Pengelolaan data pendaftaran sementara melalui GetX.

#### Status Pendaftaran
- [x] Halaman Status Pendaftaran sesuai Figma.
- [x] Tampilan nomor registrasi dan timeline verifikasi dalam mode simulasi.
- [x] Tombol Cek Status dengan pemberitahuan simulasi.
- [x] Tampilan Belum Ada Pendaftaran.
- [x] Tombol Mulai Pendaftaran menuju Biodata Calon Murid.
- [x] Tampilan Draft Pendaftaran.
- [x] Tombol Lanjutkan Pendaftaran pada kondisi draft.
- [x] Menyiapkan pemisahan kondisi belum mendaftar, draft, dan pendaftaran terkirim.
- [x] Menghubungkan menu Profil pada bottom navigation Status Pendaftaran.

#### Profil Orang Tua/Wali
- [x] Halaman Profil Orang Tua/Wali sesuai Figma.
- [x] Menampilkan nama lengkap, email, dan nomor HP/WhatsApp.
- [x] Menampilkan avatar berdasarkan inisial nama.
- [x] Membuat halaman Ubah Profil.
- [x] Membuat formulir perubahan nama lengkap dan nomor HP.
- [x] Menampilkan email akun sebagai informasi yang tidak dapat diubah langsung.
- [x] Membuat `ProfilController` menggunakan GetX.
- [x] Menyiapkan pembaruan data profil sementara.
- [x] Membuat halaman Ubah Password.
- [x] Menambahkan validasi password minimal 8 karakter dengan kombinasi huruf dan angka.
- [x] Menambahkan konfirmasi password baru dan tombol tampil/sembunyikan password.
- [x] Menghubungkan menu Ubah Profil dan Ubah Password.
- [x] Menambahkan tombol Keluar Akun dalam mode simulasi.

#### Halaman Informasi Pendaftaran
- [x] Membuat desain Informasi Pendaftaran melalui Google Stitch dan Figma.
- [x] Menyiapkan kode halaman Informasi Pendaftaran.
- [x] Menampilkan informasi umum dan persyaratan pendaftaran.
- [x] Menampilkan daftar dokumen persyaratan.
- [x] Menampilkan penjelasan jalur Domisili, Afirmasi, dan Mutasi.
- [x] Menampilkan tahapan jadwal pendaftaran.
- [x] Menampilkan tujuh langkah alur pendaftaran.
- [x] Menambahkan tombol Mulai Pendaftaran menuju Biodata Calon Murid.

#### Halaman Daftar Sekolah & Kuota
- [x] Membuat desain melalui Google Stitch dan Figma.
- [x] Menyiapkan kode halaman Daftar Sekolah & Kuota.
- [x] Menampilkan ringkasan total sekolah, daya tampung, dan kuota tersedia.
- [x] Menampilkan empat sekolah contoh.
- [x] Membuat fitur pencarian berdasarkan nama dan lokasi sekolah.
- [x] Membuat filter kecamatan dan status kuota.
- [x] Menampilkan akreditasi dan informasi kapasitas sekolah.
- [x] Menambahkan progress bar persentase kuota terisi.
- [x] Membuat tombol Lihat Detail Sekolah melalui bottom sheet.

#### Pengumuman Hasil Seleksi
- [x] Menyiapkan halaman Pengumuman Hasil Seleksi berdasarkan desain Figma.
- [x] Membuat tampilan hasil seleksi Diterima.
- [x] Membuat tampilan hasil seleksi Belum Diumumkan.
- [x] Membuat tampilan hasil seleksi Tidak Diterima.
- [x] Menambahkan pilihan status khusus mode simulasi.
- [x] Menampilkan identitas calon murid, jalur, dan sekolah tujuan.
- [x] Menambahkan informasi mengenai proses daftar ulang fisik.
- [x] Menyiapkan tombol Lihat Detail Pendaftaran dan Lihat Jadwal Daftar Ulang.

#### Informasi Daftar Ulang
- [x] Menyiapkan halaman Informasi Daftar Ulang sesuai Figma.
- [x] Menampilkan status seleksi diterima dalam mode simulasi.
- [x] Menampilkan identitas calon murid dan sekolah tujuan.
- [x] Menampilkan jadwal, waktu, dan lokasi daftar ulang contoh.
- [x] Menampilkan dokumen fisik yang perlu dibawa.
- [x] Menampilkan informasi dan ketentuan daftar ulang.
- [x] Menyiapkan navigasi dari Hasil Seleksi menuju Informasi Daftar Ulang.
- [x] Menambahkan tombol kembali menuju Status Pendaftaran.

---

### 2. Pengujian yang Sudah Dilakukan

- [x] Menjalankan aplikasi Flutter menggunakan emulator Android.
- [x] Menguji tampilan Dashboard Orang Tua/Wali.
- [x] Menguji validasi Biodata Calon Murid.
- [x] Menguji pemilihan dokumen melalui File Manager Android.
- [x] Menguji navigasi tahapan pendaftaran hingga Konfirmasi.
- [x] Menguji tampilan ringkasan data pada halaman Konfirmasi.
- [x] Menguji dialog simulasi pengiriman pendaftaran.
- [x] Menguji halaman Status Pendaftaran.
- [x] Menguji tombol Cek Status dalam mode simulasi.
- [x] Menguji tampilan Belum Ada Pendaftaran.
- [x] Menguji tombol Mulai Pendaftaran dari halaman Status.
- [x] Menguji tampilan halaman Profil Orang Tua/Wali.
- [x] Menguji navigasi Dashboard menuju halaman Profil.
- [x] Menguji tombol Pendaftaran pada bottom navigation Dashboard.
- [x] Memperbaiki error sintaks pada beberapa file Flutter.

**Catatan:** Pengujian halaman frontend terbaru belum dilakukan secara menyeluruh. Beberapa fitur sudah dibuat dalam kode, tetapi masih perlu diperiksa melalui emulator.

---

### 3. Fitur yang Belum Selesai

#### Penyempurnaan Frontend
- [ ] Pengujian menyeluruh halaman Ubah Profil.
- [ ] Pengujian validasi halaman Ubah Password.
- [ ] Pengujian pembaruan nama dan nomor HP melalui GetX.
- [ ] Pengujian halaman Informasi Pendaftaran.
- [ ] Pengujian pencarian dan filter Daftar Sekolah & Kuota.
- [ ] Pengujian tombol Lihat Detail Sekolah.
- [ ] Pengujian halaman Pengumuman Hasil Seleksi.
- [ ] Pengujian navigasi Informasi Daftar Ulang.
- [ ] Pengujian lanjutan tampilan Draft Pendaftaran.
- [ ] Pemulihan data biodata ketika pengguna menekan tombol Ubah.
- [ ] Validasi dokumen tambahan berdasarkan jalur pendaftaran.
- [ ] Penyempurnaan navigasi seluruh halaman.
- [ ] Pemeriksaan akhir kesesuaian UI dengan Figma.
- [ ] Pengujian responsivitas pada berbagai ukuran layar Android.

#### Integrasi Backend
- [ ] Mengembangkan endpoint API menggunakan FastAPI.
- [ ] Mengintegrasikan Flutter dengan FastAPI.
- [ ] Mengimplementasikan autentikasi JWT.
- [ ] Mengintegrasikan login menggunakan akun Google.
- [ ] Menyimpan data profil pengguna ke database.
- [ ] Menyimpan biodata calon murid secara permanen.
- [ ] Mengimplementasikan upload dokumen ke server.
- [ ] Mengintegrasikan data sekolah dan kuota melalui API.
- [ ] Mengimplementasikan pengiriman pendaftaran ke server.
- [ ] Membuat nomor registrasi otomatis dari backend.
- [ ] Mengimplementasikan proses verifikasi pendaftaran.
- [ ] Mengambil hasil seleksi resmi dari backend.
- [ ] Mengintegrasikan database MariaDB dengan sistem administrasi Laravel.
- [ ] Mengimplementasikan perubahan password dan logout yang sebenarnya.

#### Pengujian dan Penyelesaian
- [ ] Menjalankan `flutter analyze` setelah seluruh perubahan frontend terbaru.
- [ ] Melakukan pengujian navigasi dan validasi seluruh halaman.
- [ ] Melakukan pengujian API FastAPI.
- [ ] Melakukan pengujian integrasi Flutter dan backend.
- [ ] Melakukan pengujian pada perangkat Android.
- [ ] Memperbaiki error dan warning yang ditemukan.
- [ ] Membuat APK Android.
- [ ] Menyelesaikan dokumentasi instalasi dan penggunaan aplikasi.

---

### 4. Batasan Pengembangan Saat Ini

- Aplikasi masih dalam tahap pengembangan frontend.
- Autentikasi Login dan Registrasi belum terhubung ke backend.
- Login menggunakan Google belum diimplementasikan secara nyata.
- Data profil dan pendaftaran disimpan sementara menggunakan GetX.
- Data sementara belum tersimpan permanen di database.
- Dokumen hanya dapat dipilih dari perangkat dan belum diunggah ke server.
- Tombol Kirim Pendaftaran masih menggunakan mode simulasi.
- Nomor registrasi, status verifikasi, dan hasil seleksi masih berupa data contoh.
- Informasi sekolah, akreditasi, dan kuota masih menggunakan data simulasi.
- Jadwal daftar ulang belum berasal dari penyelenggara SPMB.
- Fitur perubahan password dan keluar akun belum terhubung dengan layanan autentikasi.
- Integrasi Flutter, FastAPI, MariaDB, dan Laravel belum selesai.

---

### 5. Rencana Pengembangan Berikutnya

**Tahap Selanjutnya: Pengujian Frontend Secara Menyeluruh**

1. Memeriksa kode menggunakan `flutter analyze`.
2. Menjalankan aplikasi melalui emulator Android.
3. Menguji halaman Profil, Ubah Profil, dan Ubah Password.
4. Menguji halaman Informasi Pendaftaran.
5. Menguji halaman Daftar Sekolah & Kuota, termasuk pencarian dan filter.
6. Menguji halaman Pengumuman Hasil Seleksi dan Informasi Daftar Ulang.
7. Menguji ulang seluruh alur pendaftaran calon murid.
8. Memperbaiki navigasi, validasi, dan tampilan yang belum sesuai Figma.
9. Memperbarui dokumentasi setelah pengujian selesai.
10. Melanjutkan integrasi frontend dengan FastAPI, MariaDB, dan Laravel.

---

### 6. Teknologi yang Digunakan

- **Flutter & Dart:** Pengembangan aplikasi Android.
- **GetX:** Navigasi dan pengelolaan state aplikasi.
- **FastAPI:** Backend dan layanan API aplikasi mobile.
- **JWT:** Autentikasi pengguna yang direncanakan pada backend.
- **Laravel:** Sistem administrasi berbasis website.
- **MariaDB:** Database aplikasi yang akan diintegrasikan.
- **Google Stitch:** Pembuatan desain awal UI/UX.
- **Figma:** Penyempurnaan mockup dan desain antarmuka.
- **Android Studio:** Pengembangan dan pengujian aplikasi Android.
- **GitHub:** Penyimpanan source code dan dokumentasi proyek.

---

### 7. Catatan Pengembangan

Pengembangan aplikasi SPMB SD Mobile mengacu pada desain UI/UX yang dibuat menggunakan Google Stitch dan disempurnakan melalui Figma.

Aplikasi mobile dirancang untuk digunakan oleh orang tua/wali murid dalam melakukan pendaftaran Sekolah Dasar secara online.

Website administrasi berbasis Laravel tetap dipertahankan, sedangkan FastAPI direncanakan sebagai backend yang menghubungkan aplikasi Flutter dengan data pendaftaran.

Seluruh fitur frontend yang telah dibuat akan diperiksa dan disempurnakan sebelum memasuki tahap integrasi backend.

### 8. Titik Terakhir Pengerjaan

**Halaman Terakhir:** Informasi Daftar Ulang  
**Tahap Terakhir:** Pengembangan halaman frontend berdasarkan Figma  
**Status:** Kode frontend telah disiapkan, pengujian menyeluruh belum dilakukan.

**Pekerjaan Berikutnya:** Melakukan pengujian seluruh halaman frontend menggunakan emulator Android, dimulai dari Profil Orang Tua/Wali, Ubah Profil, dan Ubah Password, kemudian dilanjutkan dengan halaman informasi dan hasil seleksi.