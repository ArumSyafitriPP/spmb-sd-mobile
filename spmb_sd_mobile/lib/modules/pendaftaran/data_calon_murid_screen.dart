import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../dokumen/upload_dokumen_screen.dart';
import '../../app/controllers/pendaftaran_controller.dart';

class DataCalonMuridScreen extends StatefulWidget {
  const DataCalonMuridScreen({super.key});

  @override
  State<DataCalonMuridScreen> createState() =>
      _DataCalonMuridScreenState();
}

class _DataCalonMuridScreenState extends State<DataCalonMuridScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nikController = TextEditingController();
  final _nisnController = TextEditingController();
  final _namaController = TextEditingController();
  final _tempatLahirController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _alamatController = TextEditingController();

  DateTime? _tanggalLahir;
  String? _jenisKelamin;

  @override
  void initState() {
    super.initState();
    _muatBiodataTersimpan();
  }

// Mengisi kembali formulir dari data yang tersimpan di GetX.
  void _muatBiodataTersimpan() {
    final data = Get.find<PendaftaranController>().biodata;

    if (data.isEmpty) {
      return;
    }

    _nikController.text = data['nik']?.toString() ?? '';
    _nisnController.text = data['nisn']?.toString() ?? '';
    _namaController.text = data['nama']?.toString() ?? '';
    _tempatLahirController.text =
        data['tempat_lahir']?.toString() ?? '';
    _alamatController.text = data['alamat']?.toString() ?? '';

    // Mengembalikan pilihan jenis kelamin.
    final jenisKelamin = data['jenis_kelamin']?.toString();

    if (jenisKelamin == 'Laki-laki' ||
        jenisKelamin == 'Perempuan') {
      _jenisKelamin = jenisKelamin;
    }

    // Mengembalikan tanggal lahir dari format yyyy-MM-dd.
    final tanggal = data['tanggal_lahir']?.toString();

    if (tanggal != null && tanggal.isNotEmpty) {
      final hasilTanggal = DateTime.tryParse(tanggal);

      if (hasilTanggal != null) {
        _tanggalLahir = hasilTanggal;

        _tanggalController.text =
        '${hasilTanggal.day.toString().padLeft(2, '0')}/'
            '${hasilTanggal.month.toString().padLeft(2, '0')}/'
            '${hasilTanggal.year}';
      }
    }
  }


  static const hijauTua = Color(0xFF3F6959);
  static const hijauMuda = Color(0xFFE8F9F1);
  static const hijauInput = Color(0xFFE4F6EE);
  static const teksUtama = Color(0xFF202B28);

  @override
  void dispose() {
    _nikController.dispose();
    _nisnController.dispose();
    _namaController.dispose();
    _tempatLahirController.dispose();
    _tanggalController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  // Pilih tanggal lahir melalui kalender
  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();

    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggalLahir ?? DateTime(sekarang.year - 7),
      firstDate: DateTime(2000),
      lastDate: sekarang,
      helpText: 'Pilih Tanggal Lahir',
      locale: const Locale('id', 'ID'),
    );

    if (hasil != null && mounted) {
      setState(() {
        _tanggalLahir = hasil;
        _tanggalController.text =
        '${hasil.day.toString().padLeft(2, '0')}/'
            '${hasil.month.toString().padLeft(2, '0')}/'
            '${hasil.year}';
      });
    }
  }

  // Validasi formulir, belum mengirim ke backend
  void _simpanDanLanjut() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Patokan usia berdasarkan 1 Juli tahun ajaran contoh
    final batasUsia = DateTime(2019, 7, 1);

    if (_tanggalLahir == null || _tanggalLahir!.isAfter(batasUsia)) {
      Get.snackbar(
        'Usia Belum Memenuhi',
        'Calon murid harus berusia minimal 6 tahun '
            'pada 1 Juli 2025.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // Disiapkan untuk integrasi FastAPI pada tahap berikutnya
    final dataMurid = {
      'nik': _nikController.text.trim(),
      'nisn': _nisnController.text.trim(),
      'nama': _namaController.text.trim(),
      'tempat_lahir': _tempatLahirController.text.trim(),
      'tanggal_lahir': _tanggalLahir!.toIso8601String().split('T').first,
      'jenis_kelamin': _jenisKelamin,
      'alamat': _alamatController.text.trim(),
    };

    // Simpan biodata sementara menggunakan GetX Controller
    Get.find<PendaftaranController>().simpanBiodata(dataMurid);

    // Berpindah ke halaman Upload Dokumen
    Get.to(() => const UploadDokumenScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauMuda,
      appBar: AppBar(
        backgroundColor: hijauMuda,
        surfaceTintColor: hijauMuda,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: teksUtama),
          onPressed: () => Get.back(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              color: const Color(0xFFD2F0E2),
              child: const Icon(
                Icons.school_outlined,
                color: hijauTua,
                size: 22,
              ),
            ),
            const SizedBox(width: 9),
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
                  'Biodata Calon Siswa',
                  style: TextStyle(
                    fontSize: 16,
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
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Indikator 4 tahap pendaftaran
              _indikatorTahapan(),

              const SizedBox(height: 22),

              // Judul informasi formulir
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2F1E8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.verified_user,
                      color: hijauTua,
                      size: 22,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Data Calon Murid',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: teksUtama,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Lengkapi data identitas calon siswa '
                                'dengan benar sesuai dokumen resmi '
                                '(KK / Akta).',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.5,
                              color: Color(0xFF56645C),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Form biodata
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('NIK (Nomor Induk Kependudukan)'),
                      _input(
                        controller: _nikController,
                        hint: 'Masukkan 16 digit NIK anak',
                        icon: Icons.badge_outlined,
                        keyboardType: TextInputType.number,
                        formatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'NIK wajib diisi';
                          }
                          if (value.length != 16) {
                            return 'NIK harus 16 digit';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('NISN', info: 'Opsional', wajib: false),
                      _input(
                        controller: _nisnController,
                        hint: 'Masukkan NISN (jika dari TK/PAUD)',
                        icon: Icons.tag,
                        keyboardType: TextInputType.number,
                        formatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value != null &&
                              value.isNotEmpty &&
                              value.length != 10) {
                            return 'NISN harus 10 digit jika diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('Nama Lengkap'),
                      _input(
                        controller: _namaController,
                        hint: 'Nama lengkap sesuai akta kelahiran',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama lengkap wajib diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('Tempat Lahir'),
                      _input(
                        controller: _tempatLahirController,
                        hint: 'Kota / Kabupaten tempat lahir',
                        icon: Icons.location_city_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Tempat lahir wajib diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('Tanggal Lahir'),
                      TextFormField(
                        controller: _tanggalController,
                        readOnly: true,
                        onTap: _pilihTanggal,
                        decoration: _dekorasiInput(
                          hint: 'dd/mm/yyyy',
                          icon: Icons.calendar_month_outlined,
                        ),
                        validator: (_) {
                          if (_tanggalLahir == null) {
                            return 'Tanggal lahir wajib dipilih';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('Jenis Kelamin'),
                      DropdownButtonFormField<String>(
                        initialValue: _jenisKelamin,
                        isExpanded: true,
                        decoration: _dekorasiInput(
                          hint: 'Pilih Jenis Kelamin',
                          icon: null,
                        ),
                        hint: const Text(
                          'Pilih Jenis Kelamin',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF66756C),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Laki-laki',
                            child: Text('Laki-laki'),
                          ),
                          DropdownMenuItem(
                            value: 'Perempuan',
                            child: Text('Perempuan'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _jenisKelamin = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Jenis kelamin wajib dipilih';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _label('Alamat'),
                      TextFormField(
                        controller: _alamatController,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: _dekorasiInput(
                          hint: 'Alamat lengkap tempat tinggal saat ini\n'
                              '(Jalan, RT/RW, Kelurahan, Kecamatan)',
                          icon: null,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Alamat wajib diisi';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 17),

              // Catatan usia
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F2E9),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: hijauTua,
                      size: 21,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Pastikan usia calon murid minimal 6 tahun '
                            'pada tanggal 1 Juli tahun ajaran berjalan.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          color: Color(0xFF40584A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Tombol simpan dan lanjut
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _simpanDanLanjut,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: hijauTua,
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shape: const StadiumBorder(),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Simpan dan Lanjut',
                        style: TextStyle(fontSize: 15),
                      ),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _indikatorTahapan() {
    final tahap = ['Data Murid', 'Dokumen', 'Jalur', 'Sekolah'];

    return Row(
      children: List.generate(tahap.length, (index) {
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: index == 0
                          ? Colors.transparent
                          : const Color(0xFFD7E4DA),
                    ),
                  ),
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: index == 0
                        ? hijauTua
                        : const Color(0xFFE0F0E8),
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontSize: 12,
                        color: index == 0
                            ? Colors.white
                            : const Color(0xFF55675C),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: index == tahap.length - 1
                          ? Colors.transparent
                          : const Color(0xFFD7E4DA),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Text(
                tahap[index],
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF47584D),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _label(String text, {String? info, bool wajib = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: teksUtama,
                ),
                children: [
                  TextSpan(text: text),
                  if (wajib)
                    const TextSpan(
                      text: ' *',
                      style: TextStyle(color: Colors.red),
                    ),
                ],
              ),
            ),
          ),
          if (info != null)
            Text(
              info,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF68766D),
              ),
            ),
        ],
      ),
    );
  }

  InputDecoration _dekorasiInput({
    required String hint,
    IconData? icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 13,
        color: Color(0xFF7C8C82),
      ),
      suffixIcon: icon == null
          ? null
          : Icon(icon, color: const Color(0xFF657F71), size: 21),
      filled: true,
      fillColor: hijauInput,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: hijauTua, width: 1.5),
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.redAccent),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? formatters,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: formatters,
      validator: validator,
      style: const TextStyle(fontSize: 13),
      decoration: _dekorasiInput(hint: hint, icon: icon),
    );
  }
}
