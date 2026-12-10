import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/pendaftaran_controller.dart';
import 'pilih_sekolah_screen.dart';

class PilihJalurScreen extends StatefulWidget {
  const PilihJalurScreen({super.key});

  @override
  State<PilihJalurScreen> createState() => _PilihJalurScreenState();
}

class _PilihJalurScreenState extends State<PilihJalurScreen> {
  // Warna sesuai desain Figma
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauCard = Color(0xFFE0F2E9);
  static const Color hijauInfo = Color(0xFFE8F9F1);
  static const Color abuMuda = Color(0xFFE5E4E0);
  static const Color krem = Color(0xFFE8E5DF);
  static const Color teksUtama = Color(0xFF202B28);
  static const Color teksSekunder = Color(0xFF59655F);

  // Mengambil controller pendaftaran
  final PendaftaranController _pendaftaran =
  Get.find<PendaftaranController>();

  // Mengambil pilihan jalur yang tersimpan
  String get _jalurDipilih => _pendaftaran.jalurDipilih;

  // Menyimpan pilihan jalur ke GetX Controller
  void _pilihJalur(String jalur) {
    setState(() {
      final jalurSebelumnya = _pendaftaran.jalurDipilih;

      // Jika jalur diganti, dokumen pendukung lama
      // perlu dipilih kembali agar sesuai jalur baru.
      if (jalurSebelumnya.isNotEmpty &&
          jalurSebelumnya != jalur) {
        _pendaftaran.hapusDokumen('pendukung');
      }

      _pendaftaran.pilihJalur(jalur);
    });
  }


  void _simpanDanLanjut() {
    // 1. Pastikan jalur sudah dipilih.
    if (_jalurDipilih.isEmpty) {
      Get.snackbar(
        'Pilih Jalur',
        'Silakan pilih salah satu jalur pendaftaran.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // 2. Periksa dokumen pendukung jalur.
    final membutuhkanDokumenPendukung =
        _jalurDipilih == 'Afirmasi' ||
            _jalurDipilih == 'Mutasi';

    final adaDokumenPendukung =
    _pendaftaran.dokumen.containsKey('pendukung');

    if (membutuhkanDokumenPendukung &&
        !adaDokumenPendukung) {
      final keterangan = _jalurDipilih == 'Afirmasi'
          ? 'Silakan unggah bukti kelayakan afirmasi '
          'sesuai ketentuan pendaftaran.'
          : 'Silakan unggah surat penugasan atau '
          'dokumen pendukung mutasi orang tua/wali.';

      Get.snackbar(
        'Dokumen Pendukung Diperlukan',
        keterangan,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 5),
      );
      return;
    }

    // 3. Simpan pilihan jalur.
    _pendaftaran.pilihJalur(_jalurDipilih);

    // 4. Lanjut ke halaman Pilih Sekolah.
    Get.to(() => const PilihSekolahScreen());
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
                padding: const EdgeInsets.fromLTRB(
                  28,
                  12,
                  28,
                  24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _indikatorTahapan(),

                    const SizedBox(height: 28),

                    const Text(
                      'Pilih Jalur Pendaftaran',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Tentukan satu jalur penerimaan murid baru '
                          'yang sesuai dengan kriteria calon peserta didik.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: teksSekunder,
                      ),
                    ),

                    const SizedBox(height: 23),

                    _kartuJalur(
                      judul: 'Jalur Domisili',
                      nilai: 'Domisili',
                      icon: Icons.location_on_outlined,
                      keterangan:
                      'Jalur seleksi berdasarkan jarak tempat '
                          'tinggal resmi calon peserta didik ke '
                          'sekolah terdekat.',
                      informasi:
                      'Kuota terbanyak sesuai radius '
                          'kelurahan/desa domisili resmi.',
                      iconInfo: Icons.location_on_outlined,
                      label: 'Pilihan Utama',
                    ),

                    const SizedBox(height: 16),

                    _kartuJalur(
                      judul: 'Jalur Afirmasi',
                      nilai: 'Afirmasi',
                      icon: Icons.volunteer_activism_outlined,
                      keterangan:
                      'Diperuntukkan bagi calon peserta didik '
                          'dari keluarga ekonomi tidak mampu atau '
                          'penyandang disabilitas.',
                      informasi:
                      'Memerlukan bukti kepemilikan KIP, PKH, '
                          'atau surat keterangan resmi.',
                      iconInfo: Icons.description_outlined,
                    ),

                    const SizedBox(height: 16),

                    _kartuJalur(
                      judul: 'Jalur Mutasi',
                      nilai: 'Mutasi',
                      icon: Icons.swap_horiz,
                      keterangan:
                      'Diperuntukkan bagi calon murid yang '
                          'mengikuti perpindahan tugas orang '
                          'tua/wali kerja resmi.',
                      informasi:
                      'Memerlukan surat penugasan resmi '
                          'dari instansi atau perusahaan.',
                      iconInfo: Icons.badge_outlined,
                    ),

                    const SizedBox(height: 23),

                    _catatanPenting(),
                  ],
                ),
              ),
            ),

            _tombolNavigasi(),
          ],
        ),
      ),
    );
  }

  // =========================================
  // APP BAR
  // =========================================

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      toolbarHeight: 66,
      backgroundColor: hijauMuda,
      surfaceTintColor: hijauMuda,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: const Icon(
          Icons.arrow_back,
          color: teksUtama,
        ),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: const BoxDecoration(
              color: Color(0xFFD8F0E5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              size: 22,
              color: hijauTua,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SPMB SD',
                  style: TextStyle(
                    fontSize: 11,
                    color: teksSekunder,
                  ),
                ),
                Text(
                  'Pilih Jalur Pendaftaran',
                  overflow: TextOverflow.ellipsis,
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
      actions: const [
        CircleAvatar(
          radius: 17,
          backgroundColor: hijauTua,
          child: Icon(
            Icons.person_outline,
            size: 19,
            color: Colors.white,
          ),
        ),
        SizedBox(width: 20),
      ],
    );
  }

  // =========================================
  // INDIKATOR TAHAP PENDAFTARAN
  // =========================================

  Widget _indikatorTahapan() {
    const tahapan = [
      'Data Murid',
      'Dokumen',
      'Jalur',
      'Sekolah',
    ];

    return Row(
      children: List.generate(tahapan.length, (index) {
        final selesai = index < 2;
        final aktif = index == 2;

        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 2,
                      color: index == 0
                          ? Colors.transparent
                          : index <= 2
                          ? hijauTua
                          : const Color(0xFFD8E5DE),
                    ),
                  ),

                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: selesai || aktif
                          ? hijauTua
                          : const Color(0xFFE4E4E1),
                      shape: BoxShape.circle,
                      border: aktif
                          ? Border.all(
                        color: const Color(0xFFB9DCCD),
                        width: 3,
                      )
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: selesai
                        ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 20,
                    )
                        : Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: aktif
                            ? Colors.white
                            : teksSekunder,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      height: 2,
                      color: index < 2
                          ? hijauTua
                          : index == 3
                          ? Colors.transparent
                          : const Color(0xFFD8E5DE),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                tahapan[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: teksSekunder,
                  fontWeight: aktif
                      ? FontWeight.w700
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // =========================================
  // KARTU PILIHAN JALUR
  // =========================================

  Widget _kartuJalur({
    required String judul,
    required String nilai,
    required IconData icon,
    required String keterangan,
    required String informasi,
    required IconData iconInfo,
    String? label,
  }) {
    final terpilih = _jalurDipilih == nilai;

    return Material(
      color: terpilih ? hijauCard : Colors.white,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: () => _pilihJalur(nilai),
        borderRadius: BorderRadius.circular(28),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 17, 16, 17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: terpilih
                  ? const Color(0xFFD7EBE0)
                  : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: terpilih ? hijauTua : abuMuda,
                    ),
                    child: terpilih
                        ? const Icon(
                      Icons.circle,
                      size: 10,
                      color: Colors.white,
                    )
                        : null,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 5,
                      children: [
                        Text(
                          judul,
                          style: const TextStyle(
                            color: teksUtama,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        if (label != null && terpilih)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: hijauTua,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              label,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 6),

                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: terpilih
                          ? Colors.white
                          : hijauInfo,
                    ),
                    child: Icon(
                      icon,
                      color: hijauTua,
                      size: 19,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.only(left: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      keterangan,
                      style: const TextStyle(
                        color: teksSekunder,
                        fontSize: 13,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      color: terpilih
                          ? Colors.white.withValues(alpha: 0.82)
                          : hijauInfo,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            iconInfo,
                            size: 17,
                            color: hijauTua,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              informasi,
                              style: const TextStyle(
                                fontSize: 11,
                                height: 1.55,
                                color: teksSekunder,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================
  // CATATAN PENTING
  // =========================================

  Widget _catatanPenting() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: krem,
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: teksUtama,
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catatan Penting Jalur',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: teksUtama,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Setiap jalur memiliki persyaratan dokumen '
                      'dan kuota yang berbeda. Pastikan jalur '
                      'yang dipilih sudah sesuai serta dokumen '
                      'pendukung telah dilengkapi sebelum '
                      'mengirim pendaftaran. Perubahan jalur '
                      'setelah verifikasi mengikuti ketentuan panitia.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.6,
                    color: teksSekunder,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // TOMBOL NAVIGASI BAWAH
  // =========================================

  Widget _tombolNavigasi() {
    return Container(
      color: hijauMuda,
      padding: const EdgeInsets.fromLTRB(28, 12, 28, 18),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(
                  Icons.arrow_back,
                  size: 18,
                ),
                label: const Text(
                  'Kembali',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: krem,
                  foregroundColor: teksUtama,
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
              ),
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            flex: 3,
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _simpanDanLanjut,
                style: ElevatedButton.styleFrom(
                  backgroundColor: hijauTua,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: const StadiumBorder(),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'Simpan & Lanjut',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(
                      Icons.arrow_forward,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
