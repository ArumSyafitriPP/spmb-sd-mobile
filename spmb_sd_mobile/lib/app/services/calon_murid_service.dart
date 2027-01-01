
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';

class CalonMuridService {
  CalonMuridService({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  Future<Map<String, dynamic>> simpanBiodata({
    required String accessToken,
    required Map<String, dynamic> biodata,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/api/calon-murid');

    // Menyesuaikan nama field Flutter dengan FastAPI.
    final payload = {
      'nama_lengkap': biodata['nama'],
      'nik': biodata['nik'],
      'nisn': _opsional(biodata['nisn']),
      'tempat_lahir': biodata['tempat_lahir'],
      'tanggal_lahir': biodata['tanggal_lahir'],
      'jenis_kelamin': biodata['jenis_kelamin'],
      'alamat': biodata['alamat'],
    };

    final response = await _client
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 20));

    final result = jsonDecode(utf8.decode(response.bodyBytes));

    if (response.statusCode == 201 && result is Map) {
      return Map<String, dynamic>.from(result);
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw Exception('Sesi login tidak valid. Silakan login kembali.');
    }

    if (response.statusCode == 422) {
      throw Exception('Biodata belum sesuai dengan aturan pendaftaran.');
    }

    throw Exception('Gagal menyimpan biodata (${response.statusCode}).');
  }

  String? _opsional(dynamic value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? null : text;
  }

  void dispose() {
    _client.close();
  }
}
