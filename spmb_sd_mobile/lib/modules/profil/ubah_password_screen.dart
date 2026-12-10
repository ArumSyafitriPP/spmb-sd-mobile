
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../status/status_pendaftaran_screen.dart';
import 'profil_screen.dart';

class UbahPasswordScreen extends StatefulWidget {
  const UbahPasswordScreen({super.key});

  @override
  State<UbahPasswordScreen> createState() => _UbahPasswordScreenState();
}

class _UbahPasswordScreenState extends State<UbahPasswordScreen> {
  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);
  static const Color abuLembut = Color(0xFFE6E3DC);

  final _formKey = GlobalKey<FormState>();

  final _passwordSaatIniController = TextEditingController();
  final _passwordBaruController = TextEditingController();
  final _konfirmasiPasswordController = TextEditingController();

  bool _lihatPasswordSaatIni = false;
  bool _lihatPasswordBaru = false;
  bool _lihatKonfirmasiPassword = false;

  @override
  void dispose() {
    _passwordSaatIniController.dispose();
    _passwordBaruController.dispose();
    _konfirmasiPasswordController.dispose();
    super.dispose();
  }

  // ==========================================
  // VALIDASI PASSWORD
  // ==========================================

  String? _validasiPasswordSaatIni(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password saat ini wajib diisi.';
    }
    return null;
  }

  String? _validasiPasswordBaru(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password baru wajib diisi.';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter.';
    }

    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password harus mengandung huruf dan angka.';
    }

    if (value == _passwordSaatIniController.text) {
      return 'Password baru harus berbeda dari password lama.';
    }

    return null;
  }

  String? _validasiKonfirmasi(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password wajib diisi.';
    }

    if (value != _passwordBaruController.text) {
      return 'Konfirmasi password tidak sama.';
    }

    return null;
  }

  void _simpanPassword() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Simulasi frontend.
    // Password TIDAK disimpan dan TIDAK dikirim ke server.
    Get.dialog(
      AlertDialog(
        title: const Row(
          children: [
            Icon(
              Icons.info_outline,
              color: hijauTua,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Mode Simulasi',
                style: TextStyle(fontSize: 19),
              ),
            ),
          ],
        ),
        content: const Text(
          'Semua kolom password sudah memenuhi validasi '
              'frontend.\n\n'
              'Password akun belum diubah karena aplikasi '
              'belum terhubung dengan FastAPI.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Mengerti',
              style: TextStyle(color: hijauTua),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // HEADER
  // ==========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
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
                    color: teksUtama,
                    fontWeight: FontWeight.w600,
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
            onTap: () => Get.off(() => const ProfilScreen()),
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
  // KOLOM PASSWORD
  // ==========================================

  Widget _kolomPassword({
    required String judul,
    required String petunjuk,
    required TextEditingController controller,
    required bool terlihat,
    required VoidCallback onToggle,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: teksUtama,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: !terlihat,
          validator: validator,
          enableSuggestions: false,
          autocorrect: false,
          decoration: InputDecoration(
            hintText: petunjuk,
            hintStyle: const TextStyle(
              fontSize: 13,
              color: teksKedua,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
            suffixIcon: IconButton(
              onPressed: onToggle,
              icon: Icon(
                terlihat
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: teksKedua,
                size: 21,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFF1F2EF),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: hijauTua,
                width: 1.5,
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
                width: 1.5,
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
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kolomPassword(
              judul: 'Password Saat Ini',
              petunjuk: 'Masukkan password saat ini',
              controller: _passwordSaatIniController,
              terlihat: _lihatPasswordSaatIni,
              onToggle: () {
                setState(() {
                  _lihatPasswordSaatIni = !_lihatPasswordSaatIni;
                });
              },
              validator: _validasiPasswordSaatIni,
            ),
            const SizedBox(height: 24),
            _kolomPassword(
              judul: 'Password Baru',
              petunjuk: 'Masukkan password baru (min. 8 karakter)',
              controller: _passwordBaruController,
              terlihat: _lihatPasswordBaru,
              onToggle: () {
                setState(() {
                  _lihatPasswordBaru = !_lihatPasswordBaru;
                });
              },
              validator: _validasiPasswordBaru,
            ),
            const SizedBox(height: 24),
            _kolomPassword(
              judul: 'Konfirmasi Password Baru',
              petunjuk: 'Ulangi password baru',
              controller: _konfirmasiPasswordController,
              terlihat: _lihatKonfirmasiPassword,
              onToggle: () {
                setState(() {
                  _lihatKonfirmasiPassword =
                  !_lihatKonfirmasiPassword;
                });
              },
              validator: _validasiKonfirmasi,
            ),
            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: abuLembut,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: teksKedua,
                    size: 20,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Password baru harus memiliki minimal 8 '
                          'karakter yang terdiri dari kombinasi '
                          'huruf dan angka.',
                      style: TextStyle(
                        fontSize: 12,
                        color: teksKedua,
                        height: 1.5,
                      ),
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
  // TOMBOL
  // ==========================================

  Widget _tombolAksi() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 53,
          child: ElevatedButton(
            onPressed: _simpanPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: hijauTua,
              foregroundColor: Colors.white,
              shape: const StadiumBorder(),
              elevation: 0,
            ),
            child: const Text(
              'Simpan Password Baru',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 53,
          child: ElevatedButton(
            onPressed: () => Get.back(),
            style: ElevatedButton.styleFrom(
              backgroundColor: abuLembut,
              foregroundColor: teksUtama,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: const Text(
              'Kembali ke Profil',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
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
                size: 23,
                color: hijauTua,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: teksKedua,
                  fontSize: 10,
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
          top: BorderSide(color: Color(0xFFDDECE4)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _navItem(
              Icons.home_outlined,
              'Beranda',
                  () => Get.offAll(() => const DashboardScreen()),
            ),
            _navItem(
              Icons.edit_document,
              'Pendaftaran',
                  () => Get.to(() => const DataCalonMuridScreen()),
            ),
            _navItem(
              Icons.fact_check_outlined,
              'Status',
                  () => Get.to(() => const StatusPendaftaranScreen()),
            ),
            _navItem(
              Icons.person_outline,
              'Profil',
                  () => Get.off(() => const ProfilScreen()),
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
                  30, 18, 30, 30,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ubah Password',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Perbarui password akun Anda.',
                      style: TextStyle(
                        color: teksKedua,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 27),
                    _kartuFormulir(),
                    const SizedBox(height: 30),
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
