import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import '../state/scrybl_app_state.dart';

/// Jembatan native Android untuk:
/// 1. Penyimpanan token terenkripsi Android Keystore (AES-GCM 256-bit)
/// 2. Text-to-Speech (TTS) 5 bahasa (ID, EN, JA, AR, ZH)
/// 3. Efek suara kuis & timer (correct, wrong, levelUp, timerDone)
/// 4. Penjadwalan notifikasi pengingat harian OS asli (AlarmManager + NotificationManager)
class ScryblNativeService {
  ScryblNativeService._();

  static const MethodChannel _channel = MethodChannel('com.scrybl/native');

  static bool get _isAndroid => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  // --- 1. Secure Token Storage (Android Keystore AES-GCM) ---

  static Future<bool> saveSecureToken(String key, String value) async {
    if (!_isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('saveSecureToken', {
        'key': key,
        'value': value,
      });
      return ok == true;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> loadSecureToken(String key) async {
    if (!_isAndroid) return null;
    try {
      return await _channel.invokeMethod<String>('loadSecureToken', {'key': key});
    } catch (_) {
      return null;
    }
  }

  static Future<void> deleteSecureToken(String key) async {
    if (!_isAndroid) return;
    try {
      await _channel.invokeMethod<void>('deleteSecureToken', {'key': key});
    } catch (_) {}
  }

  // --- 2. Multi-Language Text-to-Speech (TTS) ---

  static String localeForSubject(String subject) {
    final s = subject.toLowerCase();
    if (s.contains('inggris') || s.contains('english')) return 'en-US';
    if (s.contains('jepang') || s.contains('japanese')) return 'ja-JP';
    if (s.contains('arab') || s.contains('arabic')) return 'ar-SA';
    if (s.contains('mandarin') || s.contains('chinese')) return 'zh-CN';
    return 'id-ID';
  }

  static Future<bool> speak(String text, {String locale = 'id-ID'}) async {
    if (text.trim().isEmpty) return false;
    if (!_isAndroid) return false;
    try {
      await _channel.invokeMethod<void>('speakTts', {
        'text': text.trim(),
        'locale': locale,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> stopSpeaking() async {
    if (!_isAndroid) return;
    try {
      await _channel.invokeMethod<void>('stopTts');
    } catch (_) {}
  }

  static Future<void> stopTts() => stopSpeaking();

  // --- 3. Efek Suara Kuis & Timer ---

  static Future<void> playSound(String type) async {
    if (!ScryblAppState.instance.soundEffects) return;
    if (_isAndroid) {
      try {
        await _channel.invokeMethod<void>('playSound', {'type': type});
        return;
      } catch (_) {}
    }
    try {
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {}
  }

  // --- 4. Notifikasi Pengingat Harian OS Asli ---

  static Future<bool> scheduleDailyReminder({
    required int hour,
    required int minute,
    String title = 'Waktunya Jaga Streak Scrybl!',
    String body = 'Selesaikan 3 soal Daily Warmup sekarang agar streak belajarmu tetap aman.',
  }) async {
    if (!_isAndroid) return false;
    try {
      final status = await Permission.notification.status;
      if (!status.isGranted) {
        await Permission.notification.request();
      }
      final ok = await _channel.invokeMethod<bool>('scheduleDailyReminder', {
        'hour': hour,
        'minute': minute,
        'title': title,
        'body': body,
      });
      return ok == true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> cancelDailyReminder() async {
    if (!_isAndroid) return;
    try {
      await _channel.invokeMethod<void>('cancelDailyReminder');
    } catch (_) {}
  }
}
