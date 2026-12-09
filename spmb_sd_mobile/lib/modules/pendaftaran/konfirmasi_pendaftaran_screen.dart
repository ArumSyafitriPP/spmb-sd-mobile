import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/controllers/pendaftaran_controller.dart';

class KonfirmasiPendaftaranScreen extends StatelessWidget {
  const KonfirmasiPendaftaranScreen({super.key});

  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauCard = Color(0xFFF0FAF5);
  static const Color hijauIcon = Color(0xFFDDEFE5);
  static const Color krem = Color(0xFFE8E5DF);
  static const Color teksUtama = Color(0xFF202B28);
  static const Color teksSekunder = Color(0xFF617169);

  PendaftaranController get _pendaftaran =>
      Get.find<PendaftaranController>();

  String _nilai(String key) {
    final value = _pendaftaran.biodata[key];
    if (value == null || value.toString().trim().isEmpty) {
      return '-';
    }
    return value.toString();
  }

  String _formatTanggal(String tanggal) {
    final parsed = DateTime.tryParse(tanggal);
    if (parsed == null) return tanggal;

    const bulan = [
      'Januari', 'Februari', 'Maret', 'April',
      'Mei', 'Juni', 'Juli', 'Agustus',
      'September', 'Oktober', 'November', 'Desember',
    ];

    return '${parsed.day} ${bulan[parsed.month - 1]} ${parsed.year}';
  }

  String _namaDokumen(String key) {
    const nama = {
      'kk': 'Kartu Keluarga (KK)',
      'akta': 'Akta Kelahiran',
      'foto': 'Foto Calon Murid',
      'skl': 'Surat Keterangan Lulus',
      'pendukung': 'Dokumen Pendukung Jalur',
    };

    return nama[key] ?? key;
  }

  String _formatDokumen(String? extension) {
    final hasil = extension?.toUpperCase();
    if (hasil == null || hasil.isEmpty) return 'Dokumen';
    return hasil == 'JPEG' ? 'JPG' : hasil;
  }

  // Kembali melalui urutan halaman yang sudah dibuka:
  // Konfirmasi -> Sekolah -> Jalur -> Dokumen -> Biodata.
  void _kembaliKeTahap(BuildContext context, int jumlahKembali) {
    var sisa = jumlahKembali;

    Navigator.of(context).popUntil((route) {
      if (sisa == 0) return true;
      if (route.isFirst) return true;
      sisa--;
      return false;
    });
  }

  void _kirimPendaftaran(BuildContext context) {
    const dokumenWajib = ['kk', 'akta', 'foto'];

    final adaDokumenKurang = dokumenWajib.any(
          (key) => !_pendaftaran.dokumen.containsKey(key),
    );

    if (_pendaftaran.biodata.isEmpty ||
        adaDokumenKurang ||
        _pendaftaran.jalurDipilih.isEmpty ||
        _pendaftaran.sekolahDipilih.isEmpty) {
      Get.snackbar(
        'Data Belum Lengkap',
        'Periksa kembali biodata, dokumen, jalur, '
            'dan sekolah tujuan.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.info_outline,
                color: hijauTua,
              ),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Simulasi Pendaftaran',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
          content: const Text(
            'Data formulir sudah lengkap untuk pengujian '
                'frontend.\n\n'
                'Pendaftaran belum dikirim atau disimpan ke '
                'server karena FastAPI belum terintegrasi.',
            style: TextStyle(height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Tutup'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauTua,
                foregroundColor: Colors.white,
              ),
              child: const Text('Mengerti'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauMuda,
      appBar: _appBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _indikatorTahapan(),
                    const SizedBox(height: 22),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: hijauIcon,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.fact_check_outlined,
                            size: 14,
                            color: hijauTua,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Tahap Akhir Pemeriksaan',
                            style: TextStyle(
                              fontSize: 11,
                              color: teksSekunder,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Konfirmasi Data Pendaftaran',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Pastikan seluruh data yang Anda masukkan '
                          'sudah benar sebelum mengirim pendaftaran '
                          'calon siswa.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: teksSekunder,
                      ),
                    ),

                    const SizedBox(height: 23),
                    _kartuBiodata(context),
                    const SizedBox(height: 18),
                    _kartuDokumen(context),
                    const SizedBox(height: 18),
                    _kartuJalur(context),
                    const SizedBox(height: 18),
                    _kartuSekolah(context),
                    const SizedBox(height: 20),
                    _catatanPerhatian(),
                  ],
                ),
              ),
            ),
            _tombolBawah(context),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _appBar() {
    return AppBar(
      backgroundColor: hijauMuda,
      surfaceTintColor: hijauMuda,
      toolbarHeight: 66,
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
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: hijauIcon,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              color: hijauTua,
              size: 22,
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
                  'Konfirmasi Pendaftaran',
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
            color: Colors.white,
            size: 19,
          ),
        ),
        SizedBox(width: 20),
      ],
    );
  }

  Widget _indikatorTahapan() {
    const tahap = ['Murid', 'Dokumen', 'Jalur', 'Sekolah'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 15),
      color: Colors.white,
      child: Row(
        children: List.generate(tahap.length, (index) {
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
                            : hijauTua,
                      ),
                    ),
                    const CircleAvatar(
                      radius: 17,
                      backgroundColor: hijauTua,
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        color: index == tahap.length - 1
                            ? Colors.transparent
                            : hijauTua,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  tahap[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    color: teksSekunder,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _judulKartu({
    required IconData icon,
    required String judul,
    required VoidCallback onUbah,
  }) {
    return Row(
      children: [
        Container(
          width: 31,
          height: 31,
          decoration: const BoxDecoration(
            color: hijauIcon,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: hijauTua,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            judul,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: teksUtama,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: onUbah,
          style: TextButton.styleFrom(
            foregroundColor: teksSekunder,
            backgroundColor: const Color(0xFFF4F2EF),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          icon: const Icon(Icons.edit_outlined, size: 13),
          label: const Text(
            'Ubah',
            style: TextStyle(fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _wadahKartu(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: child,
    );
  }

  Widget _infoBiodata(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: teksSekunder,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: teksUtama,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _kartuBiodata(BuildContext context) {
    final tanggal = _nilai('tanggal_lahir');

    return _wadahKartu(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu(
            icon: Icons.assignment_ind_outlined,
            judul: 'Data Calon Murid',
            onUbah: () => _kembaliKeTahap(context, 4),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: hijauCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _infoBiodata('Nama Lengkap', _nilai('nama')),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _infoBiodata(
                        'NIK Siswa',
                        _nilai('nik'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _infoBiodata(
                        'NISN',
                        _nilai('nisn'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _infoBiodata(
                        'Tempat, Tanggal Lahir',
                        '${_nilai('tempat_lahir')}, '
                            '${_formatTanggal(tanggal)}',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _infoBiodata(
                        'Jenis Kelamin',
                        _nilai('jenis_kelamin'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _infoBiodata(
                  'Alamat Tempat Tinggal',
                  _nilai('alamat'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuDokumen(BuildContext context) {
    const urutan = [
      'kk',
      'akta',
      'foto',
      'skl',
      'pendukung',
    ];

    final dokumenTerpilih = urutan.where(
          (key) => _pendaftaran.dokumen.containsKey(key),
    );

    return _wadahKartu(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu(
            icon: Icons.folder_copy_outlined,
            judul: 'Dokumen Persyaratan',
            onUbah: () => _kembaliKeTahap(context, 3),
          ),
          const SizedBox(height: 13),

          if (dokumenTerpilih.isEmpty)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'Belum ada dokumen yang dipilih.',
                style: TextStyle(color: teksSekunder),
              ),
            ),

          ...dokumenTerpilih.map((key) {
            final file = _pendaftaran.dokumen[key]!;

            return Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.all(10),
              color: hijauCard,
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: hijauIcon,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.description_outlined,
                      size: 18,
                      color: hijauTua,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _namaDokumen(key),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: teksUtama,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${_formatDokumen(file.extension)}'
                              ' • ${file.name}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            color: teksSekunder,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD0F1E2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: hijauTua,
                          size: 12,
                        ),
                        SizedBox(width: 3),
                        Text(
                          'Dipilih',
                          style: TextStyle(
                            fontSize: 10,
                            color: hijauTua,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _kartuJalur(BuildContext context) {
    final jalur = _pendaftaran.jalurDipilih;

    String deskripsi;
    switch (jalur) {
      case 'Afirmasi':
        deskripsi =
        'Jalur bagi calon peserta didik yang memenuhi '
            'kriteria afirmasi sesuai ketentuan.';
        break;
      case 'Mutasi':
        deskripsi =
        'Jalur bagi calon peserta didik yang mengikuti '
            'perpindahan tugas orang tua/wali.';
        break;
      default:
        deskripsi =
        'Jalur berdasarkan domisili resmi calon murid '
            'sesuai ketentuan penerimaan.';
    }

    return _wadahKartu(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu(
            icon: Icons.signpost_outlined,
            judul: 'Jalur Pendaftaran',
            onUbah: () => _kembaliKeTahap(context, 2),
          ),
          const SizedBox(height: 13),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: hijauCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: hijauTua,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    'Jalur $jalur',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  deskripsi,
                  style: const TextStyle(
                    fontSize: 12,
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

  Widget _kartuSekolah(BuildContext context) {
    final nama = _pendaftaran.sekolahDipilih;

    // Detail di bawah hanya contoh dari Figma.
    const sekolahContoh = {
      'SD Negeri 1 Bojong': [
        'Jl. Bojong Raya No. 12, Kel. Bojong',
        '0.8 km',
        'A',
      ],
      'SD Negeri 2 Bojong': [
        'Jl. Mawar Indah No. 45, Kel. Bojong',
        '1.4 km',
        'A',
      ],
      'SD Negeri 3 Bojong': [
        'Jl. Melati RT 03/RW 04, Kel. Bojong',
        '2.1 km',
        'B',
      ],
      'SD Negeri 4 Bojong': [
        'Jl. Raya Bojong Baru No. 8, Kel. Bojong',
        '2.6 km',
        'B',
      ],
    };

    final detail = sekolahContoh[nama];

    return _wadahKartu(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulKartu(
            icon: Icons.apartment_outlined,
            judul: 'Sekolah Tujuan',
            onUbah: () => _kembaliKeTahap(context, 1),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: hijauCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama.isEmpty ? 'Belum memilih sekolah' : nama,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: teksUtama,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  detail == null
                      ? 'Detail sekolah belum tersedia.'
                      : detail[0],
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: teksSekunder,
                  ),
                ),
                if (detail != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: hijauTua,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          'Jarak contoh: ${detail[1]} '
                              '• Akreditasi contoh: ${detail[2]}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: teksSekunder,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _catatanPerhatian() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      color: const Color(0xFFE5E9E3),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline,
            color: teksSekunder,
            size: 22,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Perhatian',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: teksUtama,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Pastikan seluruh informasi sesuai dengan '
                      'dokumen asli. Setelah fitur pengiriman '
                      'diaktifkan, perubahan data akan mengikuti '
                      'ketentuan panitia SPMB.',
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

  Widget _tombolBawah(BuildContext context) {
    return Container(
      width: double.infinity,
      color: hijauMuda,
      padding: const EdgeInsets.fromLTRB(28, 12, 28, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => _kirimPendaftaran(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauTua,
                foregroundColor: Colors.white,
                elevation: 2,
                shape: const StadiumBorder(),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Kirim Pendaftaran',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 9),
                  Icon(Icons.send_outlined, size: 19),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(
                Icons.arrow_back,
                size: 18,
              ),
              label: const Text(
                'Kembali ke Langkah Sebelumnya',
                style: TextStyle(fontSize: 12),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE0F3E9),
                foregroundColor: teksUtama,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
