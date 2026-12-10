import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/controllers/profil_controller.dart';
import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../status/status_pendaftaran_screen.dart';
import 'profil_screen.dart';

class UbahProfilScreen extends StatefulWidget {
  const UbahProfilScreen({super.key});

  @override
  State<UbahProfilScreen> createState() => _UbahProfilScreenState();
}

class _UbahProfilScreenState extends State<UbahProfilScreen> {
  // ==========================================
  // KONFIGURASI WARNA
  // ==========================================

  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);
  static const Color abuLembut = Color(0xFFECECE8);

  // ==========================================
  // CONTROLLER
  // ==========================================

  final _formKey = GlobalKey<FormState>();

  late final ProfilController _profil;
  late final TextEditingController _namaController;
  late final TextEditingController _emailController;
  late final TextEditingController _nomorHpController;

  @override
  void initState() {
    super.initState();

    _profil = Get.isRegistered<ProfilController>()
        ? Get.find<ProfilController>()
        : Get.put(
      ProfilController(),
      permanent: true,
    );

    _namaController = TextEditingController(
      text: _profil.nama,
    );

    _emailController = TextEditingController(
      text: _profil.email,
    );

    _nomorHpController = TextEditingController(
      text: _profil.nomorHp,
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _nomorHpController.dispose();
    super.dispose();
  }

  // ==========================================
  // VALIDASI FORMULIR
  // ==========================================

  String? _validasiNama(String? value) {
    final nama = value?.trim() ?? '';

    if (nama.isEmpty) {
      return 'Nama lengkap wajib diisi.';
    }

    if (nama.length < 3) {
      return 'Nama lengkap minimal 3 karakter.';
    }

    return null;
  }

  String? _validasiNomorHp(String? value) {
    final nomor = value?.trim() ?? '';

    if (nomor.isEmpty) {
      return 'Nomor HP wajib diisi.';
    }

    if (!RegExp(r'^08[0-9]{8,11}$').hasMatch(nomor)) {
      return 'Gunakan nomor HP Indonesia yang valid (10–13 digit).';
    }

    return null;
  }

  // ==========================================
  // SIMPAN PERUBAHAN
  // ==========================================

  void _simpanPerubahan() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    _profil.ubahProfil(
      namaBaru: _namaController.text,
      nomorHpBaru: _nomorHpController.text,
    );

    Get.snackbar(
      'Profil Diperbarui',
      'Perubahan profil berhasil disimpan sementara.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: hijauTua,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );

    Get.back();
  }

  // ==========================================
  // HEADER
  // ==========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        22,
        12,
        24,
        12,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back,
              color: teksUtama,
            ),
          ),

          const SizedBox(width: 5),

          Container(
            padding: const EdgeInsets.all(9),
            decoration: const BoxDecoration(
              color: hijauTua,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              color: Colors.white,
              size: 20,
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
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
                Text(
                  'Penerimaan Siswa',
                  style: TextStyle(
                    fontSize: 11,
                    color: teksKedua,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            onTap: () {
              Get.off(() => const ProfilScreen());
            },
            borderRadius: BorderRadius.circular(25),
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
  // INPUT FORMULIR
  // ==========================================

  Widget _inputProfil({
    required String judul,
    required String keterangan,
    required IconData ikon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                judul,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
              ),
            ),

            Flexible(
              child: Text(
                keterangan,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontSize: 11,
                  color: teksKedua,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          validator: validator,
          readOnly: readOnly,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          style: const TextStyle(
            fontSize: 14,
            color: teksUtama,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(
              ikon,
              size: 21,
              color: teksKedua,
            ),
            filled: true,
            fillColor: readOnly
                ? const Color(0xFFF7F8F6)
                : Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: hijauTua,
                width: 1.4,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.redAccent,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.redAccent,
                width: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // KARTU FORMULIR
  // ==========================================

  Widget _kartuFormulir() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _inputProfil(
              judul: 'Nama Lengkap',
              keterangan: 'Sesuai KTP/KK',
              ikon: Icons.person,
              controller: _namaController,
              validator: _validasiNama,
              inputFormatters: [
                LengthLimitingTextInputFormatter(100),
              ],
            ),

            const SizedBox(height: 22),

            _inputProfil(
              judul: 'Email',
              keterangan: 'Untuk verifikasi akun',
              ikon: Icons.mail,
              controller: _emailController,
              readOnly: true,
              validator: (_) => null,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 22),

            _inputProfil(
              judul: 'Nomor HP',
              keterangan: 'Tersambung WhatsApp',
              ikon: Icons.phone,
              controller: _nomorHpController,
              validator: _validasiNomorHp,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(13),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: abuLembut,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: teksUtama,
                    size: 21,
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Perhatian',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: teksUtama,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Pastikan nomor HP/WhatsApp aktif '
                              'untuk menerima notifikasi dan '
                              'informasi penting seleksi SPMB SD.',
                          style: TextStyle(
                            fontSize: 12,
                            color: teksKedua,
                            height: 1.5,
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
    );
  }

  // ==========================================
  // TOMBOL AKSI
  // ==========================================

  Widget _tombolAksi() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 53,
          child: ElevatedButton.icon(
            onPressed: _simpanPerubahan,
            icon: const Icon(
              Icons.check_circle_outline,
              size: 20,
            ),
            label: const Text(
              'Simpan Perubahan',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: hijauTua,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          height: 53,
          child: ElevatedButton.icon(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back,
              size: 20,
            ),
            label: const Text(
              'Kembali ke Profil',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: abuLembut,
              foregroundColor: teksUtama,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // BOTTOM NAVIGATION
  // ==========================================

  Widget _navItem(
      IconData icon,
      String label,
      VoidCallback onTap,
      ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: hijauTua,
                size: 23,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: teksKedua,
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
            color: Color(0xFFDDECE4),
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
                  () {
                Get.offAll(
                      () => const DashboardScreen(),
                );
              },
            ),

            _navItem(
              Icons.edit_document,
              'Pendaftaran',
                  () {
                Get.to(
                      () => const DataCalonMuridScreen(),
                );
              },
            ),

            _navItem(
              Icons.fact_check_outlined,
              'Status',
                  () {
                Get.to(
                      () => const StatusPendaftaranScreen(),
                );
              },
            ),

            _navItem(
              Icons.person_outline,
              'Profil',
                  () {
                Get.off(
                      () => const ProfilScreen(),
                );
              },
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
                  28,
                  12,
                  28,
                  30,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.manage_accounts_outlined,
                          color: hijauTua,
                          size: 19,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'AKUN WALI MURID',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: hijauTua,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      'Ubah Profil',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Perbarui informasi akun Anda.',
                      style: TextStyle(
                        fontSize: 14,
                        color: teksKedua,
                      ),
                    ),

                    const SizedBox(height: 27),

                    _kartuFormulir(),

                    const SizedBox(height: 28),

                    _tombolAksi(),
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
