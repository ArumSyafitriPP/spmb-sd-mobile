import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/controllers/pendaftaran_controller.dart';
import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/konfirmasi_pendaftaran_screen.dart';
import '../profil/profil_screen.dart';
import 'informasi_daftar_ulang_screen.dart';

enum StatusHasilSeleksi {
  belumDiumumkan,
  diterima,
  tidakDiterima,
}

class HasilSeleksiScreen extends StatefulWidget {
  const HasilSeleksiScreen({super.key});

  @override
  State<HasilSeleksiScreen> createState() =>
      _HasilSeleksiScreenState();
}

class _HasilSeleksiScreenState extends State<HasilSeleksiScreen> {
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauPucat = Color(0xFFDFF2E9);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);

  // Hasil seleksi belum tersedia dari backend.
  // Pilihan status ini hanya untuk preview desain.
  StatusHasilSeleksi _status = StatusHasilSeleksi.belumDiumumkan;

  PendaftaranController get _pendaftaran =>
      Get.find<PendaftaranController>();

  String get _namaSiswa {
    final data = _pendaftaran.biodata;

    final nama = data['namaLengkap'] ??
        data['nama_lengkap'] ??
        data['nama'];

    if (nama == null || nama.toString().trim().isEmpty) {
      return 'Andi Pratama (Contoh)';
    }

    return nama.toString();
  }

  String get _jalur => _pendaftaran.jalurDipilih;

  String get _sekolah => _pendaftaran.sekolahDipilih;

  void _pesanSimulasi(String judul, String pesan) {
    Get.snackbar(
      judul,
      pesan,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back,
              color: teksUtama,
            ),
          ),
          const SizedBox(width: 4),
          const CircleAvatar(
            radius: 19,
            backgroundColor: hijauPucat,
            child: Icon(
              Icons.school_outlined,
              color: hijauTua,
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
                    color: teksKedua,
                    fontSize: 12,
                  ),
                ),
                Text(
                  'Hasil Seleksi',
                  style: TextStyle(
                    color: teksUtama,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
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
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pengantar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: hijauPucat,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '✿ Tahun Ajaran 2026/2027',
            style: TextStyle(
              fontSize: 11,
              color: hijauTua,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Pengumuman resmi kelulusan calon peserta '
              'didik baru tingkat sekolah dasar.',
          style: TextStyle(
            fontSize: 13,
            height: 1.6,
            color: teksKedua,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'MODE SIMULASI • Bukan hasil seleksi resmi',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: hijauTua,
          ),
        ),
      ],
    );
  }

  Widget _pilihanSimulasi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preview Tampilan Hasil',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: teksUtama,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Pilih kondisi untuk melihat desain. '
                'Pilihan ini tidak mengubah data pendaftaran.',
            style: TextStyle(
              fontSize: 11,
              color: teksKedua,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<StatusHasilSeleksi>(
            initialValue: _status,
            isExpanded: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: hijauMuda,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: StatusHasilSeleksi.belumDiumumkan,
                child: Text('Belum Diumumkan'),
              ),
              DropdownMenuItem(
                value: StatusHasilSeleksi.diterima,
                child: Text('Diterima (Simulasi)'),
              ),
              DropdownMenuItem(
                value: StatusHasilSeleksi.tidakDiterima,
                child: Text('Tidak Diterima (Simulasi)'),
              ),
            ],
            onChanged: (nilai) {
              if (nilai != null) {
                setState(() => _status = nilai);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _barisDetail(
      IconData ikon,
      String label,
      String nilai,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      color: const Color(0xFFF0FAF5),
      child: Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: hijauPucat,
            child: Icon(
              ikon,
              color: hijauTua,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: teksKedua,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  nilai,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuHasilDiterima() {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: hijauTua.withValues(alpha: 0.06),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 34,
            backgroundColor: hijauPucat,
            child: Icon(
              Icons.workspace_premium_outlined,
              color: hijauTua,
              size: 38,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 8,
            ),
            decoration: const BoxDecoration(
              color: hijauTua,
              borderRadius: BorderRadius.all(
                Radius.circular(30),
              ),
            ),
            child: const Text(
              'DITERIMA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Selamat! Calon siswa dinyatakan',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: teksUtama,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Text(
            'DITERIMA',
            style: TextStyle(
              color: hijauTua,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'di sekolah pilihan pertama.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: teksUtama,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 25),
          _barisDetail(
            Icons.face_outlined,
            'Nama Calon Siswa',
            _namaSiswa,
          ),
          _barisDetail(
            Icons.badge_outlined,
            'Nomor Registrasi',
            'SPMB202600123 (Contoh)',
          ),
          _barisDetail(
            Icons.route_outlined,
            'Jalur Pendaftaran',
            _jalur,
          ),
          _barisDetail(
            Icons.apartment_outlined,
            'Sekolah Diterima',
            _sekolah,
          ),
          _barisDetail(
            Icons.calendar_month_outlined,
            'Tanggal Pengumuman',
            '20 Juni 2026 (Contoh)',
          ),
        ],
      ),
    );
  }

  Widget _kartuBelumDiumumkan() {
    return _kartuStatusSederhana(
      ikon: Icons.hourglass_empty_outlined,
      judul: 'BELUM DIUMUMKAN',
      deskripsi:
      'Hasil seleksi belum tersedia. Silakan '
          'pantau pengumuman dari penyelenggara SPMB SD.',
      warna: hijauTua,
    );
  }

  Widget _kartuTidakDiterima() {
    return _kartuStatusSederhana(
      ikon: Icons.info_outline,
      judul: 'TIDAK DITERIMA',
      deskripsi:
      'Dalam contoh tampilan ini, calon murid '
          'belum berhasil diterima di sekolah tujuan. '
          'Informasi tindak lanjut mengikuti ketentuan '
          'resmi dari penyelenggara.',
      warna: const Color(0xFF826C58),
    );
  }

  Widget _kartuStatusSederhana({
    required IconData ikon,
    required String judul,
    required String deskripsi,
    required Color warna,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: hijauPucat,
            child: Icon(
              ikon,
              color: warna,
              size: 38,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            judul,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: warna,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            deskripsi,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: teksKedua,
            ),
          ),
        ],
      ),
    );
  }

  Widget _informasiDaftarUlang() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFFE6ECE5),
        borderRadius: BorderRadius.circular(27),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: hijauTua,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pemberitahuan Daftar Ulang Fisik',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: teksUtama,
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  'Berdasarkan contoh desain, proses '
                      'daftar ulang dilakukan secara langsung '
                      '(offline) di sekolah yang menerima '
                      'calon murid. Jadwal dan dokumen resmi '
                      'akan diumumkan oleh penyelenggara.',
                  style: TextStyle(
                    color: teksKedua,
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tombol({
    required String label,
    required VoidCallback onTap,
    bool utama = true,
    IconData? ikon,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor:
          utama ? hijauTua : const Color(0xFFDCEEE5),
          foregroundColor:
          utama ? Colors.white : teksUtama,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (ikon != null) ...[
              const SizedBox(width: 9),
              Icon(ikon, size: 19),
            ],
          ],
        ),
      ),
    );
  }

  Widget _tombolNavigasi() {
    return Column(
      children: [
        if (_status == StatusHasilSeleksi.diterima) ...[
          _tombol(
            label: 'Lihat Jadwal Daftar Ulang',
            ikon: Icons.calendar_month_outlined,
            onTap: () {
              Get.to(() => const InformasiDaftarUlangScreen());
            },
          ),
          const SizedBox(height: 10),
        ],
        _tombol(
          label: 'Lihat Detail Pendaftaran',
          utama: false,
          ikon: Icons.assignment_outlined,
          onTap: () {
            if (_pendaftaran.biodata.isEmpty) {
              _pesanSimulasi(
                'Belum Ada Pendaftaran',
                'Isi biodata terlebih dahulu untuk '
                    'melihat detail pendaftaran.',
              );
            } else {
              Get.to(
                    () => const KonfirmasiPendaftaranScreen(),
              );
            }
          },
        ),
        const SizedBox(height: 18),
        TextButton.icon(
          onPressed: () =>
              Get.offAll(() => const DashboardScreen()),
          icon: const Icon(Icons.home_outlined),
          label: const Text('Kembali ke Beranda'),
          style: TextButton.styleFrom(
            foregroundColor: hijauTua,
          ),
        ),
      ],
    );
  }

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
                  28, 12, 28, 30,
                ),
                child: Column(
                  children: [
                    _pengantar(),
                    const SizedBox(height: 19),
                    _pilihanSimulasi(),
                    const SizedBox(height: 20),
                    if (_status ==
                        StatusHasilSeleksi.belumDiumumkan)
                      _kartuBelumDiumumkan()
                    else if (_status ==
                        StatusHasilSeleksi.diterima)
                      _kartuHasilDiterima()
                    else
                      _kartuTidakDiterima(),
                    if (_status ==
                        StatusHasilSeleksi.diterima) ...[
                      const SizedBox(height: 20),
                      _informasiDaftarUlang(),
                    ],
                    const SizedBox(height: 25),
                    _tombolNavigasi(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
