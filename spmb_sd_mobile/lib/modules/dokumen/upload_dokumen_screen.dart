import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../pendaftaran/pilih_jalur_screen.dart';
import '../../app/controllers/pendaftaran_controller.dart';

class UploadDokumenScreen extends StatefulWidget {
  const UploadDokumenScreen({super.key});

  @override
  State<UploadDokumenScreen> createState() =>
      _UploadDokumenScreenState();
}

class _UploadDokumenScreenState extends State<UploadDokumenScreen> {
  static const Color darkGreen = Color(0xFF3F6959);
  static const Color lightGreen = Color(0xFFEAFBF3);
  static const Color softGreen = Color(0xFFE3F3EB);
  static const Color darkText = Color(0xFF26352E);
  static const Color greyText = Color(0xFF68716C);
  static const Color cream = Color(0xFFE8E5DF);

  static const int maxSize = 5 * 1024 * 1024;
  // Mengambil controller pendaftaran dari GetX
  final PendaftaranController _pendaftaran =
  Get.find<PendaftaranController>();
  // Mengambil dokumen yang tersimpan sementara
  Map<String, PlatformFile> get _selectedFiles =>
      _pendaftaran.dokumen;
  bool _isPicking = false;

  Future<void> _pickDocument(
      String key, {
        bool imageOnly = false,
      }) async {
    if (_isPicking) return;

    setState(() => _isPicking = true);

    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: imageOnly
            ? ['jpg', 'jpeg', 'png']
            : ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (!mounted || file == null) return;

      final extension = file.extension?.toLowerCase() ?? '';
      final allowed = imageOnly
          ? ['jpg', 'jpeg', 'png']
          : ['pdf', 'jpg', 'jpeg', 'png'];

      if (!allowed.contains(extension)) {
        _showMessage(
          'Format tidak sesuai',
          'Silakan pilih dokumen dengan format yang diizinkan.',
        );
        return;
      }

      final length = file.lengthSync() ?? await file.length();
      if (!mounted) return;

      if (length == null) {
        _showMessage(
          'File tidak terbaca',
          'Ukuran berkas tidak dapat diperiksa.',
        );
        return;
      }

      if (length == 0) {
        _showMessage(
          'File kosong',
          'Silakan pilih file yang memiliki isi.',
        );
        return;
      }

      if (length > maxSize) {
        _showMessage(
          'Ukuran terlalu besar',
          'Maksimal ukuran dokumen adalah 5 MB.',
        );
        return;
      }
      setState(() {
        _pendaftaran.simpanDokumen(key, file);
      });

      _showMessage(
        'File berhasil dipilih',
        '${file.name} siap digunakan.',
      );
    } catch (error) {
      debugPrint('File picker error: $error');
      if (mounted) {
        _showMessage(
          'Gagal memilih file',
          'Silakan coba kembali.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  void _showMessage(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  void _saveAndContinue() {
    const requiredDocuments = {
      'kk': 'Kartu Keluarga (KK)',
      'akta': 'Akta Kelahiran',
      'foto': 'Foto Calon Murid',
    };

    final missing = requiredDocuments.entries
        .where((item) => !_selectedFiles.containsKey(item.key))
        .map((item) => item.value)
        .toList();

    if (missing.isNotEmpty) {
      _showMessage(
        'Dokumen belum lengkap',
        'Silakan pilih: ${missing.join(", ")}.',
      );
      return;
    }
    // Berpindah ke halaman Pilih Jalur Pendaftaran
    Get.to(() => const PilihJalurScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreen,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStepper(),
                    const SizedBox(height: 22),
                    _buildIntroduction(),
                    const SizedBox(height: 15),
                    _buildNotice(),
                    const SizedBox(height: 17),

                    _documentCard(
                      keyName: 'kk',
                      title: 'Kartu Keluarga (KK)',
                      description:
                      'Format: PDF, JPG, PNG • Maks. 5 MB',
                      icon: Icons.family_restroom,
                      requiredDocument: true,
                    ),
                    const SizedBox(height: 9),

                    _documentCard(
                      keyName: 'akta',
                      title: 'Akta Kelahiran',
                      description:
                      'Format: PDF, JPG, PNG • Maks. 5 MB',
                      icon: Icons.description_outlined,
                      requiredDocument: true,
                    ),
                    const SizedBox(height: 9),

                    _documentCard(
                      keyName: 'foto',
                      title: 'Foto Calon Murid',
                      description:
                      'Format: JPG, PNG • Maks. 5 MB\n'
                          '(Pasfoto formal berwarna terbaru)',
                      icon: Icons.face_outlined,
                      requiredDocument: true,
                      imageOnly: true,
                    ),
                    const SizedBox(height: 9),

                    _documentCard(
                      keyName: 'skl',
                      title: 'Surat Keterangan Lulus',
                      description:
                      'Format: PDF, JPG, PNG • Maks. 5 MB '
                          '(TK / RA jika ada)',
                      icon: Icons.workspace_premium_outlined,
                      requiredDocument: false,
                    ),
                    const SizedBox(height: 9),

                    _documentCard(
                      keyName: 'pendukung',
                      title: 'Dokumen Pendukung Lain',
                      description:
                      'Format: PDF, JPG, PNG • Maks. 5 MB. \n '
                          'Afirmasi: bukti kelayakan sesuai ketentuan.\n'
                          'Mutasi: surat penugasan atau perpindahan tugas orang tua/wali.'
                          'Dokumen ini dapat menjadi wajib sesuai jalur yang dipilih.',
                      icon: Icons.inventory_2_outlined,
                      requiredDocument: false,
                    ),

                    const SizedBox(height: 17),
                    _buildSecurityNotice(),
                  ],
                ),
              ),
            ),
            _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: lightGreen,
      surfaceTintColor: lightGreen,
      toolbarHeight: 65,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: darkText),
        onPressed: () => Get.back(),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            color: softGreen,
            child: const Icon(
              Icons.school_outlined,
              size: 22,
              color: darkGreen,
            ),
          ),
          const SizedBox(width: 9),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SPMB SD',
                style: TextStyle(
                  fontSize: 11,
                  color: greyText,
                ),
              ),
              Text(
                'Unggah Dokumen',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: darkText,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: const [
        CircleAvatar(
          radius: 17,
          backgroundColor: darkGreen,
          child: Icon(
            Icons.person_outline,
            color: Colors.white,
            size: 19,
          ),
        ),
        SizedBox(width: 22),
      ],
    );
  }

  Widget _buildStepper() {
    const steps = [
      'Data Murid',
      'Dokumen',
      'Jalur',
      'Sekolah',
    ];

    return Row(
      children: List.generate(steps.length, (index) {
        final isDone = index == 0;
        final isActive = index == 1;

        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 2,
                      color: index == 1
                          ? darkGreen
                          : index == 0
                          ? Colors.transparent
                          : const Color(0xFFD4E5DD),
                    ),
                  ),
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: isDone || isActive
                        ? darkGreen
                        : const Color(0xFFDDECE5),
                    child: isDone
                        ? const Icon(
                      Icons.check,
                      size: 19,
                      color: Colors.white,
                    )
                        : Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: isActive
                            ? Colors.white
                            : const Color(0xFF687A70),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 2,
                      color: index == 0
                          ? darkGreen
                          : const Color(0xFFD4E5DD),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Text(
                steps[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight:
                  isActive ? FontWeight.w600 : FontWeight.normal,
                  color: darkText,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildIntroduction() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: darkGreen),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Upload Dokumen Persyaratan',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: darkText,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Unggah dokumen asli dalam format PDF, JPG, '
                'atau PNG. Ukuran maksimal 5 MB per file.',
            style: TextStyle(
              fontSize: 12,
              color: greyText,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotice() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      color: Color(0xFFE5EBE6),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.verified_outlined,
              size: 19,
              color: darkGreen,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Pastikan foto atau hasil scan dokumen jelas, '
                  'tidak terpotong, dan dapat dibaca dengan mudah.',
              style: TextStyle(
                fontSize: 11,
                height: 1.5,
                color: greyText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _documentCard({
    required String keyName,
    required String title,
    required String description,
    required IconData icon,
    required bool requiredDocument,
    bool imageOnly = false,
  }) {
    final file = _selectedFiles[keyName];
    final isSelected = file != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                color: softGreen,
                child: Icon(
                  icon,
                  color: darkGreen,
                  size: 23,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 5,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: darkText,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: requiredDocument
                                ? const Color(0xFFFFE1E1)
                                : const Color(0xFFE1F0E8),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            requiredDocument ? 'Wajib' : 'Opsional',
                            style: TextStyle(
                              fontSize: 10,
                              color: requiredDocument
                                  ? const Color(0xFFA52C3B)
                                  : darkGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 11,
                        color: greyText,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      isSelected
                          ? Icons.check_circle_outline
                          : Icons.sentiment_neutral_outlined,
                      size: 16,
                      color: isSelected ? darkGreen : greyText,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        isSelected ? file.name : 'Belum diunggah',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected ? darkGreen : greyText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                height: 40,
                child: ElevatedButton.icon(
                  onPressed: _isPicking
                      ? null
                      : () => _pickDocument(
                    keyName,
                    imageOnly: imageOnly,
                  ),
                  icon: Icon(
                    isSelected
                        ? Icons.refresh
                        : Icons.upload_outlined,
                    size: 16,
                  ),
                  label: Text(
                    isSelected ? 'Ganti' : 'Unggah',
                    style: const TextStyle(fontSize: 12),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    requiredDocument ? darkGreen : cream,
                    foregroundColor: requiredDocument
                        ? Colors.white
                        : darkText,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
            ],
          ),
          if (isSelected) ...[
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    _pendaftaran.hapusDokumen(keyName);
                  });
                },
                icon: const Icon(
                  Icons.delete_outline,
                  size: 16,
                ),
                label: const Text('Hapus file'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  textStyle: const TextStyle(fontSize: 11),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSecurityNotice() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      color: softGreen,
      child: const Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: Color(0xFFD0EBDD),
            child: Icon(
              Icons.lock_outline,
              size: 20,
              color: darkGreen,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Aman & Terlindungi',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: darkText,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Dokumen hanya digunakan untuk proses '
                      'verifikasi panitia SPMB.',
                  style: TextStyle(
                    fontSize: 11,
                    color: greyText,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      color: lightGreen,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: SizedBox(
        width: double.infinity,
        height: 53,
        child: ElevatedButton(
          onPressed: _saveAndContinue,
          style: ElevatedButton.styleFrom(
            backgroundColor: darkGreen,
            foregroundColor: Colors.white,
            elevation: 2,
            shape: const StadiumBorder(),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Simpan dan Lanjut',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 10),
              Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
