
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../profil/profil_screen.dart';
import '../status/status_pendaftaran_screen.dart';

class InformasiPendaftaranScreen extends StatelessWidget {
  const InformasiPendaftaranScreen({super.key});

  // ==========================================
  // WARNA APLIKASI
  // ==========================================

  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauPucat = Color(0xFFDFF2E9);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);
  static const Color abuLembut = Color(0xFFE7EBE6);

  // ==========================================
  // HEADER
  // ==========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: hijauTua,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              color: Colors.white,
              size: 21,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SPMB SD',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: teksUtama,
                  ),
                ),
                Text(
                  'Informasi Pendaftaran',
                  style: TextStyle(
                    fontSize: 11,
                    color: teksKedua,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Get.snackbar(
                'Pemberitahuan',
                'Belum ada pemberitahuan dari server.',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.white,
                margin: const EdgeInsets.all(16),
              );
            },
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: hijauTua,
            ),
          ),
          InkWell(
            onTap: () => Get.to(() => const ProfilScreen()),
            borderRadius: BorderRadius.circular(30),
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: hijauTua,
              child: Icon(
                Icons.person_outline,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // KOMPONEN UMUM
  // ==========================================

  Widget _kartu({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(18),
    Color warna = Colors.white,
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: hijauTua.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _judulKartu(String judul) {
    return Text(
      judul,
      style: const TextStyle(
        color: teksUtama,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _ikonLingkaran(
      IconData ikon, {
        Color warna = hijauPucat,
        double ukuran = 35,
      }) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        color: warna,
        shape: BoxShape.circle,
      ),
      child: Icon(
        ikon,
        size: 19,
        color: hijauTua,
      ),
    );
  }

  // ==========================================
  // JUDUL HALAMAN
  // ==========================================

  Widget _judulHalaman() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Informasi Pendaftaran',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: teksUtama,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Panduan dan persyaratan penerimaan murid baru '
              'Sekolah Dasar.',
          style: TextStyle(
            fontSize: 12,
            height: 1.6,
            color: teksKedua,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: hijauPucat,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_month_outlined,
                color: hijauTua,
                size: 15,
              ),
              SizedBox(width: 6),
              Text(
                'Tahun Ajaran 2026/2027',
                style: TextStyle(
                  color: hijauTua,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // INFORMASI UMUM
  // ==========================================

  Widget _informasiUmum() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _ikonLingkaran(Icons.info_outline),
              const SizedBox(width: 12),
              Expanded(
                child: _judulKartu('Pendaftaran Murid Baru'),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            'Pendaftaran murid baru SD dilakukan secara online '
                'melalui aplikasi SPMB SD. Orang tua/wali dapat '
                'melengkapi data calon murid, mengunggah dokumen, '
                'memilih jalur penerimaan, dan menentukan sekolah '
                'tujuan.',
            style: TextStyle(
              color: teksKedua,
              fontSize: 12,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // PERSYARATAN PENDAFTARAN
  // ==========================================

  Widget _barisSyarat(String tulisan) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: hijauTua,
            size: 19,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              tulisan,
              style: const TextStyle(
                color: teksKedua,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _persyaratan() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu('Persyaratan Pendaftaran'),
          _barisSyarat(
            'Usia calon murid mengikuti ketentuan SPMB '
                'yang berlaku.',
          ),
          _barisSyarat(
            'Memiliki dokumen identitas calon murid.',
          ),
          _barisSyarat(
            'Orang tua/wali memiliki akun SPMB SD.',
          ),
          _barisSyarat(
            'Data yang dimasukkan harus benar dan sesuai '
                'dokumen resmi.',
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DOKUMEN PERSYARATAN
  // ==========================================

  Widget _barisDokumen(IconData ikon, String nama) {
    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: hijauMuda,
              shape: BoxShape.circle,
            ),
            child: Icon(
              ikon,
              color: hijauTua,
              size: 16,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                nama,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: teksUtama,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dokumenPersyaratan() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu('Dokumen yang Perlu Disiapkan'),
          _barisDokumen(
            Icons.family_restroom_outlined,
            'Kartu Keluarga (KK)',
          ),
          _barisDokumen(
            Icons.description_outlined,
            'Akta Kelahiran',
          ),
          _barisDokumen(
            Icons.image_outlined,
            'Pasfoto calon murid',
          ),
          _barisDokumen(
            Icons.workspace_premium_outlined,
            'Surat Keterangan Lulus (jika diperlukan)',
          ),
          _barisDokumen(
            Icons.folder_open_outlined,
            'Dokumen pendukung jalur Afirmasi atau Mutasi '
                '(sesuai persyaratan)',
          ),
          const SizedBox(height: 17),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: hijauMuda,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.upload_file_outlined,
                  color: hijauTua,
                  size: 20,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Format dokumen PDF, JPG, atau PNG. '
                        'Ukuran maksimal 5 MB per file.',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.5,
                      color: hijauTua,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // JALUR PENDAFTARAN
  // ==========================================

  Widget _kartuJalur({
    required String judul,
    required String deskripsi,
    required IconData ikon,
    required Color warna,
  }) {
    return _kartu(
      warna: warna,
      padding: const EdgeInsets.all(15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ikonLingkaran(ikon, ukuran: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: teksUtama,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  deskripsi,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.6,
                    color: teksKedua,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _jalurPendaftaran() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _judulKartu('Jalur Pendaftaran'),
        const SizedBox(height: 14),
        _kartuJalur(
          judul: 'Domisili',
          deskripsi:
          'Pendaftaran berdasarkan wilayah tempat tinggal '
              'calon murid.',
          ikon: Icons.location_on_outlined,
          warna: Colors.white,
        ),
        const SizedBox(height: 10),
        _kartuJalur(
          judul: 'Afirmasi',
          deskripsi:
          'Pendaftaran bagi calon murid yang memenuhi '
              'kriteria afirmasi sesuai ketentuan.',
          ikon: Icons.volunteer_activism_outlined,
          warna: const Color(0xFFE2F4EC),
        ),
        const SizedBox(height: 10),
        _kartuJalur(
          judul: 'Mutasi',
          deskripsi:
          'Pendaftaran berdasarkan perpindahan tugas '
              'orang tua/wali atau ketentuan mutasi '
              'yang berlaku.',
          ikon: Icons.swap_horiz,
          warna: const Color(0xFFDCEEE5),
        ),
      ],
    );
  }

  // ==========================================
  // JADWAL PENDAFTARAN
  // ==========================================

  Widget _jadwalPendaftaran() {
    const tahapan = [
      'Pembukaan Pendaftaran',
      'Pengisian Formulir dan Upload Dokumen',
      'Verifikasi Berkas',
      'Proses Seleksi',
      'Pengumuman Hasil Seleksi',
    ];

    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu('Jadwal Pendaftaran'),
          const SizedBox(height: 17),
          for (int i = 0; i < tahapan.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 18,
                    child: Column(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: hijauPucat,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: hijauTua,
                              width: 1.5,
                            ),
                          ),
                        ),
                        if (i != tahapan.length - 1)
                          Expanded(
                            child: Container(
                              width: 2,
                              color: hijauPucat,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: i == tahapan.length - 1 ? 0 : 18,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}. ${tahapan[i]}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: teksUtama,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Jadwal akan diumumkan.',
                            style: TextStyle(
                              fontSize: 11,
                              color: teksKedua,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ==========================================
  // ALUR PENDAFTARAN
  // ==========================================

  Widget _alurPendaftaran() {
    const langkah = [
      (
      'Daftar atau masuk ke akun SPMB.',
      Icons.login_outlined,
      ),
      (
      'Lengkapi biodata calon murid.',
      Icons.badge_outlined,
      ),
      (
      'Unggah dokumen persyaratan.',
      Icons.cloud_upload_outlined,
      ),
      (
      'Pilih jalur pendaftaran.',
      Icons.alt_route_outlined,
      ),
      (
      'Pilih sekolah tujuan.',
      Icons.school_outlined,
      ),
      (
      'Periksa dan konfirmasi data pendaftaran.',
      Icons.task_alt_outlined,
      ),
      (
      'Pantau status dan hasil seleksi.',
      Icons.fact_check_outlined,
      ),
    ];

    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu('Alur Pendaftaran'),
          const SizedBox(height: 12),
          for (int i = 0; i < langkah.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: hijauTua,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      langkah[i].$1,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: teksUtama,
                      ),
                    ),
                  ),
                  Icon(
                    langkah[i].$2,
                    color: hijauTua,
                    size: 19,
                  ),
                ],
              ),
            ),
            if (i < langkah.length - 1)
              const Divider(
                height: 1,
                color: Color(0xFFF0F2EF),
              ),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // TOMBOL MULAI PENDAFTARAN
  // ==========================================

  Widget _tombolMulai() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              Get.to(() => const DataCalonMuridScreen());
            },
            label: const Text(
              'Mulai Pendaftaran',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            icon: const Icon(
              Icons.arrow_forward,
              size: 18,
            ),
            iconAlignment: IconAlignment.end,
            style: ElevatedButton.styleFrom(
              backgroundColor: hijauTua,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Pastikan seluruh informasi telah dibaca '
              'sebelum memulai pendaftaran.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            height: 1.5,
            color: teksKedua,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // BOTTOM NAVIGATION
  // ==========================================

  Widget _navItem(
      IconData ikon,
      String label,
      bool aktif,
      VoidCallback onTap,
      ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                ikon,
                size: 23,
                color: aktif ? hijauTua : teksKedua,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight:
                  aktif ? FontWeight.bold : FontWeight.normal,
                  color: aktif ? hijauTua : teksKedua,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: hijauMuda,
        border: Border(
          top: BorderSide(color: abuLembut),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _navItem(
              Icons.home_outlined,
              'Beranda',
              false,
                  () => Get.offAll(() => const DashboardScreen()),
            ),
            _navItem(
              Icons.edit_document,
              'Pendaftaran',
              false,
                  () => Get.to(() => const DataCalonMuridScreen()),
            ),
            _navItem(
              Icons.fact_check_outlined,
              'Status',
              false,
                  () => Get.to(() => const StatusPendaftaranScreen()),
            ),
            _navItem(
              Icons.person_outline,
              'Profil',
              false,
                  () => Get.to(() => const ProfilScreen()),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAMPILAN UTAMA
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauMuda,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  16, 12, 16, 28,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _judulHalaman(),
                    const SizedBox(height: 21),
                    _informasiUmum(),
                    const SizedBox(height: 19),
                    _persyaratan(),
                    const SizedBox(height: 19),
                    _dokumenPersyaratan(),
                    const SizedBox(height: 24),
                    _jalurPendaftaran(),
                    const SizedBox(height: 19),
                    _jadwalPendaftaran(),
                    const SizedBox(height: 19),
                    _alurPendaftaran(),
                    const SizedBox(height: 23),
                    _tombolMulai(),
                  ],
                ),
              ),
            ),
            _bottomNavigation(),
          ],
        ),
      ),
    );
  }
}
