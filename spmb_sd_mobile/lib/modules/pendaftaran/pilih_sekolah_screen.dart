import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/controllers/pendaftaran_controller.dart';
import 'konfirmasi_pendaftaran_screen.dart';

class PilihSekolahScreen extends StatefulWidget {
  const PilihSekolahScreen({super.key});

  @override
  State<PilihSekolahScreen> createState() => _PilihSekolahScreenState();
}

class _Sekolah {
  final String nama;
  final String alamat;
  final String jarak;
  final String akreditasi;

  const _Sekolah({
    required this.nama,
    required this.alamat,
    required this.jarak,
    required this.akreditasi,
  });
}

class _PilihSekolahScreenState extends State<PilihSekolahScreen> {
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauCard = Color(0xFFE5F5ED);
  static const Color hijauIcon = Color(0xFFD8F0E5);
  static const Color krem = Color(0xFFE8E5DF);
  static const Color teksUtama = Color(0xFF202B28);
  static const Color teksSekunder = Color(0xFF617169);

  final PendaftaranController _pendaftaran = Get.find<PendaftaranController>();

  final TextEditingController _searchController = TextEditingController();

  // Data contoh berdasarkan desain Figma.
  // Nantinya diganti dengan data dari FastAPI.
  static const List<_Sekolah> _daftarSekolah = [
    _Sekolah(
      nama: 'SD Negeri 1 Bojong',
      alamat: 'Jl. Bojong Raya No. 12,\nKel. Bojong, Kec. ...',
      jarak: '0.8 km',
      akreditasi: 'A',
    ),
    _Sekolah(
      nama: 'SD Negeri 2 Bojong',
      alamat: 'Jl. Mawar Indah No. 45,\nKel. Bojong, Kec. ...',
      jarak: '1.4 km',
      akreditasi: 'A',
    ),
    _Sekolah(
      nama: 'SD Negeri 3 Bojong',
      alamat: 'Jl. Melati RT 03/RW 04,\nKel. Bojong, Kec. ...',
      jarak: '2.1 km',
      akreditasi: 'B',
    ),
    _Sekolah(
      nama: 'SD Negeri 4 Bojong',
      alamat: 'Jl. Raya Bojong Baru No. 8,\nKel. Bojong, ...',
      jarak: '2.6 km',
      akreditasi: 'B',
    ),
  ];

  String _kataKunci = '';

  String get _sekolahDipilih => _pendaftaran.sekolahDipilih;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _pilihSekolah(String nama) {
    setState(() {
      _pendaftaran.pilihSekolah(nama);
    });
  }

  void _simpanDanLanjut() {
    if (_sekolahDipilih.isEmpty) {
      _pesan(
        'Pilih Sekolah',
        'Silakan pilih satu sekolah tujuan terlebih dahulu.',
      );
      return;
    }

    // Pilihan sekolah sudah tersimpan sementara di GetX Controller.
    // Lanjut ke halaman konfirmasi; belum mengirim data ke database.
    Get.to(() => const KonfirmasiPendaftaranScreen());
  }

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

  List<_Sekolah> get _hasilPencarian {
    final keyword = _kataKunci.trim().toLowerCase();

    if (keyword.isEmpty) {
      return _daftarSekolah;
    }

    return _daftarSekolah.where((sekolah) {
      return sekolah.nama.toLowerCase().contains(keyword) ||
          sekolah.alamat.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasilPencarian;

    return Scaffold(
      backgroundColor: hijauMuda,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 8, 28, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _indikatorTahapan(),

                    const SizedBox(height: 23),

                    const Text(
                      'Pilih Sekolah Tujuan',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Pilih sekolah dasar negeri tujuan '
                      'pendaftaran calon murid baru.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.65,
                        color: teksSekunder,
                      ),
                    ),

                    const SizedBox(height: 18),

                    _informasiJalur(),

                    const SizedBox(height: 17),

                    _pencarianSekolah(),

                    const SizedBox(height: 16),

                    if (hasil.isEmpty)
                      _hasilKosong()
                    else
                      ...hasil.map(
                        (sekolah) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _kartuSekolah(sekolah),
                        ),
                      ),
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

  // ========================================
  // HEADER
  // ========================================

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      toolbarHeight: 66,
      backgroundColor: hijauMuda,
      surfaceTintColor: hijauMuda,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: const Icon(Icons.arrow_back, color: teksUtama),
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
            child: const Icon(Icons.school_outlined, color: hijauTua, size: 21),
          ),

          const SizedBox(width: 9),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SPMB SD',
                  style: TextStyle(fontSize: 11, color: teksSekunder),
                ),
                Text(
                  'Pilih Sekolah Tujuan',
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
          child: Icon(Icons.person_outline, color: Colors.white, size: 19),
        ),
        SizedBox(width: 20),
      ],
    );
  }

  // ========================================
  // INDIKATOR 4 TAHAP
  // ========================================

  Widget _indikatorTahapan() {
    const tahapan = ['Data Murid', 'Dokumen', 'Jalur', 'Sekolah'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(27),
      ),
      child: Row(
        children: List.generate(tahapan.length, (index) {
          final selesai = index < 3;
          final aktif = index == 3;

          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 2,
                        color: index == 0 ? Colors.transparent : hijauTua,
                      ),
                    ),

                    Container(
                      width: 35,
                      height: 35,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: hijauTua,
                        border: aktif
                            ? Border.all(
                                color: const Color(0xFFB8D9CB),
                                width: 3,
                              )
                            : null,
                      ),
                      child: selesai
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 19,
                            )
                          : const Text(
                              '4',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),

                    Expanded(
                      child: Container(
                        height: 2,
                        color: index == 3 ? Colors.transparent : hijauTua,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 7),

                Text(
                  tahapan[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: aktif ? FontWeight.w700 : FontWeight.normal,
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

  // ========================================
  // INFORMASI
  // ========================================

  Widget _informasiJalur() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE5E9E5),
        borderRadius: BorderRadius.circular(27),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: hijauTua, size: 21),

          SizedBox(width: 10),

          Expanded(
            child: Text(
              'Pilihan sekolah disesuaikan dengan '
              'jalur yang telah dipilih. Pastikan '
              'jarak dan alamat sesuai dengan '
              'berkas pendukung.',
              style: TextStyle(fontSize: 12, height: 1.65, color: teksSekunder),
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // PENCARIAN SEKOLAH
  // ========================================

  Widget _pencarianSekolah() {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() {
          _kataKunci = value;
        });
      },
      style: const TextStyle(fontSize: 13),
      decoration: InputDecoration(
        hintText: 'Cari nama sekolah atau lokasi...',
        hintStyle: const TextStyle(fontSize: 12, color: Colors.black45),
        prefixIcon: const Icon(Icons.search, color: teksSekunder, size: 21),
        suffixIcon: _kataKunci.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _kataKunci = '';
                  });
                },
                icon: const Icon(Icons.close, size: 18),
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ========================================
  // KARTU PILIHAN SEKOLAH
  // ========================================

  Widget _kartuSekolah(_Sekolah sekolah) {
    final terpilih = _sekolahDipilih == sekolah.nama;

    return Material(
      color: terpilih ? hijauCard : Colors.white,
      borderRadius: BorderRadius.circular(27),
      child: InkWell(
        onTap: () => _pilihSekolah(sekolah.nama),
        borderRadius: BorderRadius.circular(27),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(27),
            border: Border.all(
              color: terpilih ? const Color(0xFFD7EDE2) : Colors.transparent,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: hijauIcon,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.apartment_outlined,
                  color: hijauTua,
                  size: 21,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sekolah.nama,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      sekolah.alamat,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: teksSekunder,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: terpilih
                            ? const Color(0xFFF0F6F0)
                            : const Color(0xFFF4F3EF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.near_me_outlined,
                            color: hijauTua,
                            size: 13,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              'Jarak: ${sekolah.jarak} • '
                              'Akreditasi ${sekolah.akreditasi}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: teksUtama,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Padding(
                padding: const EdgeInsets.only(top: 23),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: terpilih ? hijauTua : const Color(0xFFE1F0E8),
                  ),
                  child: terpilih
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hasilKosong() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Column(
        children: [
          Icon(Icons.search_off_outlined, color: teksSekunder, size: 35),
          SizedBox(height: 9),
          Text(
            'Sekolah tidak ditemukan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: teksUtama,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Coba gunakan nama atau lokasi lainnya.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: teksSekunder),
          ),
        ],
      ),
    );
  }

  // ========================================
  // TOMBOL BAWAH
  // ========================================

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
                icon: const Icon(Icons.arrow_back, size: 18),
                label: const Text(
                  'Kembali',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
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
                        'Simpan dan Lanjut',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward, size: 18),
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
