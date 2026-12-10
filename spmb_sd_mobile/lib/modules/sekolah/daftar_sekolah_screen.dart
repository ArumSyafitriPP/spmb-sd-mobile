
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../profil/profil_screen.dart';
import '../status/status_pendaftaran_screen.dart';

// ==========================================
// MODEL DATA SEKOLAH SEMENTARA
// ==========================================

class DataSekolah {
  final String nama;
  final String alamat;
  final String kecamatan;
  final String akreditasi;
  final int dayaTampung;
  final int kuotaTersedia;

  const DataSekolah({
    required this.nama,
    required this.alamat,
    required this.kecamatan,
    required this.akreditasi,
    required this.dayaTampung,
    required this.kuotaTersedia,
  });

  int get jumlahTerisi => dayaTampung - kuotaTersedia;

  double get persentaseTerisi =>
      dayaTampung == 0 ? 0 : jumlahTerisi / dayaTampung;

  String get status =>
      persentaseTerisi >= 0.9 ? 'Hampir Penuh' : 'Masih Tersedia';
}

class DaftarSekolahScreen extends StatefulWidget {
  const DaftarSekolahScreen({super.key});

  @override
  State<DaftarSekolahScreen> createState() =>
      _DaftarSekolahScreenState();
}

class _DaftarSekolahScreenState extends State<DaftarSekolahScreen> {
  // ==========================================
  // WARNA
  // ==========================================

  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauPucat = Color(0xFFDFF2E9);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);
  static const Color abuLembut = Color(0xFFE6E3DC);

  final TextEditingController _pencarianController =
  TextEditingController();

  String _pencarian = '';
  String _kecamatanDipilih = 'Semua';
  String _statusDipilih = 'Semua';

  // Data simulasi sesuai desain Figma.
  static const List<DataSekolah> _sekolah = [
    DataSekolah(
      nama: 'SD Negeri 1 Bojong',
      alamat: 'Jl. Bojong Raya No. 12, Kec. Bojonggede',
      kecamatan: 'Bojonggede',
      akreditasi: 'A',
      dayaTampung: 60,
      kuotaTersedia: 28,
    ),
    DataSekolah(
      nama: 'SD Negeri 2 Bojong',
      alamat: 'Jl. Bojong Indah No. 45, Kec. Bojonggede',
      kecamatan: 'Bojonggede',
      akreditasi: 'A',
      dayaTampung: 60,
      kuotaTersedia: 22,
    ),
    DataSekolah(
      nama: 'SD Negeri 3 Bojong',
      alamat: 'Jl. Raya Susukan No. 8, Kec. Bojonggede',
      kecamatan: 'Bojonggede',
      akreditasi: 'B',
      dayaTampung: 56,
      kuotaTersedia: 12,
    ),
    DataSekolah(
      nama: 'SD Negeri 4 Bojong',
      alamat: 'Jl. Pahlawan No. 21, Kec. Bojonggede',
      kecamatan: 'Bojonggede',
      akreditasi: 'A',
      dayaTampung: 60,
      kuotaTersedia: 4,
    ),
  ];

  @override
  void dispose() {
    _pencarianController.dispose();
    super.dispose();
  }

  // ==========================================
  // FILTER DATA SEKOLAH
  // ==========================================

  List<DataSekolah> get _hasilFilter {
    return _sekolah.where((sekolah) {
      final cocokPencarian =
          sekolah.nama.toLowerCase().contains(
            _pencarian.toLowerCase(),
          ) ||
              sekolah.alamat.toLowerCase().contains(
                _pencarian.toLowerCase(),
              );

      final cocokKecamatan =
          _kecamatanDipilih == 'Semua' ||
              sekolah.kecamatan == _kecamatanDipilih;

      final cocokStatus =
          _statusDipilih == 'Semua' ||
              sekolah.status == _statusDipilih;

      return cocokPencarian && cocokKecamatan && cocokStatus;
    }).toList();
  }

  void _pilihKecamatan() {
    Get.bottomSheet(
      _pilihanFilter(
        judul: 'Filter Kecamatan',
        pilihan: const ['Semua', 'Bojonggede'],
        dipilih: _kecamatanDipilih,
        onPilih: (nilai) {
          setState(() => _kecamatanDipilih = nilai);
          Get.back();
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _pilihStatusKuota() {
    Get.bottomSheet(
      _pilihanFilter(
        judul: 'Filter Status Kuota',
        pilihan: const [
          'Semua',
          'Masih Tersedia',
          'Hampir Penuh',
        ],
        dipilih: _statusDipilih,
        onPilih: (nilai) {
          setState(() => _statusDipilih = nilai);
          Get.back();
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _pilihanFilter({
    required String judul,
    required List<String> pilihan,
    required String dipilih,
    required ValueChanged<String> onPilih,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              judul,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: teksUtama,
              ),
            ),
            const SizedBox(height: 12),
            for (final nilai in pilihan)
              ListTile(
                title: Text(nilai),
                trailing: nilai == dipilih
                    ? const Icon(
                  Icons.check_circle,
                  color: hijauTua,
                )
                    : null,
                onTap: () => onPilih(nilai),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HEADER
  // ==========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
      child: Row(
        children: [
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
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: teksUtama,
                  ),
                ),
                Text(
                  'Daftar Sekolah & Kuota',
                  style: TextStyle(
                    color: teksKedua,
                    fontSize: 11,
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
              radius: 19,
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

  // ==========================================
  // JUDUL HALAMAN
  // ==========================================

  Widget _judulHalaman() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFCBEFE0),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_month_outlined,
                color: hijauTua,
                size: 16,
              ),
              SizedBox(width: 6),
              Text(
                'Tahun Ajaran 2026/2027',
                style: TextStyle(
                  color: hijauTua,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Daftar Sekolah & Kuota',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: teksUtama,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Lihat informasi sekolah dasar dan daya tampung '
              'penerimaan murid baru.',
          style: TextStyle(
            fontSize: 13,
            height: 1.6,
            color: teksKedua,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // RINGKASAN KUOTA
  // ==========================================

  Widget _kotakRingkasan(
      String angka,
      String keterangan,
      Color warna,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              angka,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: hijauTua,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              keterangan,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                color: teksUtama,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ringkasanKuota() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: const Color(0xFFE0E9E2),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Ringkasan Kuota',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: teksUtama,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: abuLembut,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'DATA CONTOH',
                  style: TextStyle(
                    fontSize: 10,
                    color: teksKedua,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _kotakRingkasan(
                '12',
                'Total Sekolah',
                const Color(0xFFE5F6EF),
              ),
              const SizedBox(width: 8),
              _kotakRingkasan(
                '720',
                'Daya Tampung',
                const Color(0xFFEAF8F2),
              ),
              const SizedBox(width: 8),
              _kotakRingkasan(
                '245',
                'Kuota Tersedia',
                const Color(0xFFDDF2E8),
              ),
            ],
          ),
          const SizedBox(height: 9),
          const Text(
            'Ringkasan contoh seluruh wilayah. '
                'Empat sekolah ditampilkan sebagai sampel.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              color: teksKedua,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // PENCARIAN DAN FILTER
  // ==========================================

  Widget _chipFilter(
      String tulisan, {
        required bool aktif,
        required VoidCallback onTap,
      }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor:
        aktif ? hijauTua : Colors.white,
        foregroundColor:
        aktif ? Colors.white : teksUtama,
        side: BorderSide(
          color: aktif
              ? hijauTua
              : const Color(0xFFD7DFD9),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 9,
        ),
        minimumSize: const Size(0, 36),
        shape: const StadiumBorder(),
        visualDensity: VisualDensity.compact,
      ),
      child: Text(
        tulisan,
        style: const TextStyle(fontSize: 11),
      ),
    );
  }

  Widget _pencarianDanFilter() {
    return Column(
      children: [
        TextField(
          controller: _pencarianController,
          onChanged: (nilai) {
            setState(() => _pencarian = nilai.trim());
          },
          decoration: InputDecoration(
            hintText: 'Cari nama atau lokasi sekolah...',
            hintStyle: const TextStyle(
              fontSize: 12,
              color: teksKedua,
            ),
            prefixIcon: const Icon(
              Icons.search,
              color: teksUtama,
            ),
            suffixIcon: _pencarian.isNotEmpty
                ? IconButton(
              onPressed: () {
                _pencarianController.clear();
                setState(() => _pencarian = '');
              },
              icon: const Icon(Icons.close),
            )
                : null,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(
                color: Color(0xFFCCD9D0),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(
                color: Color(0xFFCCD9D0),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(
                color: hijauTua,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _chipFilter(
                'Semua Sekolah',
                aktif: _kecamatanDipilih == 'Semua' &&
                    _statusDipilih == 'Semua',
                onTap: () {
                  setState(() {
                    _kecamatanDipilih = 'Semua';
                    _statusDipilih = 'Semua';
                  });
                },
              ),
              const SizedBox(width: 8),
              _chipFilter(
                _kecamatanDipilih == 'Semua'
                    ? 'Kecamatan'
                    : _kecamatanDipilih,
                aktif: _kecamatanDipilih != 'Semua',
                onTap: _pilihKecamatan,
              ),
              const SizedBox(width: 8),
              _chipFilter(
                _statusDipilih == 'Semua'
                    ? 'Status Kuota'
                    : _statusDipilih,
                aktif: _statusDipilih != 'Semua',
                onTap: _pilihStatusKuota,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // KARTU SEKOLAH
  // ==========================================

  Widget _labelInfo(
      String tulisan, {
        Color warna = hijauMuda,
        Color warnaTeks = hijauTua,
      }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        tulisan,
        style: TextStyle(
          color: warnaTeks,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _kartuSekolah(DataSekolah sekolah) {
    final hampirPenuh = sekolah.status == 'Hampir Penuh';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(27),
        border: Border.all(
          color: const Color(0xFFE1E9E2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: const BoxDecoration(
                  color: hijauPucat,
                ),
                child: const Icon(
                  Icons.school_outlined,
                  color: hijauTua,
                  size: 24,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      sekolah.nama,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 15,
                          color: teksKedua,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            sekolah.alamat,
                            style: const TextStyle(
                              fontSize: 11,
                              color: teksKedua,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _labelInfo(
                'Akreditasi ${sekolah.akreditasi} '
                    '(Data Contoh)',
              ),
              _labelInfo(
                sekolah.status,
                warna: hampirPenuh
                    ? abuLembut
                    : const Color(0xFFCBEFDF),
                warnaTeks: hampirPenuh
                    ? teksKedua
                    : hijauTua,
              ),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(10),
            color: const Color(0xFFF1FAF5),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Daya Tampung: '
                            '${sekolah.dayaTampung}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: teksUtama,
                        ),
                      ),
                    ),
                    Text(
                      'Kuota Tersedia: '
                          '${sekolah.kuotaTersedia}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: teksUtama,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: sekolah.persentaseTerisi,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFDCE8DF),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      hampirPenuh ? teksKedua : hijauTua,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(sekolah.persentaseTerisi * 100).floor()}% terisi',
                    style: const TextStyle(
                      fontSize: 10,
                      color: teksKedua,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: () => _lihatDetail(sekolah),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauMuda,
                foregroundColor: hijauTua,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Lihat Detail',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DETAIL SEKOLAH (BOTTOM SHEET)
  // ==========================================

  void _lihatDetail(DataSekolah sekolah) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(25),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.school_outlined,
                    color: hijauTua,
                    size: 25,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      sekolah.nama,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                sekolah.alamat,
                style: const TextStyle(
                  color: teksKedua,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 18),
              _detailBaris(
                'Akreditasi (Contoh)',
                sekolah.akreditasi,
              ),
              _detailBaris(
                'Daya Tampung (Contoh)',
                '${sekolah.dayaTampung} murid',
              ),
              _detailBaris(
                'Kuota Tersedia (Contoh)',
                '${sekolah.kuotaTersedia} murid',
              ),
              _detailBaris(
                'Status Kuota',
                sekolah.status,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: hijauMuda,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Informasi kuota berdasarkan jalur '
                      'pendaftaran belum tersedia. Semua data '
                      'yang ditampilkan masih simulasi.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: hijauTua,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _detailBaris(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: teksKedua,
                fontSize: 12,
              ),
            ),
          ),
          Text(
            nilai,
            style: const TextStyle(
              color: teksUtama,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INFORMASI KUOTA
  // ==========================================

  Widget _informasiKuota() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EDE5),
        borderRadius: BorderRadius.circular(27),
        border: Border.all(
          color: const Color(0xFFD5E2D8),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: hijauTua,
            size: 22,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Informasi Kuota',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: teksUtama,
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  'Jumlah kuota yang ditampilkan dapat '
                      'berubah mengikuti proses penerimaan '
                      'murid baru. Informasi resmi akan '
                      'diperbarui oleh penyelenggara SPMB.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: teksKedua,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Catatan: Data sekolah dan kuota '
                      'pada tampilan ini masih berupa '
                      'simulasi (data contoh).',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.5,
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
          top: BorderSide(
            color: Color(0xFFDCE9E0),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _navItem(
              Icons.home_outlined,
              'Beranda',
              true,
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
    final hasil = _hasilFilter;

    return Scaffold(
      backgroundColor: hijauMuda,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  18, 10, 18, 28,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    _judulHalaman(),
                    const SizedBox(height: 25),
                    _ringkasanKuota(),
                    const SizedBox(height: 24),
                    _pencarianDanFilter(),
                    const SizedBox(height: 24),
                    if (hasil.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(24),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.search_off,
                              color: hijauTua,
                              size: 38,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Sekolah tidak ditemukan',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: teksUtama,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              'Coba ubah pencarian atau filter.',
                              style: TextStyle(
                                color: teksKedua,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ...hasil.map(_kartuSekolah),
                    const SizedBox(height: 8),
                    _informasiKuota(),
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
