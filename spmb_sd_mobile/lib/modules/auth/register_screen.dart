import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _hpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _konfirmasiController = TextEditingController();

  bool _lihatPassword = false;
  bool _lihatKonfirmasi = false;

  static const hijauTua = Color(0xFF3F6959);
  static const hijauMuda = Color(0xFFE7F7EF);
  static const teksUtama = Color(0xFF202B28);

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _hpController.dispose();
    _passwordController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  void _daftar() {
    if (_formKey.currentState!.validate()) {
      Get.snackbar(
        'Formulir Valid',
        'Registrasi akan dihubungkan ke FastAPI.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: hijauMuda,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  void _daftarGoogle() {
    Get.snackbar(
      'Daftar dengan Google',
      'Integrasi Google akan diaktifkan melalui FastAPI.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: hijauMuda,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: teksUtama,
          ),
          onPressed: () => Get.back(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: hijauMuda,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.account_balance_outlined,
                color: hijauTua,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SPMB SD',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  'Daftar Akun',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
              ],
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
          SizedBox(width: 24),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Informasi tahun ajaran
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: hijauMuda,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      color: hijauTua,
                      size: 17,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Tahun Ajaran 2025/2026 • SPMB Terpadu',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF354E43),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Daftar Akun',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: teksUtama,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Buat akun untuk melanjutkan pendaftaran murid baru.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 26),

              // Form registrasi
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: hijauMuda,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _inputField(
                        label: 'Nama Lengkap',
                        info: 'Sesuai KTP',
                        hint: 'Nama lengkap orang tua / wali',
                        icon: Icons.person_outline,
                        controller: _namaController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama lengkap wajib diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      _inputField(
                        label: 'Email',
                        info: 'Aktif',
                        hint: 'nama@email.com',
                        icon: Icons.mail_outline,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email wajib diisi';
                          }

                          if (!GetUtils.isEmail(value.trim())) {
                            return 'Format email tidak valid';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      _inputField(
                        label: 'Nomor HP',
                        info: 'WhatsApp',
                        hint: '08xxxxxxxxxx',
                        icon: Icons.phone_android_outlined,
                        controller: _hpController,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          final hp = value?.trim() ?? '';

                          if (hp.isEmpty) {
                            return 'Nomor HP wajib diisi';
                          }

                          if (!RegExp(r'^08[0-9]{8,11}$').hasMatch(hp)) {
                            return 'Masukkan nomor HP yang valid';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      _inputField(
                        label: 'Password',
                        info: 'Min. 8 karakter',
                        hint: 'Minimal 8 karakter',
                        icon: Icons.lock_outline,
                        controller: _passwordController,
                        obscureText: !_lihatPassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _lihatPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              _lihatPassword = !_lihatPassword;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password wajib diisi';
                          }

                          if (value.length < 8) {
                            return 'Password minimal 8 karakter';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      _inputField(
                        label: 'Konfirmasi Password',
                        info: 'Harus sama',
                        hint: 'Ulangi password',
                        icon: Icons.history_outlined,
                        controller: _konfirmasiController,
                        obscureText: !_lihatKonfirmasi,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _lihatKonfirmasi
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              _lihatKonfirmasi = !_lihatKonfirmasi;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Konfirmasi password wajib diisi';
                          }

                          if (value != _passwordController.text) {
                            return 'Konfirmasi password tidak sama';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // Tombol Daftar biasa
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _daftar,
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
                                'Daftar',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward, size: 19),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Pemisah
                      const Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(0xFFB7C9BF),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            child: Text(
                              'atau',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Color(0xFFB7C9BF),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Tombol Daftar dengan Google
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton.icon(
                          onPressed: _daftarGoogle,
                          icon: const Icon(
                            Icons.account_circle_outlined,
                            size: 22,
                          ),
                          label: const Text(
                            'Daftar dengan Google',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: hijauTua,
                            backgroundColor: Colors.white,
                            side: const BorderSide(
                              color: Color(0xFFB7C9BF),
                            ),
                            shape: const StadiumBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 27),

              // Menu menuju Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Sudah punya akun?',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.off(() => const LoginScreen());
                    },
                    child: const Text(
                      'Masuk',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: hijauTua,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required String label,
    required String info,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
              ),
            ),
            Text(
              info,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF40564D),
              ),
            ),
          ],
        ),

        const SizedBox(height: 7),

        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          obscureText: obscureText,
          textInputAction: TextInputAction.next,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFFAAAAAA),
              fontSize: 13,
            ),
            prefixIcon: Icon(
              icon,
              size: 21,
              color: Colors.black54,
            ),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 17,
              horizontal: 12,
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                color: hijauTua,
                width: 1.5,
              ),
            ),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.redAccent),
            ),
          ),
        ),
      ],
    );
  }
}
