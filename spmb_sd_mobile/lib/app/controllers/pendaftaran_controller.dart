import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

class PendaftaranController extends GetxController {
  // ==========================================
  // BIODATA CALON MURID
  // ==========================================

  final Map<String, dynamic> biodata = {};
  bool get memilikiDraft => biodata.isNotEmpty;
  bool sudahMengirimPendaftaran = false;

  void simpanBiodata(Map<String, dynamic> data) {
    biodata
      ..clear()
      ..addAll(data);

    update();
  }

  // ==========================================
  // DOKUMEN PENDAFTARAN
  // ==========================================

  final Map<String, PlatformFile> dokumen = {};

  void simpanDokumen(String jenis, PlatformFile file) {
    dokumen[jenis] = file;
    update();
  }

  void hapusDokumen(String jenis) {
    dokumen.remove(jenis);
    update();
  }

  // ==========================================
  // PILIH JALUR PENDAFTARAN
  // ==========================================

  String jalurDipilih = 'Domisili';

  void pilihJalur(String jalur) {
    jalurDipilih = jalur;
    update();
  }

  // ==========================================
  // PILIH SEKOLAH TUJUAN
  // ==========================================

  String sekolahDipilih = 'SD Negeri 1 Bojong';

  void pilihSekolah(String sekolah) {
    sekolahDipilih = sekolah;
    update();
  }

  // ==========================================
  // RESET DATA PENDAFTARAN
  // ==========================================

  void resetPendaftaran() {
    biodata.clear();
    dokumen.clear();
    sudahMengirimPendaftaran = false;
    jalurDipilih = 'Domisili';
    sekolahDipilih = 'SD Negeri 1 Bojong';
    update();
  }
}
