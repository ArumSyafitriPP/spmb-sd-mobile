import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../pendaftaran/data_calon_murid_screen.dart';
import '../status/status_pendaftaran_screen.dart';
import '../profil/profil_screen.dart';
import '../informasi/informasi_pendaftaran_screen.dart';
import '../sekolah/daftar_sekolah_screen.dart';
import '../seleksi/hasil_seleksi_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color hijauTua = Color(0xFF3F6959);
  static const Color hijauMuda = Color(0xFFEAFBF2);
  static const Color hijauIcon = Color(0xFFD6F3E6);
  static const Color krem = Color(0xFFE8E5DF);
  static const Color teksUtama = Color(0xFF202B28);

  void _belumTersedia(String namaFitur) {
    Get.snackbar(
      namaFitur,
      'Halaman ini akan dibuat pada tahap berikutnya.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauMuda,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 18),

              _buildStatusCard(),
              const SizedBox(height: 26),

              const Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
              ),
              const SizedBox(height: 14),

              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.04,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _menuCard(
                    icon: Icons.note_add_outlined,
                    title: 'Mulai\nPendaftaran',
                    subtitle: 'Formulir baru',
                    iconColor: hijauIcon,
                    onTap: () {
                      Get.to(() => const DataCalonMuridScreen());
                    },
                  ),
                  _menuCard(
                    icon: Icons.menu_book_outlined,
                    title: 'Informasi\nPendaftaran',
                    subtitle: 'Syarat & jadwal',
                    iconColor: krem,
                    onTap: () {
                      Get.to(() => const InformasiPendaftaranScreen());
                    },
                  ),
                  _menuCard(
                    icon: Icons.apartment_outlined,
                    title: 'Daftar Sekolah &\nKuota',
                    subtitle: 'Daya tampung SD',
                    iconColor: hijauIcon,
                    onTap: () {
                      Get.to(() => const DaftarSekolahScreen());
                    },
                  ),
                  _menuCard(
                    icon: Icons.campaign_outlined,
                    title: 'Pengumuman\nHasil Seleksi',
                    subtitle: 'Hasil verifikasi',
                    iconColor: krem,
                    onTap: () {
                      Get.to(() => const HasilSeleksiScreen());
                    },
                  ),
                ],
              ),

              const SizedBox(height: 26),

              const Text(
                'Pendaftaran Saya',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
              ),

              const SizedBox(height: 12),

              _buildPendaftaranCard(),

              const SizedBox(height: 18),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 16,
                    color: hijauTua,
                  ),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Sistem Resmi SPMB Dinas Pendidikan',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF40564D),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: hijauMuda,
      surfaceTintColor: hijauMuda,
      elevation: 0,
      toolbarHeight: 70,
      titleSpacing: 24,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 21,
            backgroundColor: hijauTua,
            child: Icon(
              Icons.school_outlined,
              color: Colors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 9),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SPMB SD',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                  height: 1.1,
                ),
              ),
              Text(
                'Beranda',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF52665A),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Notifikasi',
          onPressed: () => _belumTersedia('Informasi Terbaru'),
          icon: const Icon(
            Icons.notifications_none_outlined,
            color: hijauTua,
          ),
        ),
        const SizedBox(width: 3),
        InkWell(
          onTap: () {
            Get.to(() => const ProfilScreen());
          },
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
        const SizedBox(width: 24),
      ],
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(27),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Halo, Orang Tua/Wali',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: teksUtama,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Pantau dan kelola pendaftaran murid baru '
                'jenjang Sekolah Dasar.',
            style: TextStyle(
              fontSize: 14,
              height: 1.55,
              color: Color(0xFF555F5A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EBE5),
        borderRadius: BorderRadius.circular(29),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Status Pendaftaran',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF59635D),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.more_horiz,
                      size: 17,
                      color: Colors.black54,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Belum Mendaftar',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF555F5A),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Anda belum memiliki data pendaftaran '
                'murid baru aktif untuk tahun ajaran ini.',
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF555F5A),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const LinearProgressIndicator(
                    value: 0,
                    minHeight: 6,
                    backgroundColor: Color(0xFFD6E8DC),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      hijauTua,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Tahap 0/4 Siap',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF59635D),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  icon,
                  color: hijauTua,
                  size: 25,
                ),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF66716B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPendaftaranCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Column(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: const BoxDecoration(
              color: hijauMuda,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.edit_document,
              color: teksUtama,
              size: 42,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Belum ada pendaftaran',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: teksUtama,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Klik tombol di bawah untuk membuat\n'
                'formulir pendaftaran baru.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF66716B),
            ),
          ),
          const SizedBox(height: 23),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => const DataCalonMuridScreen());
              },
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
                    'Mulai Pendaftaran',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward, size: 19),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 9, 8, 7),
        decoration: const BoxDecoration(
          color: Color(0xFFE6F7ED),
        ),
        child: Row(
          children: [
            _navItem(Icons.home_outlined, 'Beranda', true),
            _navItem(Icons.edit_document, 'Pendaftaran', false, onTap: () {
              Get.to(() => const DataCalonMuridScreen());
            },),
            _navItem(Icons.checklist, 'Status', false, onTap: () {
              Get.to(() => const StatusPendaftaranScreen());
            },),
            _navItem(Icons.person_outline, 'Profil', false, onTap: () {
              Get.to(() => const ProfilScreen());
            },),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool aktif, {VoidCallback? onTap,}) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (onTap != null) {
            onTap();
          } else if (!aktif) {
            _belumTersedia(label);
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color: aktif ? hijauTua : const Color(0xFF475B51),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: aktif ? hijauTua : const Color(0xFF475B51),
                  fontWeight:
                  aktif ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
