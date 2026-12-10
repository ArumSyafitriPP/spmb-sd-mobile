import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/controllers/pendaftaran_controller.dart';
import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../pendaftaran/konfirmasi_pendaftaran_screen.dart';
import '../dokumen/upload_dokumen_screen.dart';
import '../profil/profil_screen.dart';
import '../pendaftaran/pilih_jalur_screen.dart';
import '../pendaftaran/pilih_sekolah_screen.dart';

class StatusPendaftaranScreen extends StatefulWidget {
  const StatusPendaftaranScreen({super.key});

  @override
  State<StatusPendaftaranScreen> createState() =>
      _StatusPendaftaranScreenState();
}

class _StatusPendaftaranScreenState
    extends State<StatusPendaftaranScreen> {
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauLembut = Color(0xFFE2F4EB);
  static const Color hijauIcon = Color(0xFFD7EEE3);
  static const Color teksUtama = Color(0xFF202B28);
  static const Color teksKedua = Color(0xFF65726B);

  final PendaftaranController _pendaftaran =
  Get.find<PendaftaranController>();

  // Data ini hanya CONTOH berdasarkan Figma.
  // Bukan nomor registrasi yang diterbitkan server.
  static const String nomorContoh = 'SPMB202600123';

  String get _namaMurid {
    final nama = _pendaftaran.biodata['nama']?.toString().trim();
    return nama == null || nama.isEmpty
        ? 'Belum ada data calon murid'
        : nama;
  }

  String get _jalur => _pendaftaran.jalurDipilih;

  String get _sekolah => _pendaftaran.sekolahDipilih;

  void _pesan(String judul, String isi) {
    Get.snackbar(
      judul,
      isi,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  void _cekStatus() {
    _pesan(
      'Mode Simulasi',
      'Belum ada status dari server. '
          'Pengecekan status akan aktif setelah '
          'FastAPI terintegrasi.',
    );
  }

  Future<void> _lanjutkanDraft() async {
    // 1. Biodata belum tersedia.
    if (_pendaftaran.biodata.isEmpty) {
      await Get.to(() => const DataCalonMuridScreen());
    } else {
      // 2. Memeriksa kelengkapan dokumen umum.
      const dokumenWajib = ['kk', 'akta', 'foto'];

      final dokumenUmumLengkap = dokumenWajib.every(
            (key) => _pendaftaran.dokumen.containsKey(key),
      );

      if (!dokumenUmumLengkap) {
        await Get.to(() => const UploadDokumenScreen());
      } else {
        // 3. Memeriksa pilihan jalur.
        final jalur = _pendaftaran.jalurDipilih;

        if (jalur.isEmpty) {
          await Get.to(() => const PilihJalurScreen());
        } else {
          // 4. Memeriksa dokumen pendukung jalur.
          final membutuhkanPendukung =
              jalur == 'Afirmasi' || jalur == 'Mutasi';

          final pendukungLengkap =
          _pendaftaran.dokumen.containsKey('pendukung');

          if (membutuhkanPendukung && !pendukungLengkap) {
            await Get.to(() => const UploadDokumenScreen());
          } else if (_pendaftaran.sekolahDipilih.isEmpty) {
            // 5. Jalur lengkap, tetapi sekolah belum dipilih.
            await Get.to(() => const PilihSekolahScreen());
          } else {
            // 6. Seluruh data tersedia.
            await Get.to(() => const KonfirmasiPendaftaranScreen());
          }
        }
      }
    }

    // Memperbarui tampilan Status ketika kembali.
    if (mounted) {
      setState(() {});
    }
  }

  void _lihatDetail() {
    if (_pendaftaran.biodata.isEmpty) {
      _pesan(
        'Belum Ada Data',
        'Isi biodata calon murid terlebih dahulu.',
      );
      return;
    }

    Get.to(() => const KonfirmasiPendaftaranScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauMuda,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 10, 28, 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _judulHalaman(),
                    const SizedBox(height: 22),
                    if (_pendaftaran.sudahMengirimPendaftaran) ...[
                      _kartuStatus(),
                      const SizedBox(height: 25),
                      _judulAlur(),
                      const SizedBox(height: 14),
                      _kartuAlur(),
                      const SizedBox(height: 24),
                      _kartuDetailSiswa(),
                      const SizedBox(height: 20),
                      _pemberitahuan(),
                    ] else if (_pendaftaran.memilikiDraft)
                      _tampilanDraftPendaftaran()
                    else
                      _tampilanBelumMendaftar(),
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

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: hijauMuda,
      surfaceTintColor: hijauMuda,
      elevation: 0,
      toolbarHeight: 68,
      titleSpacing: 22,
      title: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: hijauIcon,
              shape: BoxShape.circle,
            ),
            child: const Icon(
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
                    fontSize: 11,
                    color: teksKedua,
                  ),
                ),
                Text(
                  'Status Pendaftaran',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {
            _pesan(
              'Pemberitahuan',
              'Belum ada pemberitahuan dari server.',
            );
          },
          icon: const Icon(
            Icons.notifications_none_outlined,
            color: teksUtama,
          ),
        ),
        InkWell(
          onTap: () {
            Get.to(() => const ProfilScreen());
          },
        borderRadius: BorderRadius.circular(30),
          child:const CircleAvatar(
          radius: 17,
          backgroundColor: hijauTua,
          child: Icon(
            Icons.person_outline,
            color: Colors.white,
            size: 19,
          ),
          ),
        ),
        const SizedBox(width: 22),
      ],
    );
  }

  Widget _judulHalaman() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'TAHUN AJARAN 2026/2027',
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 0.6,
            color: teksKedua,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Status\nPendaftaran',
                style: TextStyle(
                  fontSize: 25,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: teksUtama,
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: _cekStatus,
              icon: const Icon(
                Icons.refresh,
                size: 18,
              ),
              label: const Text(
                'Cek\nStatus',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.1,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauIcon,
                foregroundColor: hijauTua,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ),
      ],
    );
  }


  Widget _tampilanDraftPendaftaran() {
    final nama = _pendaftaran.biodata['nama']?.toString() ??
        _pendaftaran.biodata['namaLengkap']?.toString() ??
        'Calon Murid';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label status draft
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4DC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.edit_document,
                  color: Color(0xFF946200),
                  size: 17,
                ),
                SizedBox(width: 8),
                Text(
                  'DRAFT • Belum Dikirim',
                  style: TextStyle(
                    color: Color(0xFF946200),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Pendaftaran Belum Dikirim',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263D34),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Anda sudah mulai mengisi formulir pendaftaran. '
                'Silakan lanjutkan dan periksa kembali semua data '
                'sebelum mengirim pendaftaran.',
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF69766F),
            ),
          ),

          const SizedBox(height: 22),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEAFBF3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nama Calon Murid',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF69766F),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3F6959),
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 17,
                      color: Color(0xFF3F6959),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Data masih tersimpan sementara.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF3F6959),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed:  _lanjutkanDraft,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Lanjutkan Pendaftaran'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3F6959),
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _tampilanBelumMendaftar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 35,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: const BoxDecoration(
              color: hijauLembut,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.assignment_outlined,
              size: 38,
              color: hijauTua,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Belum Ada Pendaftaran',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: teksUtama,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Anda belum memiliki data pendaftaran '
                'calon murid. Silakan mulai pendaftaran '
                'untuk melengkapi biodata dan dokumen '
                'persyaratan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: teksKedua,
            ),
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                Get.to(() => const DataCalonMuridScreen());
              },
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Mulai Pendaftaran'),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauTua,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuStatus() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nomor Registrasi',
            style: TextStyle(
              fontSize: 12,
              color: teksKedua,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Expanded(
                child: Text(
                  nomorContoh,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: hijauTua,
                  ),
                ),
              ),
              IconButton(
                onPressed: () async {
                  await Clipboard.setData(
                    const ClipboardData(text: nomorContoh),
                  );
                  _pesan(
                    'Nomor Contoh Disalin',
                    'Ini nomor simulasi, bukan nomor resmi.',
                  );
                },
                icon: const Icon(
                  Icons.copy_outlined,
                  color: hijauTua,
                  size: 19,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          _chip(
            'SIMULASI • Menunggu Verifikasi',
            Icons.hourglass_top,
          ),
          const SizedBox(height: 17),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(13),
            color: hijauLembut,
            child: const Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: hijauTua,
                  size: 19,
                ),
                SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tanggal Pengajuan • Contoh',
                        style: TextStyle(
                          fontSize: 11,
                          color: teksKedua,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        '15 Juni 2026, 09:30 WIB',
                        style: TextStyle(
                          fontSize: 13,
                          color: teksUtama,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            color: hijauLembut,
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: hijauTua,
                  size: 20,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Contoh tampilan: berkas sedang '
                        'menunggu verifikasi panitia SPMB. '
                        'Proses sebenarnya belum dimulai '
                        'karena pendaftaran belum dikirim.',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.55,
                      color: teksKedua,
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

  Widget _chip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFDCEDE5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: hijauTua,
            size: 15,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: const TextStyle(
                color: hijauTua,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _judulAlur() {
    return const Row(
      children: [
        Expanded(
          child: Text(
            'Alur Proses Pendaftaran',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: teksUtama,
            ),
          ),
        ),
        Text(
          'Contoh • 2 dari 4',
          style: TextStyle(
            fontSize: 11,
            color: hijauTua,
          ),
        ),
      ],
    );
  }

  Widget _kartuAlur() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        18, 22, 18, 22,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Column(
        children: [
          _langkahProses(
            nomor: 1,
            judul: 'Pendaftaran Dikirim',
            keterangan: '15 Juni 2026 • 09:30 WIB',
            penjelasan:
            'Formulir biodata anak dan berkas digital '
                'telah berhasil diunggah ke sistem.',
            icon: Icons.check,
            status: 'Selesai',
            warna: hijauTua,
            terakhir: false,
          ),
          _langkahProses(
            nomor: 2,
            judul: 'Verifikasi Dokumen',
            keterangan: '15 – 18 Juni 2026',
            penjelasan:
            'Panitia sedang memeriksa kelengkapan '
                'Kartu Keluarga dan Akta Kelahiran.',
            icon: Icons.fact_check_outlined,
            status: 'Sedang Berlangsung',
            warna: const Color(0xFFAAD9C4),
            terakhir: false,
          ),
          _langkahProses(
            nomor: 3,
            judul: 'Seleksi Afirmasi & Zonasi',
            keterangan: 'Jadwal: 20 – 22 Juni 2026',
            penjelasan:
            'Penilaian dan pemeringkatan sesuai '
                'jalur penerimaan dan sekolah tujuan.',
            icon: Icons.how_to_reg_outlined,
            status: 'Belum Dimulai',
            warna: hijauIcon,
            terakhir: false,
          ),
          _langkahProses(
            nomor: 4,
            judul: 'Pengumuman Kelulusan',
            keterangan: 'Jadwal: 25 Juni 2026',
            penjelasan:
            'Hasil seleksi akan ditampilkan '
                'melalui akun pendaftar.',
            icon: Icons.campaign_outlined,
            status: 'Belum Dimulai',
            warna: hijauIcon,
            terakhir: true,
          ),
        ],
      ),
    );
  }

  Widget _langkahProses({
    required int nomor,
    required String judul,
    required String keterangan,
    required String penjelasan,
    required IconData icon,
    required String status,
    required Color warna,
    required bool terakhir,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: warna,
                  child: Icon(
                    icon,
                    size: 19,
                    color: nomor == 1
                        ? Colors.white
                        : hijauTua,
                  ),
                ),
                if (!terakhir)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 4,
                      ),
                      width: 2,
                      color: nomor == 1
                          ? hijauTua
                          : const Color(0xFFDCE9E1),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: terakhir ? 0 : 25,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Langkah $nomor • $status',
                    style: TextStyle(
                      color: nomor <= 2
                          ? hijauTua
                          : teksKedua,
                      fontSize: 11,
                      fontWeight: nomor <= 2
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    judul,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: teksUtama,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    keterangan,
                    style: const TextStyle(
                      fontSize: 11,
                      color: teksKedua,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    penjelasan,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: teksKedua,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuDetailSiswa() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 17,
                backgroundColor: hijauIcon,
                child: Icon(
                  Icons.assignment_ind_outlined,
                  color: hijauTua,
                  size: 19,
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Detail Calon Siswa',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: teksUtama,
                  ),
                ),
              ),
              _chip('Preview', Icons.visibility_outlined),
            ],
          ),
          const SizedBox(height: 18),
          _barisDetail(
            Icons.face_outlined,
            'Nama Lengkap',
            _namaMurid,
          ),
          const SizedBox(height: 9),
          _barisDetail(
            Icons.account_tree_outlined,
            'Jalur Masuk',
            _jalur == 'Domisili'
                ? 'Domisili (Zonasi)'
                : _jalur,
          ),
          const SizedBox(height: 9),
          _barisDetail(
            Icons.apartment_outlined,
            'Pilihan Sekolah',
            _sekolah,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 49,
            child: ElevatedButton(
              onPressed: _lihatDetail,
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauIcon,
                foregroundColor: teksUtama,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Lihat Detail Pendaftaran',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 7),
                  Icon(
                    Icons.chevron_right,
                    size: 19,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _barisDetail(
      IconData icon,
      String label,
      String value,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 13,
        horizontal: 10,
      ),
      color: hijauMuda,
      child: Row(
        children: [
          Icon(
            icon,
            color: hijauTua,
            size: 17,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: teksKedua,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: teksUtama,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pemberitahuan() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: hijauLembut,
        borderRadius: BorderRadius.circular(26),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: hijauIcon,
            child: Icon(
              Icons.chat_bubble_outline,
              color: hijauTua,
              size: 19,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pemberitahuan Otomatis',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: teksUtama,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Saat fitur backend tersedia, '
                      'perkembangan pendaftaran dapat '
                      'diperiksa melalui halaman ini.',
                  style: TextStyle(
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

  Widget _bottomNavigation() {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: const BoxDecoration(
        color: hijauMuda,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE0ECE4),
          ),
        ),
      ),
      child: Row(
        children: [
          _itemNavigasi(
            Icons.home_outlined,
            'Beranda',
            aktif: false,
            onTap: () {
              Get.offAll(() => const DashboardScreen());
            },
          ),
          _itemNavigasi(
            Icons.app_registration_outlined,
            'Pendaftaran',
            aktif: false,
            onTap: () {
              Get.to(() => const DataCalonMuridScreen());
            },
          ),
          _itemNavigasi(
            Icons.fact_check_outlined,
            'Status',
            aktif: true,
            onTap: () {},
          ),
          _itemNavigasi(
            Icons.person_outline,
            'Profil',
            aktif: false,
            onTap: () {
              Get.to(() => const ProfilScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _itemNavigasi(
      IconData icon,
      String label, {
        required bool aktif,
        required VoidCallback onTap,
      }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 5,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22,
                color: aktif ? hijauTua : teksKedua,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: aktif
                      ? FontWeight.w700
                      : FontWeight.normal,
                  color: aktif ? hijauTua : teksKedua,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
