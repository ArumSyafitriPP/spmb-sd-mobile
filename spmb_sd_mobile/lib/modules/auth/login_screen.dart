import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import '../../app/services/auth_service.dart';
import '../dashboard/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _akunController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _lihatPassword = false;
  bool _sedangLogin = false;

  static const hijauTua = Color(0xFF3F6959);
  static const hijauMuda = Color(0xFFE7F7EF);
  static const teksUtama = Color(0xFF202B28);

  @override
  void dispose() {
    _akunController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Validasi login biasa
  
Future<void> _masuk() async {
  if (_sedangLogin || !_formKey.currentState!.validate()) {
    return;
  }
  setState(() {
    _sedangLogin = true;
  });

  final authService = AuthService();

  try {
    await authService.login(
      email: _akunController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    Get.snackbar(
      'Login Berhasil',
      'Selamat datang di SPMB SD Mobile!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: hijauMuda,
      margin: const EdgeInsets.all(16),
    );
    // Navigasi penghubung ke dashboard
    Get.offAll(() => const DashboardScreen());

    // setelah memeriksa routes yang sudah tersedia.
  } catch (e) {
    if (!mounted) return;

    Get.snackbar(
      'Login Gagal',
      e.toString().replaceFirst('Exception: ', ''),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  } finally {
    authService.dispose();

    if (mounted) {
      setState(() {
        _sedangLogin = false;
      });
    }
  }
}


  // Google Sign-In sementara
  void _masukGoogle() {
    Get.snackbar(
      'Google Sign-In',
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

      // Header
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
                    height: 1.1,
                  ),
                ),
                Text(
                  'Masuk',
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

      // Isi halaman
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 30),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // Ikon topi wisuda
              Container(
                width: 66,
                height: 66,
                decoration: const BoxDecoration(
                  color: hijauMuda,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.school,
                  color: hijauTua,
                  size: 32,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Masuk',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: teksUtama,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Silakan masuk menggunakan akun yang\n'
                    'sudah terdaftar.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 32),

              // Form Login
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: hijauMuda,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Email atau Nomor HP
                      const Text(
                        'Email atau Nomor HP',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: teksUtama,
                        ),
                      ),

                      const SizedBox(height: 7),

                      TextFormField(
                        controller: _akunController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          hint: 'contoh: orangtua@email.com atau 08...',
                          icon: Icons.person_outline,
                        ),
                        validator: (value) {
                          final akun = value?.trim() ?? '';

                          if (akun.isEmpty) {
                            return 'Email atau nomor HP wajib diisi';
                          }

                          if (!GetUtils.isEmail(akun)) {
                            return 'Masukkan alamat email yang valid';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 25),

                      // Password
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: teksUtama,
                        ),
                      ),

                      const SizedBox(height: 7),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_lihatPassword,
                        decoration: _inputDecoration(
                          hint: 'Masukkan password Anda',
                          icon: Icons.lock_outline,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _lihatPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Colors.black54,
                            ),
                            onPressed: () {
                              setState(() {
                                _lihatPassword = !_lihatPassword;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password wajib diisi';
                          }
                          return null;
                        },
                      ),

                      // Lupa Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Get.to(() => const ForgotPasswordScreen());
                          },
                          child: const Text(
                            'Lupa Password?',
                            style: TextStyle(
                              color: hijauTua,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tombol Masuk
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _sedangLogin ? null : _masuk,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: hijauTua,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: const StadiumBorder(),
                          ),
                          child: _sedangLogin
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Masuk',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    SizedBox(width: 10),
                                    Icon(Icons.arrow_forward, size: 20),
                                  ],
                                ),
                        ),
                      ),



                      // Pemisah
                      const SizedBox(height: 20),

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
                                color: Colors.black54,
                                fontSize: 13,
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

                      // Tombol Masuk dengan Google
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton.icon(
                          onPressed: _masukGoogle,
                          icon: const Icon(
                            Icons.account_circle_outlined,
                            size: 22,
                          ),
                          label: const Text(
                            'Masuk dengan Google',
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

              const SizedBox(height: 32),

              // Menu Daftar Akun
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Belum punya akun?',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(() => const RegisterScreen());
                    },
                    child: const Text(
                      'Daftar Akun',
                      style: TextStyle(
                        fontSize: 14,
                        color: hijauTua,
                        fontWeight: FontWeight.w600,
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

  // Desain input form
  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintMaxLines: 1,
      hintStyle: const TextStyle(
        fontSize: 13,
        color: Color(0xFF999999),
      ),
      prefixIcon: Icon(
        icon,
        color: Colors.black54,
        size: 21,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: hijauTua,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.redAccent,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 1.5,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 17,
      ),
    );
  }
}
