
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/controllers/pendaftaran_controller.dart';
import '../profil/profil_screen.dart';
import '../status/status_pendaftaran_screen.dart';

class InformasiDaftarUlangScreen extends StatelessWidget {
  const InformasiDaftarUlangScreen({super.key});

  // ==========================================
  // WARNA APLIKASI
  // ==========================================

  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauPucat = Color(0xFFDFF2E9);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);
  static const Color abuLembut = Color(0xFFE6E9E3);

  // ==========================================
  // DATA SEMENTARA
  // ==========================================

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

  String get _sekolah {
    return _pendaftaran.sekolahDipilih;
  }

  // ==========================================
  // HEADER
  // ==========================================

  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back,
              color: teksUtama,
            ),
          ),
          const SizedBox(width: 6),
          const CircleAvatar(
            radius: 20,
            backgroundColor: hijauPucat,
            child: Icon(
              Icons.school_outlined,
              color: hijauTua,
              size: 23,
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
                    fontSize: 12,
                    color: teksKedua,
                  ),
                ),
                Text(
                  'Informasi Daftar Ulang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              Get.to(() => const ProfilScreen());
            },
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
  // KOMPONEN KARTU
  // ==========================================

  Widget _kartu({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(20),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: child,
    );
  }

  Widget _ikonLingkaran(IconData ikon) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: hijauPucat,
        shape: BoxShape.circle,
      ),
      child: Icon(
        ikon,
        size: 21,
        color: hijauTua,
      ),
    );
  }

  Widget _judulBagian({
    required IconData ikon,
    required String judul,
    required String subjudul,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ikonLingkaran(ikon),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                judul,
                style: const TextStyle(
                  color: teksUtama,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subjudul,
                style: const TextStyle(
                  color: teksKedua,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // STATUS HASIL SELEKSI
  // ==========================================

  Widget _kartuStatus() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'STATUS HASIL SELEKSI',
                      style: TextStyle(
                        color: teksKedua,
                        fontSize: 11,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Pendaftaran\nTerverifikasi',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFCCF1E0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: hijauTua,
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Diterima',
                      style: TextStyle(
                        color: hijauTua,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Selamat! Pada contoh hasil seleksi ini, '
                'calon siswa dinyatakan lolos dan dapat '
                'melanjutkan tahapan verifikasi berkas '
                'fisik secara langsung.',
            style: TextStyle(
              color: teksKedua,
              fontSize: 12,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // KOMPONEN BARIS INFORMASI
  // ==========================================

  Widget _barisInformasi({
    required String label,
    required String nilai,
    IconData? ikon,
    String? keterangan,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: hijauMuda,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ikon != null) ...[
            Icon(
              ikon,
              color: hijauTua,
              size: 20,
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: teksKedua,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  nilai,
                  style: const TextStyle(
                    color: teksUtama,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (keterangan != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    keterangan,
                    style: const TextStyle(
                      color: teksKedua,
                      fontSize: 11,
                      height: 1.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DATA CALON MURID
  // ==========================================

  Widget _kartuDataMurid() {
    return _kartu(
      child: Column(
        children: [
          _judulBagian(
            ikon: Icons.face_outlined,
            judul: 'Data Calon Murid',
            subjudul: 'Identitas pendaftar SPMB SD 2026/2027',
          ),
          const SizedBox(height: 22),
          _barisInformasi(
            label: 'Nama Lengkap',
            nilai: _namaSiswa,
          ),
          const SizedBox(height: 12),
          _barisInformasi(
            label: 'Sekolah Tujuan',
            nilai: _sekolah,
            ikon: Icons.apartment_outlined,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // JADWAL DAN LOKASI
  // ==========================================

  Widget _kartuJadwal() {
    return _kartu(
      child: Column(
        children: [
          _judulBagian(
            ikon: Icons.event_available_outlined,
            judul: 'Jadwal & Lokasi Daftar Ulang',
            subjudul: 'Wajib hadir sesuai jadwal resmi',
          ),
          const SizedBox(height: 21),
          _barisInformasi(
            label: 'Tanggal Pelaksanaan (Contoh)',
            nilai: '1–5 Juli 2026',
            ikon: Icons.calendar_month_outlined,
          ),
          const SizedBox(height: 12),
          _barisInformasi(
            label: 'Waktu Layanan (Contoh)',
            nilai: '08.00–14.00 WIB',
            ikon: Icons.access_time_outlined,
          ),
          const SizedBox(height: 12),
          _barisInformasi(
            label: 'Tempat / Ruangan (Contoh)',
            nilai: _sekolah,
            ikon: Icons.location_on_outlined,
            keterangan: 'Ruang Panitia SPMB SD',
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DOKUMEN FISIK
  // ==========================================

  Widget _dokumenFisik({
    required IconData ikon,
    required String judul,
    required String keterangan,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: hijauMuda,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: hijauPucat,
              shape: BoxShape.circle,
            ),
            child: Icon(
              ikon,
              color: hijauTua,
              size: 17,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    color: teksUtama,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  keterangan,
                  style: const TextStyle(
                    color: teksKedua,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuDokumen() {
    return _kartu(
      child: Column(
        children: [
          _judulBagian(
            ikon: Icons.folder_open_outlined,
            judul: 'Dokumen Fisik yang Harus Dibawa',
            subjudul: 'Diserahkan langsung ke loket sekolah',
          ),
          const SizedBox(height: 20),
          _dokumenFisik(
            ikon: Icons.description_outlined,
            judul: 'Kartu Keluarga (KK)',
            keterangan:
            'Membawa dokumen asli beserta 1 rangkap '
                'fotokopi.',
          ),
          const SizedBox(height: 12),
          _dokumenFisik(
            ikon: Icons.badge_outlined,
            judul: 'Akta Kelahiran',
            keterangan:
            'Membawa dokumen asli beserta 1 rangkap '
                'fotokopi.',
          ),
          const SizedBox(height: 12),
          _dokumenFisik(
            ikon: Icons.verified_user_outlined,
            judul: 'Dokumen Persyaratan Jalur Masuk',
            keterangan:
            'Bukti domisili resmi atau dokumen '
                'pendukung jalur pendaftaran sesuai '
                'ketentuan.',
          ),
        ],
      ),
    );
  }

  // ==========================================
  // PERHATIAN
  // ==========================================

  Widget _kartuPerhatian() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: abuLembut,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info,
            color: hijauTua,
            size: 21,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Perhatian',
                  style: TextStyle(
                    color: teksUtama,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Daftar ulang pada contoh alur ini '
                      'dilakukan secara langsung (offline) '
                      'di sekolah tujuan. Ikuti jadwal dan '
                      'ketentuan resmi dari panitia SPMB. '
                      'Keterlambatan dapat memengaruhi '
                      'proses penerimaan sesuai aturan '
                      'penyelenggara.',
                  style: TextStyle(
                    color: teksKedua,
                    fontSize: 12,
                    height: 1.7,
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
  // TOMBOL KEMBALI KE STATUS PENDAFTARAN
  // ==========================================

  Widget _tombolKembali() {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: ElevatedButton.icon(
        onPressed: () {
          Get.to(() => const StatusPendaftaranScreen());
        },
        icon: const Icon(
          Icons.arrow_back,
          size: 19,
        ),
        label: const Text(
          'Kembali ke Status Pendaftaran',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: hijauTua,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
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
                  28,
                  12,
                  28,
                  32,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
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
                            Icons.info_outline,
                            color: hijauTua,
                            size: 16,
                          ),
                          SizedBox(width: 7),
                          Text(
                            'MODE SIMULASI • DATA CONTOH',
                            style: TextStyle(
                              color: hijauTua,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 17),
                    _kartuStatus(),
                    const SizedBox(height: 18),
                    _kartuDataMurid(),
                    const SizedBox(height: 18),
                    _kartuJadwal(),
                    const SizedBox(height: 18),
                    _kartuDokumen(),
                    const SizedBox(height: 18),
                    _kartuPerhatian(),
                    const SizedBox(height: 24),
                    _tombolKembali(),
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
