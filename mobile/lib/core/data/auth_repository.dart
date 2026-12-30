import 'scrybl_api_client.dart';

class AuthSessionResult {
  const AuthSessionResult({
    required this.token,
    required this.user,
  });

  final String token;
  final Map<String, dynamic> user;
}

/// Repository untuk autentikasi, profil, pengaturan, dan sinkronisasi awal (`/sync/state`).
class AuthRepository {
  AuthRepository._();

  static final AuthRepository instance = AuthRepository._();

  final ScryblApiClient _api = ScryblApiClient.instance;

  Future<AuthSessionResult> login({
    required String email,
    required String password,
  }) async {
    final res = await _api.post(
      '/auth/login',
      auth: false,
      body: {
        'email': email.trim().toLowerCase(),
        'password': password,
      },
    );
    final token = res['token']?.toString() ?? '';
    final userRaw = res['user'];
    if (token.isEmpty || userRaw is! Map) {
      throw const ScryblApiException(
        'Respons login dari server tidak lengkap.',
        statusCode: 500,
      );
    }
    await _api.setToken(token);
    return AuthSessionResult(
      token: token,
      user: Map<String, dynamic>.from(userRaw),
    );
  }

  Future<AuthSessionResult> register({
    required String email,
    required String password,
    required String displayName,
    String? studyGoal,
  }) async {
    final body = <String, dynamic>{
      'email': email.trim().toLowerCase(),
      'password': password,
      'displayName': displayName.trim(),
    };
    if (studyGoal != null && studyGoal.trim().isNotEmpty) {
      body['studyGoal'] = studyGoal.trim();
    }
    final res = await _api.post('/auth/register', auth: false, body: body);
    final token = res['token']?.toString() ?? '';
    final userRaw = res['user'];
    if (token.isEmpty || userRaw is! Map) {
      throw const ScryblApiException(
        'Respons pendaftaran dari server tidak lengkap.',
        statusCode: 500,
      );
    }
    await _api.setToken(token);
    return AuthSessionResult(
      token: token,
      user: Map<String, dynamic>.from(userRaw),
    );
  }

  Future<String> forgotPassword(String email) async {
    final res = await _api.post(
      '/auth/forgot-password',
      auth: false,
      body: {'email': email.trim().toLowerCase()},
    );
    return res['message']?.toString() ??
        'Kode OTP 6 digit telah dikirim ke email kamu.';
  }

  Future<String> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    final res = await _api.post(
      '/auth/verify-reset-otp',
      auth: false,
      body: {
        'email': email.trim().toLowerCase(),
        'otp': otp.trim(),
      },
    );
    return res['resetToken']?.toString() ?? '';
  }

  Future<String> resetPassword({
    required String email,
    required String newPassword,
    String? otp,
    String? resetToken,
  }) async {
    final body = <String, dynamic>{
      'email': email.trim().toLowerCase(),
      'newPassword': newPassword,
    };
    if (resetToken != null && resetToken.isNotEmpty) {
      body['resetToken'] = resetToken;
    } else if (otp != null && otp.trim().isNotEmpty) {
      body['otp'] = otp.trim();
    }
    final res = await _api.post('/auth/reset-password', auth: false, body: body);
    return res['message']?.toString() ??
        'Kata sandi berhasil diperbarui. Silakan masuk dengan kata sandi baru.';
  }

  Future<String> sendOtp({
    required String email,
    String purpose = 'email_verify',
  }) async {
    final res = await _api.post(
      '/auth/send-otp',
      auth: false,
      body: {
        'email': email.trim().toLowerCase(),
        'purpose': purpose,
      },
    );
    return res['message']?.toString() ??
        'Kode OTP 6 digit telah dikirim ke $email.';
  }

  Future<bool> verifyOtp({
    required String email,
    required String otp,
    String purpose = 'email_verify',
  }) async {
    final res = await _api.post(
      '/auth/verify-otp',
      auth: false,
      body: {
        'email': email.trim().toLowerCase(),
        'otp': otp.trim(),
        'purpose': purpose,
      },
    );
    return res['verified'] == true || res['ok'] == true;
  }

  Future<Map<String, dynamic>> fetchMe() => _api.get('/me');

  Future<void> updateMe(Map<String, dynamic> patch) async {
    if (patch.isEmpty) return;
    await _api.patch('/me', body: patch);
  }

  Future<void> updateSettings(Map<String, dynamic> patch) async {
    if (patch.isEmpty) return;
    await _api.patch('/me/settings', body: patch);
  }

  Future<Map<String, dynamic>> fetchSyncState() => _api.get('/sync/state');

  Future<void> logout() => _api.setToken(null);
}
