import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> getJson(String url) async {
    final res = await _client.get(
      Uri.parse(url),
      headers: const {'Accept': 'application/json'},
    );
    return _decode(res);
  }

  Future<Map<String, dynamic>> postJson(
    String url,
    Map<String, dynamic> body,
  ) async {
    final res = await _client.post(
      Uri.parse(url),
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(body),
    );
    final decoded = _decode(res);
    if (decoded is Map<String, dynamic>) return decoded;
    throw const ApiException(500, 'Format respons JSON tidak sesuai.');
  }

  dynamic _decode(http.Response res) {
    final raw = res.body.isEmpty ? '{}' : res.body;
    final decoded = jsonDecode(raw);
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return decoded;
    }
    final msg = decoded is Map<String, dynamic>
        ? (decoded['message']?.toString() ?? 'Permintaan API gagal.')
        : 'Permintaan API gagal.';
    throw ApiException(res.statusCode, msg);
  }
}
