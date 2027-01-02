import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../services/scrybl_native_service.dart';

/// Error terstruktur untuk seluruh panggilan REST API Scrybl.
class ScryblApiException implements Exception {
  const ScryblApiException(
    this.message, {
    this.statusCode,
    this.errorCode,
  });

  final String message;
  final int? statusCode;
  final String? errorCode;

  /// True jika gagal karena jaringan/timeout (bukan penolakan dari server).
  bool get isNetworkError => statusCode == null;

  @override
  String toString() => message;
}

/// HTTP client terpusat untuk backend Scrybl (Cloudflare Workers + D1 + Workers AI).
/// Tidak pernah menyimpan atau mengirim ADMIN_API_KEY dari aplikasi mobile.
class ScryblApiClient {
  ScryblApiClient._();

  static final ScryblApiClient instance = ScryblApiClient._();

  static const String baseUrl = String.fromEnvironment(
    'SCRYBL_API_BASE_URL',
    defaultValue: 'https://scrybl-admin.pages.dev/api',
  );

  static const String _tokenStorageKey = 'scrybl_auth_token';
  static const Duration _timeout = Duration(seconds: 12);

  String? _token;

  String? get token => _token;
  bool get hasToken => _token != null && _token!.isNotEmpty;

  Future<String?> loadToken() async {
    try {
      final secure = await ScryblNativeService.loadSecureToken(_tokenStorageKey);
      if (secure != null && secure.isNotEmpty) {
        _token = secure;
        return _token;
      }
      final prefs = await SharedPreferences.getInstance();
      final legacy = prefs.getString(_tokenStorageKey);
      if (legacy != null && legacy.isNotEmpty) {
        _token = legacy;
        final migrated = await ScryblNativeService.saveSecureToken(_tokenStorageKey, legacy);
        if (migrated) {
          await prefs.remove(_tokenStorageKey);
        }
      } else {
        _token = null;
      }
    } catch (_) {
      // Aman di lingkungan test tanpa platform storage.
    }
    return _token;
  }

  Future<void> setToken(String? token) async {
    _token = (token != null && token.trim().isNotEmpty) ? token.trim() : null;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_token == null) {
        await ScryblNativeService.deleteSecureToken(_tokenStorageKey);
        await prefs.remove(_tokenStorageKey);
      } else {
        final savedSecure = await ScryblNativeService.saveSecureToken(_tokenStorageKey, _token!);
        if (savedSecure) {
          await prefs.remove(_tokenStorageKey);
        } else {
          await prefs.setString(_tokenStorageKey, _token!);
        }
      }
    } catch (_) {
      // Abaikan bila platform storage belum tersedia.
    }
  }

  Uri _buildUri(String path, [Map<String, String>? query]) {
    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$cleanBase$cleanPath');
    if (query == null || query.isEmpty) return uri;
    return uri.replace(queryParameters: query);
  }

  Map<String, String> _headers({bool includeAuth = true}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (includeAuth && hasToken) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? query,
    bool auth = true,
  }) =>
      _send(
        () => http
            .get(_buildUri(path, query), headers: _headers(includeAuth: auth))
            .timeout(_timeout),
      );

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) =>
      _send(
        () => http
            .post(
              _buildUri(path),
              headers: _headers(includeAuth: auth),
              body: jsonEncode(body ?? const <String, dynamic>{}),
            )
            .timeout(_timeout),
      );

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) =>
      _send(
        () => http
            .patch(
              _buildUri(path),
              headers: _headers(includeAuth: auth),
              body: jsonEncode(body ?? const <String, dynamic>{}),
            )
            .timeout(_timeout),
      );

  Future<Map<String, dynamic>> put(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) =>
      _send(
        () => http
            .put(
              _buildUri(path),
              headers: _headers(includeAuth: auth),
              body: jsonEncode(body ?? const <String, dynamic>{}),
            )
            .timeout(_timeout),
      );

  Future<Map<String, dynamic>> delete(
    String path, {
    bool auth = true,
  }) =>
      _send(
        () => http
            .delete(_buildUri(path), headers: _headers(includeAuth: auth))
            .timeout(_timeout),
      );

  Future<Map<String, dynamic>> _send(
    Future<http.Response> Function() requestFn,
  ) async {
    http.Response response;
    try {
      response = await requestFn();
    } on TimeoutException {
      throw const ScryblApiException(
        'Koneksi ke server melebihi batas waktu. Coba lagi sebentar.',
      );
    } on SocketException {
      throw const ScryblApiException(
        'Tidak ada koneksi internet. Kamu tetap bisa lanjut memakai mode offline/lokal.',
      );
    } on http.ClientException {
      throw const ScryblApiException(
        'Gagal menghubungi server Scrybl. Periksa koneksi internetmu.',
      );
    }

    Map<String, dynamic> decoded = const <String, dynamic>{};
    if (response.body.isNotEmpty) {
      try {
        final raw = jsonDecode(response.body);
        if (raw is Map<String, dynamic>) {
          decoded = raw;
        } else if (raw is Map) {
          decoded = Map<String, dynamic>.from(raw);
        } else {
          decoded = <String, dynamic>{'data': raw};
        }
      } catch (_) {
        decoded = const <String, dynamic>{};
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    final serverMsg = decoded['message']?.toString();
    final errorCode = decoded['error']?.toString();
    throw ScryblApiException(
      (serverMsg != null && serverMsg.isNotEmpty)
          ? serverMsg
          : 'Permintaan gagal (${response.statusCode}).',
      statusCode: response.statusCode,
      errorCode: errorCode,
    );
  }
}
