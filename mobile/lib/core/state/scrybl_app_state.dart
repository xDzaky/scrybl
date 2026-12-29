import 'package:flutter/material.dart';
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

class WeeklyQuestItem {
  WeeklyQuestItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.target,
    required this.rewardXp,
    this.claimed = false,
  });

  final String id;
  final String title;
  final String subtitle;
  int progress;
  final int target;
  final int rewardXp;
  bool claimed;

  bool get isCompleted => progress >= target;
}

class StudyPlanItem {
  StudyPlanItem({
    required this.id,
    required this.subject,
    required this.topic,
    required this.time,
    this.done = false,
  });

  final String id;
  final String subject;
  final String topic;
  final String time;
  bool done;
}

class StudyGroupMember {
  StudyGroupMember({
    required this.name,
    required this.initials,
    required this.xp,
    required this.progress,
    this.isMe = false,
  });

  final String name;
  final String initials;
  final int xp;
  final double progress;
  final bool isMe;
}

class StudyGroup {
  StudyGroup({
    required this.code,
    required this.name,
    required this.subject,
    required this.members,
  });

  final String code;
  final String name;
  final String subject;
  final List<StudyGroupMember> members;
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

  // XP, Streak, Toko & Kustomisasi
  int totalXp = 1240;
  int streakDays = 14;
  int streakFreezeCount = 1;
  String selectedAccentTheme = 'Cobalt';
  Set<String> unlockedThemes = {'Cobalt'};
  String selectedAvatarFrame = 'Polos';
  Set<String> unlockedFrames = {'Polos'};

  // Home Widget (opsional, bisa diaktifkan/dimatikan user)
  bool homeWidgetEnabled = false;

  // Mapel yang sudah tuntas (untuk Sertifikat)
  Set<String> completedSubjects = {'Bahasa Indonesia'};

  // Catatan per paragraf (Inline Comment di Text Lesson)
  Map<String, String> paragraphNotes = {};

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

  List<WeeklyQuestItem> weeklyQuests = [
    WeeklyQuestItem(
      id: 'q1',
      title: 'Selesaikan 3 Bab Sains',
      subtitle: 'Hukum Newton, Usaha & Energi, Reaksi Kimia',
      progress: 2,
      target: 3,
      rewardXp: 150,
    ),
    WeeklyQuestItem(
      id: 'q2',
      title: 'Gunakan Mode Feynman 2×',
      subtitle: 'Jelaskan ulang materi pakai bahasamu sendiri',
      progress: 2,
      target: 2,
      rewardXp: 100,
    ),
    WeeklyQuestItem(
      id: 'q3',
      title: 'Jaga Streak 7 Hari Berturut-turut',
      subtitle: 'Aktif belajar minimal 1 sesi setiap hari',
      progress: 7,
      target: 7,
      rewardXp: 200,
    ),
    WeeklyQuestItem(
      id: 'q4',
      title: 'Selesaikan 1 Simulasi Ujian',
      subtitle: 'Latih fokus dengan Exam Simulator',
      progress: 0,
      target: 1,
      rewardXp: 120,
    ),
  ];

  Map<String, List<StudyPlanItem>> studyPlans = {
    'Sen': [
      StudyPlanItem(id: 'sp1', subject: 'Matematika', topic: 'Persamaan Kuadrat', time: '19:00'),
      StudyPlanItem(id: 'sp2', subject: 'RPL', topic: 'Git & Branching', time: '20:00', done: true),
    ],
    'Sel': [
      StudyPlanItem(id: 'sp3', subject: 'Bahasa Inggris', topic: 'Reading & Grammar', time: '19:30'),
    ],
    'Rab': [
      StudyPlanItem(id: 'sp4', subject: 'Bahasa Arab', topic: 'Kosakata & Nahwu Dasar', time: '19:00'),
    ],
    'Kam': [
      StudyPlanItem(id: 'sp5', subject: 'Sains', topic: 'Hukum Newton II', time: '19:30'),
    ],
    'Jum': [
      StudyPlanItem(id: 'sp6', subject: 'Bahasa Mandarin', topic: 'Pinyin & Nada 1–4', time: '19:00'),
    ],
    'Sab': [
      StudyPlanItem(id: 'sp7', subject: 'Ekonomi & Statistika', topic: 'Statistika Dasar', time: '10:00'),
    ],
    'Min': [
      StudyPlanItem(id: 'sp8', subject: 'Bahasa Jepang', topic: 'Latihan Hiragana', time: '15:00'),
    ],
  };

  List<StudyGroup> joinedGroups = [
    StudyGroup(
      code: 'RPL2A',
      name: 'Kelas RPL 2 • Squad Scrybl',
      subject: 'Rekayasa Perangkat Lunak (RPL)',
      members: [
        StudyGroupMember(name: 'Azhar', initials: 'AZ', xp: 1580, progress: 0.84),
        StudyGroupMember(name: 'Dzaky (Kamu)', initials: 'DZ', xp: 1240, progress: 0.72, isMe: true),
        StudyGroupMember(name: 'Diego', initials: 'DG', xp: 1190, progress: 0.68),
        StudyGroupMember(name: 'Aji', initials: 'AJ', xp: 980, progress: 0.56),
      ],
    ),
  ];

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

  Color get accentColor {
    switch (selectedAccentTheme) {
      case 'Emerald':
        return const Color(0xFF059669);
      case 'Violet':
        return const Color(0xFF7C3AED);
      case 'Amber':
        return const Color(0xFFD97706);
      default:
        return const Color(0xFF1D4ED8);
    }
  }

  Color get avatarFrameColor {
    switch (selectedAvatarFrame) {
      case 'Emas Juara':
        return const Color(0xFFF59E0B);
      case 'Neon Cobalt':
        return const Color(0xFF3B82F6);
      case 'Emerald Glow':
        return const Color(0xFF10B981);
      default:
        return Colors.white;
    }
  }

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
    if (!showOnLeaderboard) {
      score += 15;
    } else {
      score += 10;
    }
    return score.clamp(0, 100);
  }

  void addXp(int amount) {
    totalXp += amount;
    notifyListeners();
  }

  bool spendXp(int amount) {
    if (totalXp < amount) return false;
    totalXp -= amount;
    notifyListeners();
    return true;
  }

  bool claimQuest(String questId) {
    final idx = weeklyQuests.indexWhere((q) => q.id == questId);
    if (idx == -1) return false;
    final q = weeklyQuests[idx];
    if (!q.isCompleted || q.claimed) return false;
    q.claimed = true;
    totalXp += q.rewardXp;
    notifyListeners();
    return true;
  }

  void advanceQuest(String questId, {int by = 1}) {
    final idx = weeklyQuests.indexWhere((q) => q.id == questId);
    if (idx == -1) return;
    final q = weeklyQuests[idx];
    q.progress = (q.progress + by).clamp(0, q.target);
    notifyListeners();
  }

  bool buyStreakFreeze({int cost = 200}) {
    if (!spendXp(cost)) return false;
    streakFreezeCount += 1;
    notifyListeners();
    return true;
  }

  bool buyOrEquipTheme(String name, int cost) {
    if (unlockedThemes.contains(name)) {
      selectedAccentTheme = name;
      notifyListeners();
      return true;
    }
    if (!spendXp(cost)) return false;
    unlockedThemes.add(name);
    selectedAccentTheme = name;
    notifyListeners();
    return true;
  }

  bool buyOrEquipFrame(String name, int cost) {
    if (unlockedFrames.contains(name)) {
      selectedAvatarFrame = name;
      notifyListeners();
      return true;
    }
    if (!spendXp(cost)) return false;
    unlockedFrames.add(name);
    selectedAvatarFrame = name;
    notifyListeners();
    return true;
  }

  void setHomeWidgetEnabled(bool value) {
    homeWidgetEnabled = value;
    notifyListeners();
  }

  void toggleSubjectCompleted(String subject) {
    if (completedSubjects.contains(subject)) {
      completedSubjects.remove(subject);
    } else {
      completedSubjects.add(subject);
    }
    notifyListeners();
  }

  void saveParagraphNote(String key, String note) {
    final clean = note.trim();
    if (clean.isEmpty) {
      paragraphNotes.remove(key);
    } else {
      paragraphNotes[key] = clean;
    }
    notifyListeners();
  }

  void addStudyPlan(String day, String subject, String topic, String time) {
    studyPlans.putIfAbsent(day, () => []);
    studyPlans[day]!.add(
      StudyPlanItem(
        id: 'sp_${DateTime.now().millisecondsSinceEpoch}',
        subject: subject,
        topic: topic,
        time: time,
      ),
    );
    notifyListeners();
  }

  void toggleStudyPlan(String day, String id) {
    final list = studyPlans[day];
    if (list == null) return;
    final item = list.where((e) => e.id == id).firstOrNull;
    if (item != null) {
      item.done = !item.done;
      notifyListeners();
    }
  }

  void removeStudyPlan(String day, String id) {
    studyPlans[day]?.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  bool joinGroupByCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) return false;
    if (joinedGroups.any((g) => g.code.toUpperCase() == code)) return false;

    final presets = <String, StudyGroup>{
      'SCRYBL': StudyGroup(
        code: 'SCRYBL',
        name: 'Komunitas Belajar Scrybl',
        subject: 'Campuran • Semua Mapel',
        members: [
          StudyGroupMember(name: 'Rafi Pratama', initials: 'RP', xp: 1680, progress: 0.90),
          StudyGroupMember(name: 'Nadia Aulia', initials: 'NA', xp: 1510, progress: 0.82),
          StudyGroupMember(name: '$displayName (Kamu)', initials: initials, xp: totalXp, progress: 0.68, isMe: true),
        ],
      ),
      'IPA12': StudyGroup(
        code: 'IPA12',
        name: 'XII IPA 1 • Pejuang Ujian',
        subject: 'Matematika & Sains',
        members: [
          StudyGroupMember(name: 'Salsa Putri', initials: 'SP', xp: 1420, progress: 0.79),
          StudyGroupMember(name: '$displayName (Kamu)', initials: initials, xp: totalXp, progress: 0.65, isMe: true),
          StudyGroupMember(name: 'Bima Wijaya', initials: 'BW', xp: 940, progress: 0.50),
        ],
      ),
    };

    joinedGroups.add(
      presets[code] ??
          StudyGroup(
            code: code,
            name: 'Grup Belajar $code',
            subject: 'Belajar Bareng',
            members: [
              StudyGroupMember(name: '$displayName (Kamu)', initials: initials, xp: totalXp, progress: 0.60, isMe: true),
              StudyGroupMember(name: 'Teman Kelas', initials: 'TK', xp: 860, progress: 0.45),
            ],
          ),
    );
    notifyListeners();
    return true;
  }

  void createGroup(String name, String subject) {
    final code = 'SC${100 + joinedGroups.length * 37}';
    joinedGroups.insert(
      0,
      StudyGroup(
        code: code,
        name: name.trim(),
        subject: subject.trim().isEmpty ? 'Semua Mapel' : subject.trim(),
        members: [
          StudyGroupMember(name: '$displayName (Kamu)', initials: initials, xp: totalXp, progress: 0.70, isMe: true),
        ],
      ),
    );
    notifyListeners();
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
    totalXp = 1240;
    streakDays = 14;
    streakFreezeCount = 1;
    selectedAccentTheme = 'Cobalt';
    unlockedThemes = {'Cobalt'};
    selectedAvatarFrame = 'Polos';
    unlockedFrames = {'Polos'};
    homeWidgetEnabled = false;
    completedSubjects = {'Bahasa Indonesia'};
    paragraphNotes.clear();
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
