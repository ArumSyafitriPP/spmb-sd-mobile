import 'package:get/get.dart';

class ProfilController extends GetxController {
  // Data contoh selama backend belum terhubung.
  String nama = 'Siti Rahmawati';
  String email = 'siti.rahmawati@email.com';
  String nomorHp = '081234567890';

  // Nantinya diisi berdasarkan metode login dari FastAPI.
  bool loginDenganGoogle = false;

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
  void ubahProfil({
    required String namaBaru,
    required String nomorHpBaru,
  }) {
    nama = namaBaru.trim();
    nomorHp = nomorHpBaru.trim();

    update();
  }
}
