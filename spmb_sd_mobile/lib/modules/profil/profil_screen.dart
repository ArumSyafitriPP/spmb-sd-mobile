import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dashboard/dashboard_screen.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../status/status_pendaftaran_screen.dart';
import 'ubah_password_screen.dart';
import '../../app/controllers/profil_controller.dart';
import 'ubah_profil_screen.dart';
import '../../app/services/auth_service.dart';
import '../home/home_screen.dart';
import '../../app/controllers/pendaftaran_controller.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  // =========================================
  // KONFIGURASI WARNA
  // =========================================

  static const Color hijauMuda = Color(0xFFEAFBF3);
  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauPucat = Color(0xFFDFF2E9);
  static const Color teksUtama = Color(0xFF25352F);
  static const Color teksKedua = Color(0xFF6D7972);

  // Data sementara (belum terhubung FastAPI)
  String get nama =>
      Get
          .find<ProfilController>()
          .nama;

  String get email =>
      Get
          .find<ProfilController>()
          .email;

  String get nomorHp =>
      Get
          .find<ProfilController>()
          .nomorHp;

  String get inisial =>
      Get
          .find<ProfilController>()
          .inisial;

  // =========================================
  // PESAN SEMENTARA
  // =========================================

  void _fiturBelumTersedia(String fitur) {
    Get.snackbar(
      'Dalam Pengembangan',
      'Halaman $fitur akan dibuat pada tahap berikutnya.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  void _pesanProfilAktif() {
    Get.snackbar(
      'Profil Orang Tua/Wali',
      'Anda sedang berada di halaman Profil.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  void _konfirmasiKeluar() {
    bool sedangKeluar = false;

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Keluar Akun'),
            content: Text(
              sedangKeluar
                  ? 'Sedang mengakhiri sesi login...'
                  : 'Apakah Anda yakin ingin keluar dari akun?',
            ),
            actions: [
              TextButton(
                onPressed: sedangKeluar
                    ? null
                    : () => Get.back(),
                child: const Text('Batal'),
              ),
              TextButton(
                onPressed: sedangKeluar
                    ? null
                    : () async {
                  setDialogState(() {
                    sedangKeluar = true;
                  });

                  final authService = AuthService();

                  try {
                    await authService.logout();
                    // Bersihkan data sementara pendaftaran.
                    if (Get.isRegistered<PendaftaranController>()) {
                      Get.find<PendaftaranController>().resetPendaftaran();
                    }
                    // Hapus controller profil pengguna sebelumnya.
                    if (Get.isRegistered<ProfilController>()) {
                      await Get.delete<ProfilController>(force: true);
                    }
                    Get.offAll(() => const HomeScreen());

                    Get.snackbar(
                      'Logout Berhasil',
                      'Anda telah keluar dari akun.',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.white,
                    );
                  } catch (e) {
                    if (context.mounted) {
                      setDialogState(() {
                        sedangKeluar = false;
                      });
                    }

                    Get.snackbar(
                      'Logout Gagal',
                      e.toString().replaceFirst(
                        'Exception: ',
                        '',
                      ),
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.white,
                    );
                  } finally {
                    authService.dispose();
                  }
                },
                child: Text(
                  sedangKeluar ? 'Memproses...' : 'Keluar',
                  style: const TextStyle(
                    color: Color(0xFFB52A30),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      barrierDismissible: false,
    );
  }

  // =========================================
  // AVATAR PROFIL
  // =========================================

  Widget _avatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 62,
          height: 62,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: hijauPucat,
            shape: BoxShape.circle,
          ),
          child: Text(
            inisial,
            style: TextStyle(
              color: hijauTua,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Positioned(
          right: -2,
          bottom: 0,
          child: Container(
            width: 21,
            height: 21,
            decoration: BoxDecoration(
              color: hijauTua,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 12,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================
  // HEADER
  // =========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 12, 28, 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: hijauTua,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              color: Colors.white,
              size: 21,
            ),
          ),

          const SizedBox(width: 11),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SPMB SD',
                  style: TextStyle(
                    color: teksUtama,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Profil',
                  style: TextStyle(
                    color: teksKedua,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              _fiturBelumTersedia('Notifikasi');
            },
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: teksUtama,
            ),
          ),

          const SizedBox(width: 4),

          // Ikon profil di pojok kanan atas
          InkWell(
            onTap: _pesanProfilAktif,
            borderRadius: BorderRadius.circular(30),
            child: const CircleAvatar(
              backgroundColor: hijauTua,
              radius: 19,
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

  // =========================================
  // KARTU PROFIL
  // =========================================

  Widget _kartuProfil() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          _avatar(),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: teksUtama,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: teksKedua,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              Get.to(() => const UbahProfilScreen());
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 9,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFECECE8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.edit_outlined,
                    size: 14,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Ubah',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // INFORMASI AKUN
  // =========================================

  Widget _informasiAkun(IconData icon,
      String label,
      String value, {
        bool last = false,
      }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          child: Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: const BoxDecoration(
                  color: Color(0xFFECECE8),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: teksKedua,
                  size: 21,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: teksKedua,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      value,
                      style: const TextStyle(
                        color: teksUtama,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (!last)
          const Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: Color(0xFFE6EAE6),
          ),
      ],
    );
  }

  Widget _kartuInformasiAkun() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          _informasiAkun(
            Icons.badge_outlined,
            'Nama Lengkap',
            nama,
          ),
          _informasiAkun(
            Icons.mail_outline,
            'Email',
            email,
          ),
          _informasiAkun(
            Icons.phone_outlined,
            'Nomor HP / WhatsApp',
            nomorHp,
            last: true,
          ),
        ],
      ),
    );
  }

  // =========================================
  // PENGATURAN AKUN
  // =========================================

  Widget _menuPengaturan(IconData icon,
      String judul,
      VoidCallback onTap, {
        bool last = false,
      }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: const BoxDecoration(
                    color: hijauPucat,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: hijauTua,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Text(
                    judul,
                    style: const TextStyle(
                      color: teksUtama,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const Icon(
                  Icons.chevron_right,
                  color: teksUtama,
                  size: 21,
                ),
              ],
            ),
          ),
        ),

        if (!last)
          const Divider(
            height: 1,
            color: Color(0xFFE6EAE6),
          ),
      ],
    );
  }

  Widget _kartuPengaturan() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          _menuPengaturan(
            Icons.lock_outline,
            'Ubah Password',
                () {
              Get.to(() => const UbahPasswordScreen());
            },
          ),

          _menuPengaturan(
            Icons.manage_accounts_outlined,
            'Ubah Profil',
                () {
              Get.to(() => const UbahProfilScreen());
            },
            last: true,
          ),
        ],
      ),
    );
  }

  // =========================================
  // TOMBOL KELUAR AKUN
  // =========================================

  Widget _tombolKeluar() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: _konfirmasiKeluar,
        icon: const Icon(
          Icons.logout,
          size: 20,
        ),
        label: const Text(
          'Keluar Akun',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF9E8E5),
          foregroundColor: const Color(0xFFB52A30),
          elevation: 0,
          shape: const StadiumBorder(),
        ),
      ),
    );
  }

  // =========================================
  // BOTTOM NAVIGATION
  // =========================================

  Widget _navItem(IconData icon,
      String label,
      bool aktif,
      VoidCallback onTap,) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 23,
                color: aktif ? hijauTua : teksKedua,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: aktif
                      ? FontWeight.bold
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
              false,
                  () {
                Get.offAll(
                      () => const DashboardScreen(),
                );
              },
            ),

            _navItem(
              Icons.edit_document,
              'Pendaftaran',
              false,
                  () {
                Get.to(
                      () => const DataCalonMuridScreen(),
                );
              },
            ),

            _navItem(
              Icons.fact_check_outlined,
              'Status',
              false,
                  () {
                Get.to(
                      () => const StatusPendaftaranScreen(),
                );
              },
            ),

            _navItem(
              Icons.account_circle_outlined,
              'Profil',
              true,
              _pesanProfilAktif,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // TAMPILAN UTAMA
  // =========================================

  @override
  Widget build(BuildContext context) {
    // Gunakan controller yang sama pada seluruh halaman profil.
    if (!Get.isRegistered<ProfilController>()) {
      Get.put(
        ProfilController(),
        permanent: true,
      );
    }

    return GetBuilder<ProfilController>(
      builder: (profil) {
        return Scaffold(
          backgroundColor: hijauMuda,
          body: SafeArea(
            child: Column(
              children: [
                _header(),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      30,
                      12,
                      30,
                      30,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Profil Orang Tua/Wali',
                          style: TextStyle(
                            color: teksUtama,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 25),

                        _kartuProfil(),

                        const SizedBox(height: 28),

                        const Text(
                          'Informasi Akun',
                          style: TextStyle(
                            color: teksUtama,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        _kartuInformasiAkun(),

                        const SizedBox(height: 28),

                        const Text(
                          'Pengaturan Akun',
                          style: TextStyle(
                            color: teksUtama,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        _kartuPengaturan(),

                        const SizedBox(height: 28),

                        _tombolKeluar(),
                      ],
                    ),
                  ),
                ),

                _bottomNavigation(),
              ],
            ),
          ),
        );
      },
    );
  }
}