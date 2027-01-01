
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'api_config.dart';

class AuthService {
  AuthService({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static const String _accessKey = 'spmb_access_token';
  static const String _refreshKey = 'spmb_refresh_token';

  // LOGIN DENGAN FASTAPI
  Future<void> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse(
      '${ApiConfig.baseUrl}/api/auth/login',
    );

    final response = await _client
        .post(
      uri,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email.trim(),
        'password': password,
      }),
    )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode == 401) {
      throw Exception('Email atau password salah.');
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Login gagal. Kode: ${response.statusCode}',
      );
    }

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    );

    if (data is! Map ||
        data['access_token'] is! String ||
        data['refresh_token'] is! String) {
      throw const FormatException(
        'Respons login dari server tidak sesuai.',
      );
    }

    // Simpan token menggunakan penyimpanan aman.
    await _storage.write(
      key: _accessKey,
      value: data['access_token'] as String,
    );

    await _storage.write(
      key: _refreshKey,
      value: data['refresh_token'] as String,
    );
  }

  // AMBIL PROFIL PENGGUNA DARI FASTAPI
  Future<Map<String, dynamic>> getProfile() async {
    final token = await getAccessToken();

    if (token == null || token.isEmpty) {
      throw Exception('Sesi login tidak ditemukan.');
    }

    final uri = Uri.parse(
      '${ApiConfig.baseUrl}/api/auth/me',
    );

    final response = await _client.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(const Duration(seconds: 20));

    if (response.statusCode == 401) {
      throw Exception(
        'Sesi login sudah berakhir. Silakan masuk kembali.',
      );
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil profil. Kode: ${response.statusCode}',
      );
    }

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    );

    if (data is! Map<String, dynamic> ||
        data['id'] is! int ||
        data['nama_lengkap'] is! String ||
        data['email'] is! String) {
      throw const FormatException(
        'Data profil dari server tidak sesuai.',
      );
    }

    return data;
  }

  // AMBIL ACCESS TOKEN
  Future<String?> getAccessToken() async {
    return _storage.read(key: _accessKey);
  }

  // AMBIL REFRESH TOKEN
  Future<String?> getRefreshToken() async {
    return _storage.read(key: _refreshKey);
  }

  // LOGOUT DENGAN FASTAPI
  Future<void> logout() async {
    final refreshToken = await getRefreshToken();

    if (refreshToken != null && refreshToken.isNotEmpty) {
      final uri = Uri.parse(
        '${ApiConfig.baseUrl}/api/auth/logout',
      );

      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'refresh_token': refreshToken,
        }),
      ).timeout(const Duration(seconds: 20));

      if (response.statusCode != 200 &&
          response.statusCode != 401) {
        throw Exception(
          'Logout gagal. Kode: ${response.statusCode}',
        );
      }
    }

    // Hapus token dari penyimpanan lokal.
    await clearTokens();
  }

  // HAPUS TOKEN LOKAL
  Future<void> clearTokens() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }

  void dispose() {
    _client.close();
  }
}
