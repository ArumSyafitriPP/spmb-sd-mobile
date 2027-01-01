import 'package:get/get.dart';
import '../services/auth_service.dart';

class ProfilController extends GetxController {
  final AuthService _authService = AuthService();

  // Data pengguna dari FastAPI.
  String nama = '';
  String email = '';
  String nomorHp = '';

  bool loginDenganGoogle = false;
  bool sedangMemuat = false;
  String pesanError = '';

  @override
  void onInit() {
    super.onInit();
    ambilProfil();
  }

  // Mengambil profil akun yang sedang login.
  Future<void> ambilProfil() async {
    sedangMemuat = true;
    pesanError = '';

    nama = '';
    email = '';
    nomorHp = '';

    update();

    try {
      final data = await _authService.getProfile();

      nama = data['nama_lengkap'] as String;
      email = data['email'] as String;

      // Nomor HP belum tersedia pada backend.
      nomorHp = '';
    } catch (e) {
      pesanError = e.toString().replaceFirst('Exception: ', '');

      Get.snackbar(
        'Gagal Memuat Profil',
        pesanError,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      sedangMemuat = false;
      update();
    }
  }

  // Mengambil inisial untuk avatar profil.
  String get inisial {
    final kata = nama.trim().split(RegExp(r'\s+'));

    if (kata.isEmpty || kata.first.isEmpty) {
      return 'PW';
    }

    if (kata.length == 1) {
      return kata.first.substring(0, 1).toUpperCase();
    }

    return (kata.first.substring(0, 1) +
        kata.last.substring(0, 1))
        .toUpperCase();
  }

  // Menyimpan perubahan profil sementara.
  // Belum terhubung dengan database.
  void ubahProfil({
    required String namaBaru,
    required String nomorHpBaru,
  }) {
    nama = namaBaru.trim();
    nomorHp = nomorHpBaru.trim();

    update();
  }

  @override
  void onClose() {
    _authService.dispose();
    super.onClose();
  }
}