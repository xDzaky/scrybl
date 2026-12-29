import 'package:flutter/foundation.dart';

class ActiveDeviceSession {
  ActiveDeviceSession({
    required this.id,
    required this.deviceName,
    required this.location,
    required this.lastActive,
    required this.isCurrent,
  });

  final String id;
  final String deviceName;
  final String location;
  final String lastActive;
  final bool isCurrent;
}

class OfflinePdfPack {
  OfflinePdfPack({
    required this.id,
    required this.title,
    required this.subject,
    required this.sizeMb,
    required this.lessons,
    required this.summaryPoints,
    this.downloaded = true,
  });

  final String id;
  final String title;
  final String subject;
  final double sizeMb;
  final int lessons;
  final List<String> summaryPoints;
  bool downloaded;
}

/// State sesi global frontend Scrybl yang bekerja real-time di seluruh halaman.
class ScryblAppState extends ChangeNotifier {
  ScryblAppState._();

  static final ScryblAppState instance = ScryblAppState._();

  // Profil
  String displayName = 'Dzaky';
  String username = '@dzaky_scrybl';
  String email = 'dzaky@scrybl.app';
  String school = 'SMK Telkom • RPL';
  String phone = '0812-3456-7890';
  String studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';
  Uint8List? avatarBytes;
  List<String> favoriteSubjects = ['Matematika', 'Informatika'];

  // Pengaturan Belajar & Aplikasi (real-time)
  bool dailyReminder = true;
  int reminderHour = 19;
  int reminderMinute = 30;
  bool offlineWifiOnly = true;
  bool soundEffects = false;
  bool hapticFeedback = true;
  bool autoPlayNext = true;
  bool dataSaverMode = false;
  double cacheSizeMb = 12.4;

  // Keamanan & Privasi (real-time)
  bool twoFactor = false;
  bool loginAlerts = true;
  bool showOnLeaderboard = true;
  bool shareProgress = true;
  String selectedLanguage = 'Bahasa Indonesia';
  int unreadNotifications = 2;

  List<ActiveDeviceSession> activeSessions = [
    ActiveDeviceSession(
      id: 'curr',
      deviceName: 'POCO X7 Pro (Perangkat Ini)',
      location: 'Malang, Jawa Timur',
      lastActive: 'Aktif sekarang',
      isCurrent: true,
    ),
    ActiveDeviceSession(
      id: 'web1',
      deviceName: 'Chrome Desktop • Windows',
      location: 'Malang, Jawa Timur',
      lastActive: '2 jam lalu',
      isCurrent: false,
    ),
  ];

  List<OfflinePdfPack> offlinePacks = [
    OfflinePdfPack(
      id: 'p1',
      title: 'Matematika • Persamaan Kuadrat',
      subject: 'Matematika',
      sizeMb: 4.8,
      lessons: 6,
      summaryPoints: [
        'Bentuk umum: ax² + bx + c = 0 dengan a ≠ 0.',
        'Diskriminan: D = b² − 4ac menentukan jenis akar.',
        'Jika D > 0: dua akar real berbeda; D = 0: akar kembar; D < 0: tidak punya akar real.',
        'Jumlah akar: x₁ + x₂ = −b/a dan hasil kali akar: x₁ · x₂ = c/a.',
      ],
    ),
    OfflinePdfPack(
      id: 'p2',
      title: 'Sains • Hukum Newton II',
      subject: 'Sains',
      sizeMb: 3.6,
      lessons: 4,
      summaryPoints: [
        'Rumus inti: ΣF = m · a (Gaya = massa × percepatan).',
        'Selalu konversi satuan massa dari gram ke kilogram sebelum menghitung.',
        'Satuan SI: Gaya (Newton), Massa (kg), Percepatan (m/s²).',
      ],
    ),
    OfflinePdfPack(
      id: 'p3',
      title: 'Bahasa • Teks Argumentasi',
      subject: 'Bahasa Indonesia',
      sizeMb: 4.0,
      lessons: 5,
      summaryPoints: [
        'Struktur utama: Pendahuluan (tesis), Tubuh Argumen (data/fakta), dan Kesimpulan.',
        'Fakta bersifat objektif dan terukur; opini mengandung penilaian subjektif.',
        'Perhatikan konjungsi kausalitas seperti "oleh karena itu" dan "sehingga".',
      ],
    ),
  ];

  String get reminderTimeFormatted {
    final hh = reminderHour.toString().padLeft(2, '0');
    final mm = reminderMinute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.isEmpty) return 'DZ';
    if (parts.length == 1) {
      final s = parts.first.toUpperCase();
      return s.length >= 2 ? s.substring(0, 2) : s;
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  int get securityScore {
    int score = 40;
    if (twoFactor) score += 30;
    if (loginAlerts) score += 15;
    if (!showOnLeaderboard) score += 15;
    else score += 10;
    return score.clamp(0, 100);
  }

  void updateProfile({
    required String name,
    required String emailAddress,
    required String goal,
    String? newUsername,
    String? newSchool,
    String? newPhone,
    List<String>? newFavorites,
  }) {
    final cleanName = name.trim();
    if (cleanName.isNotEmpty) displayName = cleanName;
    if (emailAddress.trim().isNotEmpty) email = emailAddress.trim();
    if (goal.trim().isNotEmpty) studyGoal = goal.trim();
    if (newUsername != null && newUsername.trim().isNotEmpty) {
      username = newUsername.trim().startsWith('@')
          ? newUsername.trim()
          : '@${newUsername.trim()}';
    }
    if (newSchool != null) school = newSchool.trim();
    if (newPhone != null) phone = newPhone.trim();
    if (newFavorites != null) favoriteSubjects = List.of(newFavorites);
    notifyListeners();
  }

  void setAvatarBytes(Uint8List? bytes) {
    avatarBytes = bytes;
    notifyListeners();
  }

  void setDailyReminder(bool value) {
    dailyReminder = value;
    notifyListeners();
  }

  void setReminderTime(int hour, int minute) {
    reminderHour = hour;
    reminderMinute = minute;
    notifyListeners();
  }

  void setOfflineWifiOnly(bool value) {
    offlineWifiOnly = value;
    notifyListeners();
  }

  void setSoundEffects(bool value) {
    soundEffects = value;
    notifyListeners();
  }

  void setHapticFeedback(bool value) {
    hapticFeedback = value;
    notifyListeners();
  }

  void setAutoPlayNext(bool value) {
    autoPlayNext = value;
    notifyListeners();
  }

  void setDataSaverMode(bool value) {
    dataSaverMode = value;
    notifyListeners();
  }

  void clearCache() {
    cacheSizeMb = 0.0;
    notifyListeners();
  }

  void setTwoFactor(bool value) {
    twoFactor = value;
    notifyListeners();
  }

  void setLoginAlerts(bool value) {
    loginAlerts = value;
    notifyListeners();
  }

  void setShowOnLeaderboard(bool value) {
    showOnLeaderboard = value;
    notifyListeners();
  }

  void setShareProgress(bool value) {
    shareProgress = value;
    notifyListeners();
  }

  void removeSession(String id) {
    activeSessions.removeWhere((s) => s.id == id && !s.isCurrent);
    notifyListeners();
  }

  void setUnreadNotifications(int count) {
    unreadNotifications = count < 0 ? 0 : count;
    notifyListeners();
  }

  void setLanguage(String language) {
    selectedLanguage = language;
    notifyListeners();
  }

  void removeOfflinePack(String id) {
    offlinePacks.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  void clearOfflinePacks() {
    offlinePacks.clear();
    notifyListeners();
  }

  void restoreDemoPacks() {
    offlinePacks = [
      OfflinePdfPack(
        id: 'p1',
        title: 'Matematika • Persamaan Kuadrat',
        subject: 'Matematika',
        sizeMb: 4.8,
        lessons: 6,
        summaryPoints: [
          'Bentuk umum: ax² + bx + c = 0 dengan a ≠ 0.',
          'Diskriminan: D = b² − 4ac menentukan jenis akar.',
          'Jika D > 0: dua akar real berbeda; D = 0: akar kembar; D < 0: tidak punya akar real.',
          'Jumlah akar: x₁ + x₂ = −b/a dan hasil kali akar: x₁ · x₂ = c/a.',
        ],
      ),
      OfflinePdfPack(
        id: 'p2',
        title: 'Sains • Hukum Newton II',
        subject: 'Sains',
        sizeMb: 3.6,
        lessons: 4,
        summaryPoints: [
          'Rumus inti: ΣF = m · a (Gaya = massa × percepatan).',
          'Selalu konversi satuan massa dari gram ke kilogram sebelum menghitung.',
          'Satuan SI: Gaya (Newton), Massa (kg), Percepatan (m/s²).',
        ],
      ),
      OfflinePdfPack(
        id: 'p3',
        title: 'Bahasa • Teks Argumentasi',
        subject: 'Bahasa Indonesia',
        sizeMb: 4.0,
        lessons: 5,
        summaryPoints: [
          'Struktur utama: Pendahuluan (tesis), Tubuh Argumen (data/fakta), dan Kesimpulan.',
          'Fakta bersifat objektif dan terukur; opini mengandung penilaian subjektif.',
          'Perhatikan konjungsi kausalitas seperti "oleh karena itu" dan "sehingga".',
        ],
      ),
    ];
    notifyListeners();
  }

  void resetDemo() {
    displayName = 'Dzaky';
    username = '@dzaky_scrybl';
    email = 'dzaky@scrybl.app';
    school = 'SMK Telkom • RPL';
    phone = '0812-3456-7890';
    studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';
    avatarBytes = null;
    favoriteSubjects = ['Matematika', 'Informatika'];
    dailyReminder = true;
    reminderHour = 19;
    reminderMinute = 30;
    offlineWifiOnly = true;
    soundEffects = false;
    hapticFeedback = true;
    autoPlayNext = true;
    dataSaverMode = false;
    cacheSizeMb = 12.4;
    twoFactor = false;
    loginAlerts = true;
    showOnLeaderboard = true;
    shareProgress = true;
    selectedLanguage = 'Bahasa Indonesia';
    unreadNotifications = 2;
    restoreDemoPacks();
    notifyListeners();
  }
}
