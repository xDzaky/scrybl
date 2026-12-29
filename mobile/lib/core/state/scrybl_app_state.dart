import 'package:flutter/foundation.dart';

/// State sesi global frontend Scrybl tanpa ketergantungan plugin tambahan.
/// Nantinya mudah disambungkan ke `shared_preferences` atau API backend.
class ScryblAppState extends ChangeNotifier {
  ScryblAppState._();

  static final ScryblAppState instance = ScryblAppState._();

  String displayName = 'Dzaky';
  String email = 'dzaky@scrybl.app';
  String studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';

  bool dailyReminder = true;
  bool offlineWifiOnly = true;
  bool soundEffects = false;
  bool twoFactor = false;
  bool showOnLeaderboard = true;

  String selectedLanguage = 'Bahasa Indonesia';
  int unreadNotifications = 2;

  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.isEmpty) return 'DZ';
    if (parts.length == 1) {
      final s = parts.first.toUpperCase();
      return s.length >= 2 ? s.substring(0, 2) : s;
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateProfile({
    required String name,
    required String emailAddress,
    required String goal,
  }) {
    final cleanName = name.trim();
    if (cleanName.isNotEmpty) displayName = cleanName;
    if (emailAddress.trim().isNotEmpty) email = emailAddress.trim();
    if (goal.trim().isNotEmpty) studyGoal = goal.trim();
    notifyListeners();
  }

  void setDailyReminder(bool value) {
    dailyReminder = value;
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

  void setTwoFactor(bool value) {
    twoFactor = value;
    notifyListeners();
  }

  void setShowOnLeaderboard(bool value) {
    showOnLeaderboard = value;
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

  void resetDemo() {
    displayName = 'Dzaky';
    email = 'dzaky@scrybl.app';
    studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';
    dailyReminder = true;
    offlineWifiOnly = true;
    soundEffects = false;
    twoFactor = false;
    showOnLeaderboard = true;
    selectedLanguage = 'Bahasa Indonesia';
    unreadNotifications = 2;
    notifyListeners();
  }
}
