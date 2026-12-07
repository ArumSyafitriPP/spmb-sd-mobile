import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/register_screen.dart';
import '../auth/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFE7F7EF);
  static const Color krem = Color(0xFFE8E5DF);
  static const Color teksUtama = Color(0xFF202B28);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _header(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _portal(),
                    const SizedBox(height: 30),
                    _welcomeCard(),
                    const SizedBox(height: 22),

                    const Text(
                      'Menu Informasi & Verifikasi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: teksUtama,
                      ),
                    ),

                    const SizedBox(height: 14),

                    _menuItem(
                      icon: Icons.assignment_outlined,
                      title: 'Informasi Pendaftaran',
                      description:
                      'Alur seleksi, jadwal penting, jalur zonasi & afirmasi, serta syarat berkas.',
                      onTap: () {
                        Get.snackbar(
                          'Informasi Pendaftaran',
                          'Halaman informasi akan dibuat.',
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    _menuItem(
                      icon: Icons.apartment,
                      title: 'Daftar Sekolah & Kuota',
                      description:
                      'Cek daya tampung, zonasi, dan profil SD',
                      onTap: () {
                        Get.snackbar(
                          'Daftar Sekolah',
                          'Halaman sekolah akan dibuat.',
                        );
                      },
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            _bottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFF0F0EE)),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.arrow_back, size: 23),
          const SizedBox(width: 16),

          _circleIcon(Icons.account_balance_outlined, 38),

          const SizedBox(width: 10),

          const Expanded(
            child: Column(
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
                  'Beranda\nPendaftaran',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            onTap: () {
              Get.snackbar(
                'Profil',
                'Silakan masuk ke akun terlebih dahulu.',
              );
            },
            child: const CircleAvatar(
              radius: 17,
              backgroundColor: hijauTua,
              child: Icon(
                Icons.person_outline,
                color: Colors.white,
                size: 19,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _portal() {
    return Center(
      child: Column(
        children: [
          _circleIcon(Icons.account_balance_outlined, 56),
          const SizedBox(height: 14),
          const Text(
            'PORTAL RESMI PEMERINTAH',
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 0.3,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Sistem Penerimaan Murid Baru SD',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: teksUtama,
            ),
          ),
        ],
      ),
    );
  }

  Widget _welcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: hijauMuda,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _circleIcon(Icons.waving_hand_outlined, 38),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat Datang di Portal SPMB SD',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: teksUtama,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Layanan resmi pendaftaran murid baru '
                      'jenjang Sekolah Dasar tahun ajaran '
                      '2025/2026. Mudah, transparan, dan '
                      'dapat diakses langsung dari ponsel Anda.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 12,
        ),
        child: Row(
          children: [
            _circleIcon(icon, 48),
            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: teksUtama,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            CircleAvatar(
              radius: 18,
              backgroundColor: krem,
              child: const Icon(
                Icons.chevron_right,
                color: hijauTua,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFE2F3EB),
        borderRadius: BorderRadius.circular(size * 0.35),
      ),
      child: Icon(
        icon,
        color: hijauTua,
        size: size * 0.5,
      ),
    );
  }

  Widget _bottomButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                Get.to(() => const LoginScreen());
              },
              icon: const Icon(Icons.login, size: 20),
              label: const Text('Masuk ke Akun'),
              style: ElevatedButton.styleFrom(
                backgroundColor: hijauTua,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                Get.to(() => const RegisterScreen());
              },
              icon: const Icon(
                Icons.person_add_alt_outlined,
                size: 20,
              ),
              label: const Text('Buat Akun Baru'),
              style: ElevatedButton.styleFrom(
                backgroundColor: krem,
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
