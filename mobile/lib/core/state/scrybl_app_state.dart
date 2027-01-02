import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/auth_repository.dart';
import '../data/extras_repository.dart';
import '../data/learning_repository.dart';
import '../data/scrybl_api_client.dart';
import '../services/home_widget_service.dart';
import '../services/scrybl_native_service.dart';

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

  Map<String, dynamic> toJson() => {
        'id': id,
        'subject': subject,
        'topic': topic,
        'time': time,
        'done': done,
      };

  static StudyPlanItem fromJson(Map<String, dynamic> json) => StudyPlanItem(
        id: json['id'] as String? ?? 'sp',
        subject: json['subject'] as String? ?? 'Matematika',
        topic: json['topic'] as String? ?? '',
        time: json['time'] as String? ?? '19:30',
        done: json['done'] as bool? ?? false,
      );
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

class LocalExamRecord {
  LocalExamRecord({
    required this.title,
    required this.date,
    required this.score,
    required this.duration,
    required this.weakTopic,
  });

  final String title;
  final String date;
  final int score;
  final String duration;
  final String weakTopic;

  Map<String, dynamic> toJson() => {
        'title': title,
        'date': date,
        'score': score,
        'duration': duration,
        'weakTopic': weakTopic,
      };

  factory LocalExamRecord.fromJson(Map<String, dynamic> json) => LocalExamRecord(
        title: json['title']?.toString() ?? 'Simulasi Ujian',
        date: json['date']?.toString() ?? '',
        score: (json['score'] as num?)?.toInt() ?? 0,
        duration: json['duration']?.toString() ?? '1 mnt',
        weakTopic: json['weakTopic']?.toString() ?? 'Tidak ada topik lemah',
      );
}

class LocalMistakeRecord {
  LocalMistakeRecord({
    required this.id,
    required this.subject,
    required this.chapter,
    required this.questionPreview,
    required this.userAnswer,
    required this.reviewLabel,
    required this.aruExplanation,
  });

  final String id;
  final String subject;
  final String chapter;
  final String questionPreview;
  final String userAnswer;
  final String reviewLabel;
  final String aruExplanation;

  Map<String, dynamic> toJson() => {
        'id': id,
        'subject': subject,
        'chapter': chapter,
        'questionPreview': questionPreview,
        'userAnswer': userAnswer,
        'reviewLabel': reviewLabel,
        'aruExplanation': aruExplanation,
      };

  factory LocalMistakeRecord.fromJson(Map<String, dynamic> json) => LocalMistakeRecord(
        id: json['id']?.toString() ?? '',
        subject: json['subject']?.toString() ?? 'Umum',
        chapter: json['chapter']?.toString() ?? 'Latihan Ujian',
        questionPreview: json['questionPreview']?.toString() ?? '',
        userAnswer: json['userAnswer']?.toString() ?? '-',
        reviewLabel: json['reviewLabel']?.toString() ?? 'Ulang hari ini',
        aruExplanation: json['aruExplanation']?.toString() ?? '',
      );
}

/// State sesi global frontend Scrybl dengan persistensi lokal (shared_preferences).
class ScryblAppState extends ChangeNotifier {
  ScryblAppState._();

  static final ScryblAppState instance = ScryblAppState._();

  // Navigasi tab aktif pada MainShell
  int mainTabIndex = 0;

  // Sesi Backend (JWT) — opsional agar mode demo/offline tetap aman
  String? userId;
  String role = 'student';
  bool isSyncing = false;
  String? lastSyncError;

  bool get isAuthenticated => ScryblApiClient.instance.hasToken;

  // Profil
  String displayName = 'Dzaky';
  String username = '@dzaky_scrybl';
  String email = 'dzaky@scrybl.app';
  String school = 'SMK Telkom • RPL';
  String phone = '0812-3456-7890';
  String studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';
  Uint8List? avatarBytes;
  List<String> favoriteSubjects = ['Matematika', 'Informatika'];

  // XP, Progres Harian, Streak, Toko & Kustomisasi
  int totalXp = 1240;
  int xpToday = 185;
  int dailyCompleted = 3;
  int dailyTarget = 5;
  int accuracyPercent = 86;
  int streakDays = 14;
  int streakFreezeCount = 1;
  String selectedAccentTheme = 'Cobalt';
  Set<String> unlockedThemes = {'Cobalt'};
  String selectedAvatarFrame = 'Polos';
  Set<String> unlockedFrames = {'Polos'};
  List<LocalExamRecord> localExamHistory = [];
  List<LocalMistakeRecord> localMistakes = [];

  // Progres bab yang sudah tuntas (index 0..4) per mapel
  Map<String, Set<int>> masteredNodesBySubject = {
    'Matematika': {0, 1},
    'Sains (Fisika & Kimia)': {0},
    'Bahasa Indonesia': {0, 1, 2, 3, 4},
    'Bahasa Inggris': {0},
    'Bahasa Jepang': {0},
    'Bahasa Arab': {0},
    'Bahasa Mandarin': {0},
    'Rekayasa Perangkat Lunak (RPL)': {0, 1},
    'Informatika': {0},
    'Ekonomi & Statistika': {0},
    'Seni & Desain': {0, 1},
    'Sejarah & Budaya': {0},
  };

  // Home Widget (opsional, bisa diaktifkan/dimatikan user)
  bool homeWidgetEnabled = false;

  // Izin akses galeri (persisted agar dialog izin muncul saat pertama kali dipakai di semua versi Android)
  bool galleryAccessGranted = false;

  void setGalleryAccessGranted(bool value) {
    galleryAccessGranted = value;
    _commit();
    _syncSettingsPatch({'galleryAccessGranted': value});
  }

  // Mapel yang sudah tuntas (untuk Sertifikat)
  Set<String> completedSubjects = {'Bahasa Indonesia'};

  // Catatan per paragraf (Inline Comment di Text Lesson)
  Map<String, String> paragraphNotes = {};

  // Materi terakhir dibuka & durasi belajar harian (YYYY-MM-DD -> menit)
  String lastOpenedSubject = 'Matematika';
  String lastOpenedTopic = 'Persamaan Kuadrat';
  Map<String, int> dailyStudyMinutes = {};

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

  // --- Persistence Helpers (shared_preferences) ---
  Future<void> loadFromDisk() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await ScryblApiClient.instance.loadToken();
      userId = prefs.getString('userId');
      role = prefs.getString('role') ?? role;
      displayName = prefs.getString('displayName') ?? displayName;
      username = prefs.getString('username') ?? username;
      email = prefs.getString('email') ?? email;
      school = prefs.getString('school') ?? school;
      phone = prefs.getString('phone') ?? phone;
      studyGoal = prefs.getString('studyGoal') ?? studyGoal;
      final avatarB64 = prefs.getString('avatarBytesB64');
      if (avatarB64 != null && avatarB64.isNotEmpty) {
        avatarBytes = base64Decode(avatarB64);
      }
      final favs = prefs.getStringList('favoriteSubjects');
      if (favs != null) favoriteSubjects = favs;

      totalXp = prefs.getInt('totalXp') ?? totalXp;
      xpToday = prefs.getInt('xpToday') ?? xpToday;
      dailyCompleted = prefs.getInt('dailyCompleted') ?? dailyCompleted;
      dailyTarget = prefs.getInt('dailyTarget') ?? dailyTarget;
      accuracyPercent = prefs.getInt('accuracyPercent') ?? accuracyPercent;
      streakDays = prefs.getInt('streakDays') ?? streakDays;
      streakFreezeCount = prefs.getInt('streakFreezeCount') ?? streakFreezeCount;
      selectedAccentTheme = prefs.getString('selectedAccentTheme') ?? selectedAccentTheme;
      final themes = prefs.getStringList('unlockedThemes');
      if (themes != null) unlockedThemes = themes.toSet();
      selectedAvatarFrame = prefs.getString('selectedAvatarFrame') ?? selectedAvatarFrame;
      final frames = prefs.getStringList('unlockedFrames');
      if (frames != null) unlockedFrames = frames.toSet();
      homeWidgetEnabled = prefs.getBool('homeWidgetEnabled') ?? homeWidgetEnabled;
      final completed = prefs.getStringList('completedSubjects');
      if (completed != null) completedSubjects = completed.toSet();

      dailyReminder = prefs.getBool('dailyReminder') ?? dailyReminder;
      reminderHour = prefs.getInt('reminderHour') ?? reminderHour;
      reminderMinute = prefs.getInt('reminderMinute') ?? reminderMinute;
      offlineWifiOnly = prefs.getBool('offlineWifiOnly') ?? offlineWifiOnly;
      soundEffects = prefs.getBool('soundEffects') ?? soundEffects;
      hapticFeedback = prefs.getBool('hapticFeedback') ?? hapticFeedback;
      autoPlayNext = prefs.getBool('autoPlayNext') ?? autoPlayNext;
      dataSaverMode = prefs.getBool('dataSaverMode') ?? dataSaverMode;
      cacheSizeMb = prefs.getDouble('cacheSizeMb') ?? cacheSizeMb;
      twoFactor = prefs.getBool('twoFactor') ?? twoFactor;
      loginAlerts = prefs.getBool('loginAlerts') ?? loginAlerts;
      showOnLeaderboard = prefs.getBool('showOnLeaderboard') ?? showOnLeaderboard;
      shareProgress = prefs.getBool('shareProgress') ?? shareProgress;
      selectedLanguage = prefs.getString('selectedLanguage') ?? selectedLanguage;
      galleryAccessGranted = prefs.getBool('galleryAccessGranted') ?? galleryAccessGranted;

      final notesRaw = prefs.getString('paragraphNotes');
      if (notesRaw != null && notesRaw.isNotEmpty) {
        final decoded = jsonDecode(notesRaw) as Map<String, dynamic>;
        paragraphNotes = decoded.map((k, v) => MapEntry(k, v.toString()));
      }

      final masteredRaw = prefs.getString('masteredNodesBySubject');
      if (masteredRaw != null && masteredRaw.isNotEmpty) {
        final decoded = jsonDecode(masteredRaw) as Map<String, dynamic>;
        decoded.forEach((k, v) {
          if (v is List) {
            masteredNodesBySubject[k] = v.map((e) => (e as num).toInt()).toSet();
          }
        });
      }

      final minsRaw = prefs.getString('dailyStudyMinutes');
      if (minsRaw != null && minsRaw.isNotEmpty) {
        final decoded = jsonDecode(minsRaw) as Map<String, dynamic>;
        dailyStudyMinutes = decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
      }
      lastOpenedSubject = prefs.getString('lastOpenedSubject') ?? lastOpenedSubject;
      lastOpenedTopic = prefs.getString('lastOpenedTopic') ?? lastOpenedTopic;

      final plansRaw = prefs.getString('studyPlans');
      if (plansRaw != null && plansRaw.isNotEmpty) {
        final decoded = jsonDecode(plansRaw) as Map<String, dynamic>;
        final loaded = <String, List<StudyPlanItem>>{};
        decoded.forEach((day, list) {
          if (list is List) {
            loaded[day] = list
                .map((e) => StudyPlanItem.fromJson(Map<String, dynamic>.from(e as Map)))
                .toList();
          }
        });
        studyPlans = loaded;
      }
      final examHistRaw = prefs.getString('scrybl_local_exam_history_v1');
      if (examHistRaw != null && examHistRaw.isNotEmpty) {
        final decoded = jsonDecode(examHistRaw) as List<dynamic>;
        localExamHistory = decoded
            .whereType<Map>()
            .map((e) => LocalExamRecord.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      final mistakesRaw = prefs.getString('scrybl_local_mistakes_v1');
      if (mistakesRaw != null && mistakesRaw.isNotEmpty) {
        final decoded = jsonDecode(mistakesRaw) as List<dynamic>;
        localMistakes = decoded
            .whereType<Map>()
            .map((e) => LocalMistakeRecord.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      notifyListeners();
      unawaited(HomeWidgetService.sync(this));
    } catch (_) {
      // Aman di lingkungan test tanpa plugin platform
    }
  }

  Future<void> _saveToDisk() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (userId != null && userId!.isNotEmpty) {
        await prefs.setString('userId', userId!);
      } else {
        await prefs.remove('userId');
      }
      await prefs.setString('role', role);
      await prefs.setString('displayName', displayName);
      await prefs.setString('username', username);
      await prefs.setString('email', email);
      await prefs.setString('school', school);
      await prefs.setString('phone', phone);
      await prefs.setString('studyGoal', studyGoal);
      if (avatarBytes != null) {
        await prefs.setString('avatarBytesB64', base64Encode(avatarBytes!));
      } else {
        await prefs.remove('avatarBytesB64');
      }
      await prefs.setStringList('favoriteSubjects', favoriteSubjects);

      await prefs.setInt('totalXp', totalXp);
      await prefs.setInt('xpToday', xpToday);
      await prefs.setInt('dailyCompleted', dailyCompleted);
      await prefs.setInt('dailyTarget', dailyTarget);
      await prefs.setInt('accuracyPercent', accuracyPercent);
      await prefs.setInt('streakDays', streakDays);
      await prefs.setInt('streakFreezeCount', streakFreezeCount);
      await prefs.setString('selectedAccentTheme', selectedAccentTheme);
      await prefs.setStringList('unlockedThemes', unlockedThemes.toList());
      await prefs.setString('selectedAvatarFrame', selectedAvatarFrame);
      await prefs.setStringList('unlockedFrames', unlockedFrames.toList());
      await prefs.setBool('homeWidgetEnabled', homeWidgetEnabled);
      await prefs.setStringList('completedSubjects', completedSubjects.toList());

      await prefs.setBool('dailyReminder', dailyReminder);
      await prefs.setInt('reminderHour', reminderHour);
      await prefs.setInt('reminderMinute', reminderMinute);
      await prefs.setBool('offlineWifiOnly', offlineWifiOnly);
      await prefs.setBool('soundEffects', soundEffects);
      await prefs.setBool('hapticFeedback', hapticFeedback);
      await prefs.setBool('autoPlayNext', autoPlayNext);
      await prefs.setBool('dataSaverMode', dataSaverMode);
      await prefs.setDouble('cacheSizeMb', cacheSizeMb);
      await prefs.setBool('twoFactor', twoFactor);
      await prefs.setBool('loginAlerts', loginAlerts);
      await prefs.setBool('showOnLeaderboard', showOnLeaderboard);
      await prefs.setBool('shareProgress', shareProgress);
      await prefs.setString('selectedLanguage', selectedLanguage);
      await prefs.setBool('galleryAccessGranted', galleryAccessGranted);

      await prefs.setString('paragraphNotes', jsonEncode(paragraphNotes));
      await prefs.setString(
        'masteredNodesBySubject',
        jsonEncode(masteredNodesBySubject.map((k, v) => MapEntry(k, v.toList()))),
      );
      await prefs.setString('dailyStudyMinutes', jsonEncode(dailyStudyMinutes));
      await prefs.setString('lastOpenedSubject', lastOpenedSubject);
      await prefs.setString('lastOpenedTopic', lastOpenedTopic);
      await prefs.setString(
        'studyPlans',
        jsonEncode(studyPlans.map((k, v) => MapEntry(k, v.map((e) => e.toJson()).toList()))),
      );
      await prefs.setString(
        'scrybl_local_exam_history_v1',
        jsonEncode(localExamHistory.map((e) => e.toJson()).toList()),
      );
      await prefs.setString(
        'scrybl_local_mistakes_v1',
        jsonEncode(localMistakes.map((e) => e.toJson()).toList()),
      );
    } catch (_) {
      // Abaikan bila platform storage belum tersedia
    }
  }

  void _commit() {
    notifyListeners();
    _saveToDisk();
    unawaited(HomeWidgetService.sync(this));
  }

  void setMainTabIndex(int index) {
    if (mainTabIndex == index) return;
    mainTabIndex = index;
    notifyListeners();
  }

  double subjectProgress(String subject, {int totalNodes = 5}) {
    final done = masteredNodesBySubject[subject]?.length ?? 0;
    return (done / totalNodes).clamp(0.0, 1.0);
  }

  bool isNodeMastered(String subject, int nodeIndex) {
    return masteredNodesBySubject[subject]?.contains(nodeIndex) ?? false;
  }

  /// Menyelesaikan 1 bab di Mastery Path -> tambah XP, naikkan progres harian,
  /// buka bab berikutnya, dan otomatis buka Sertifikat saat 5/5 bab tuntas.
  bool completeLessonNode(
    String subject,
    int nodeIndex, {
    int totalNodes = 5,
    String? remoteLessonId,
  }) {
    final set = masteredNodesBySubject.putIfAbsent(subject, () => <int>{});
    final isNew = set.add(nodeIndex);
    if (isNew) {
      totalXp += 50;
      xpToday += 50;
      dailyCompleted = (dailyCompleted + 1).clamp(0, dailyTarget);
      recordStudyMinutes(10, commit: false);
      if (subject.contains('Sains')) {
        advanceQuest('q1');
      }
    }
    var unlockedCert = false;
    if (set.length >= totalNodes && !completedSubjects.contains(subject)) {
      completedSubjects.add(subject);
      unlockedCert = true;
    }
    _commit();
    if (isAuthenticated && remoteLessonId != null && remoteLessonId.isNotEmpty) {
      unawaited(_safeCompleteLesson(remoteLessonId));
    }
    return unlockedCert;
  }

  String _dateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Menyimpan materi terakhir yang dibuka user agar kartu "Lanjutkan Materi" dinamis.
  void setLastOpenedLesson(String subject, String topic) {
    if (lastOpenedSubject == subject && lastOpenedTopic == topic) return;
    lastOpenedSubject = subject;
    lastOpenedTopic = topic;
    _commit();
  }

  /// Mencatat durasi belajar harian (menit) untuk grafik Learning Insights 7 hari terakhir.
  void recordStudyMinutes(int minutes, {bool commit = true}) {
    if (minutes <= 0) return;
    final key = _dateKey(DateTime.now());
    dailyStudyMinutes[key] = (dailyStudyMinutes[key] ?? 0) + minutes;
    if (commit) _commit();
  }

  /// Menyimpan hasil tryout Exam Simulator ke riwayat lokal persisten.
  void recordLocalExamResult({
    required String title,
    required int score,
    required int durationMinutes,
    required String weakTopic,
  }) {
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    localExamHistory.insert(
      0,
      LocalExamRecord(
        title: title,
        date: dateStr,
        score: score.clamp(0, 100),
        duration: '${durationMinutes < 1 ? 1 : durationMinutes} mnt',
        weakTopic: weakTopic.isEmpty ? 'Tidak ada topik lemah' : weakTopic,
      ),
    );
    if (localExamHistory.length > 30) {
      localExamHistory = localExamHistory.sublist(0, 30);
    }
    accuracyPercent = score.clamp(0, 100);
    _commit();
  }

  /// Menambahkan soal salah dari Exam Simulator ke Bank Salah lokal secara otomatis.
  void addLocalMistake({
    required String subject,
    required String chapter,
    required String questionPreview,
    required String userAnswer,
    required String correctAnswer,
  }) {
    final exists = localMistakes.any((m) => m.questionPreview == questionPreview);
    if (exists) return;
    localMistakes.insert(
      0,
      LocalMistakeRecord(
        id: 'lm_${DateTime.now().millisecondsSinceEpoch}_${localMistakes.length}',
        subject: subject,
        chapter: chapter,
        questionPreview: questionPreview,
        userAnswer: userAnswer,
        reviewLabel: 'Ulang hari ini',
        aruExplanation:
            'Di ujian $subject ($chapter), jawabanmu ($userAnswer) belum tepat. Jawaban yang benar adalah ($correctAnswer). Coba pahami konsep intinya lalu ulangi sekali lagi ya!',
      ),
    );
    if (localMistakes.length > 50) {
      localMistakes = localMistakes.sublist(0, 50);
    }
    _commit();
  }

  /// Mengembalikan daftar 7 hari terakhir (lama -> hari ini) berisi (label, menit, isToday).
  List<({String label, int minutes, bool isToday})> last7DaysMinutes() {
    const dayLabels = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (i) {
      final dt = today.subtract(Duration(days: 6 - i));
      final key = _dateKey(dt);
      return (
        label: dayLabels[dt.weekday - 1],
        minutes: dailyStudyMinutes[key] ?? 0,
        isToday: i == 6,
      );
    });
  }

  int get level => (totalXp ~/ 250) + 1;
  int get xpInCurrentLevel => totalXp % 250;
  double get levelProgress => (xpInCurrentLevel / 250).clamp(0.0, 1.0);

  Future<void> _safeCompleteLesson(String lessonId) async {
    try {
      final res = await LearningRepository.instance.completeLessonDetailed(lessonId);
      final prog = res['progression'];
      if (prog is Map) {
        if (prog['xpTotal'] is num) totalXp = (prog['xpTotal'] as num).toInt();
        if (prog['xpToday'] is num) xpToday = (prog['xpToday'] as num).toInt();
        if (prog['dailyCompleted'] is num) dailyCompleted = (prog['dailyCompleted'] as num).toInt();
        if (prog['streakDays'] is num) streakDays = (prog['streakDays'] as num).toInt();
        if (prog['accuracyPercent'] is num) accuracyPercent = (prog['accuracyPercent'] as num).toInt();
        _commit();
      }
    } catch (_) {
      // Progres tetap tersimpan secara lokal saat offline.
    }
  }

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
    xpToday += amount;
    _commit();
  }

  bool spendXp(int amount) {
    if (totalXp < amount) return false;
    totalXp -= amount;
    _commit();
    return true;
  }

  bool claimQuest(String questId) {
    final idx = weeklyQuests.indexWhere((q) => q.id == questId);
    if (idx == -1) return false;
    final q = weeklyQuests[idx];
    if (!q.isCompleted || q.claimed) return false;
    q.claimed = true;
    totalXp += q.rewardXp;
    xpToday += q.rewardXp;
    _commit();
    if (isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.claimQuest(questId)));
    }
    return true;
  }

  void advanceQuest(String questId, {int by = 1}) {
    final idx = weeklyQuests.indexWhere((q) => q.id == questId);
    if (idx == -1) return;
    final q = weeklyQuests[idx];
    q.progress = (q.progress + by).clamp(0, q.target);
    _commit();
    if (isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.advanceQuest(questId, delta: by)));
    }
  }

  bool buyStreakFreeze({int cost = 200, bool syncRemote = true}) {
    if (totalXp < cost) return false;
    totalXp -= cost;
    streakFreezeCount += 1;
    _commit();
    if (syncRemote && isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.purchaseShopItem('freeze')));
    }
    return true;
  }

  bool buyOrEquipTheme(String name, int cost, {bool syncRemote = true}) {
    if (unlockedThemes.contains(name)) {
      selectedAccentTheme = name;
      _commit();
      if (syncRemote && isAuthenticated) {
        unawaited(_safeCall(() => ExtrasRepository.instance.equipShopItem(accentTheme: name)));
      }
      return true;
    }
    if (totalXp < cost) return false;
    totalXp -= cost;
    unlockedThemes.add(name);
    selectedAccentTheme = name;
    _commit();
    if (syncRemote && isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.equipShopItem(accentTheme: name)));
    }
    return true;
  }

  bool buyOrEquipFrame(String name, int cost, {bool syncRemote = true}) {
    if (unlockedFrames.contains(name)) {
      selectedAvatarFrame = name;
      _commit();
      if (syncRemote && isAuthenticated) {
        unawaited(_safeCall(() => ExtrasRepository.instance.equipShopItem(avatarFrame: name)));
      }
      return true;
    }
    if (totalXp < cost) return false;
    totalXp -= cost;
    unlockedFrames.add(name);
    selectedAvatarFrame = name;
    _commit();
    if (syncRemote && isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.equipShopItem(avatarFrame: name)));
    }
    return true;
  }

  void setHomeWidgetEnabled(bool value) {
    homeWidgetEnabled = value;
    _commit();
    _syncSettingsPatch({'homeWidgetEnabled': value});
  }

  void toggleSubjectCompleted(String subject) {
    if (completedSubjects.contains(subject)) {
      completedSubjects.remove(subject);
    } else {
      completedSubjects.add(subject);
    }
    _commit();
  }

  void saveParagraphNote(String key, String note) {
    final clean = note.trim();
    if (clean.isEmpty) {
      paragraphNotes.remove(key);
    } else {
      paragraphNotes[key] = clean;
    }
    _commit();
    if (isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.saveNote(key, clean)));
    }
  }

  void addStudyPlan(String day, String subject, String topic, String time) {
    final item = StudyPlanItem(
      id: 'sp_${DateTime.now().millisecondsSinceEpoch}',
      subject: subject,
      topic: topic,
      time: time,
    );
    studyPlans.putIfAbsent(day, () => []);
    studyPlans[day]!.add(item);
    _commit();
    if (isAuthenticated) {
      unawaited(
        _safeCall(
          () => ExtrasRepository.instance.createStudyPlan(
            dayCode: day,
            subject: subject,
            topic: topic,
            time: time,
          ),
        ),
      );
    }
  }

  void toggleStudyPlan(String day, String id) {
    final list = studyPlans[day];
    if (list == null) return;
    final item = list.where((e) => e.id == id).firstOrNull;
    if (item != null) {
      item.done = !item.done;
      _commit();
      if (isAuthenticated) {
        unawaited(
          _safeCall(
            () => ExtrasRepository.instance.updateStudyPlan(id, done: item.done),
          ),
        );
      }
    }
  }

  void removeStudyPlan(String day, String id) {
    studyPlans[day]?.removeWhere((e) => e.id == id);
    _commit();
    if (isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.deleteStudyPlan(id)));
    }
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
    _commit();
    if (isAuthenticated) {
      unawaited(_safeCall(() => ExtrasRepository.instance.joinStudyGroup(code)));
    }
    return true;
  }

  void createGroup(String name, String subject) {
    final cleanName = name.trim();
    final cleanSubject = subject.trim().isEmpty ? 'Semua Mapel' : subject.trim();
    final code = 'SC${100 + joinedGroups.length * 37}';
    joinedGroups.insert(
      0,
      StudyGroup(
        code: code,
        name: cleanName,
        subject: cleanSubject,
        members: [
          StudyGroupMember(name: '$displayName (Kamu)', initials: initials, xp: totalXp, progress: 0.70, isMe: true),
        ],
      ),
    );
    _commit();
    if (isAuthenticated) {
      unawaited(
        _safeCall(
          () => ExtrasRepository.instance.createStudyGroup(
            name: cleanName,
            subject: cleanSubject,
          ),
        ),
      );
    }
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
    _commit();
    if (isAuthenticated) {
      unawaited(_safeUpdateMe({
        'displayName': displayName,
        'studyGoal': studyGoal,
        'username': username,
        'school': school,
        'phone': phone,
        'favoriteSubjects': favoriteSubjects,
      }));
    }
  }

  void setAvatarBytes(Uint8List? bytes) {
    avatarBytes = bytes;
    _commit();
  }

  void setDailyReminder(bool value) {
    dailyReminder = value;
    _commit();
    _syncSettingsPatch({'dailyReminder': value});
    if (value) {
      unawaited(ScryblNativeService.scheduleDailyReminder(hour: reminderHour, minute: reminderMinute));
    } else {
      unawaited(ScryblNativeService.cancelDailyReminder());
    }
  }

  void setReminderTime(int hour, int minute) {
    reminderHour = hour;
    reminderMinute = minute;
    _commit();
    _syncSettingsPatch({'reminderHour': hour, 'reminderMinute': minute});
    if (dailyReminder) {
      unawaited(ScryblNativeService.scheduleDailyReminder(hour: hour, minute: minute));
    }
  }

  void setOfflineWifiOnly(bool value) {
    offlineWifiOnly = value;
    _commit();
    _syncSettingsPatch({'offlineWifiOnly': value});
  }

  void setSoundEffects(bool value) {
    soundEffects = value;
    _commit();
    _syncSettingsPatch({'soundEffects': value});
  }

  void setHapticFeedback(bool value) {
    hapticFeedback = value;
    _commit();
    _syncSettingsPatch({'hapticFeedback': value});
  }

  void setAutoPlayNext(bool value) {
    autoPlayNext = value;
    _commit();
    _syncSettingsPatch({'autoPlayNext': value});
  }

  void setDataSaverMode(bool value) {
    dataSaverMode = value;
    _commit();
    _syncSettingsPatch({'dataSaverMode': value});
  }

  void clearCache() {
    cacheSizeMb = 0.0;
    _commit();
  }

  void setTwoFactor(bool value) {
    twoFactor = value;
    _commit();
    _syncSettingsPatch({'twoFactor': value});
  }

  void setLoginAlerts(bool value) {
    loginAlerts = value;
    _commit();
    _syncSettingsPatch({'loginAlerts': value});
  }

  void setShowOnLeaderboard(bool value) {
    showOnLeaderboard = value;
    _commit();
    _syncSettingsPatch({'showOnLeaderboard': value});
  }

  void setShareProgress(bool value) {
    shareProgress = value;
    _commit();
    _syncSettingsPatch({'shareProgress': value});
  }

  void removeSession(String id) {
    activeSessions.removeWhere((s) => s.id == id && !s.isCurrent);
    _commit();
  }

  void setUnreadNotifications(int count) {
    unreadNotifications = count < 0 ? 0 : count;
    _commit();
  }

  void setLanguage(String language) {
    selectedLanguage = language;
    _commit();
    _syncSettingsPatch({'selectedLanguage': language});
  }

  // --- Backend Sync Helpers (aman offline / gagal jaringan) ---
  void applyAuthUser(Map<String, dynamic> user) {
    userId = user['id']?.toString() ?? userId;
    email = user['email']?.toString() ?? email;
    final name = user['displayName']?.toString();
    if (name != null && name.isNotEmpty) displayName = name;
    final goal = user['studyGoal']?.toString();
    if (goal != null && goal.isNotEmpty) studyGoal = goal;
    role = user['role']?.toString() ?? role;
    if (user['xpTotal'] is num) totalXp = (user['xpTotal'] as num).toInt();
    if (user['streakDays'] is num) streakDays = (user['streakDays'] as num).toInt();
    _commit();
  }

  void applySettingsMap(Map<String, dynamic> s) {
    if (s['dailyReminder'] is bool) dailyReminder = s['dailyReminder'] as bool;
    if (s['reminderHour'] is num) reminderHour = (s['reminderHour'] as num).toInt();
    if (s['reminderMinute'] is num) reminderMinute = (s['reminderMinute'] as num).toInt();
    if (s['offlineWifiOnly'] is bool) offlineWifiOnly = s['offlineWifiOnly'] as bool;
    if (s['soundEffects'] is bool) soundEffects = s['soundEffects'] as bool;
    if (s['hapticFeedback'] is bool) hapticFeedback = s['hapticFeedback'] as bool;
    if (s['autoPlayNext'] is bool) autoPlayNext = s['autoPlayNext'] as bool;
    if (s['dataSaverMode'] is bool) dataSaverMode = s['dataSaverMode'] as bool;
    if (s['twoFactor'] is bool) twoFactor = s['twoFactor'] as bool;
    if (s['loginAlerts'] is bool) loginAlerts = s['loginAlerts'] as bool;
    if (s['showOnLeaderboard'] is bool) showOnLeaderboard = s['showOnLeaderboard'] as bool;
    if (s['shareProgress'] is bool) shareProgress = s['shareProgress'] as bool;
    if (s['homeWidgetEnabled'] is bool) homeWidgetEnabled = s['homeWidgetEnabled'] as bool;
    if (s['galleryAccessGranted'] is bool) galleryAccessGranted = s['galleryAccessGranted'] as bool;
    if (s['selectedLanguage'] is String && (s['selectedLanguage'] as String).isNotEmpty) {
      selectedLanguage = s['selectedLanguage'] as String;
    }
  }

  void applyProfileMap(Map<String, dynamic> p) {
    userId = p['id']?.toString() ?? userId;
    if (p['email'] is String && (p['email'] as String).isNotEmpty) email = p['email'] as String;
    if (p['displayName'] is String && (p['displayName'] as String).isNotEmpty) {
      displayName = p['displayName'] as String;
    }
    if (p['username'] is String) username = p['username'] as String;
    if (p['school'] is String) school = p['school'] as String;
    if (p['phone'] is String) phone = p['phone'] as String;
    if (p['studyGoal'] is String && (p['studyGoal'] as String).isNotEmpty) {
      studyGoal = p['studyGoal'] as String;
    }
    if (p['favoriteSubjects'] is List) {
      favoriteSubjects = (p['favoriteSubjects'] as List).map((e) => e.toString()).toList();
    }
    final xpVal = p['totalXp'] ?? p['xpTotal'];
    if (xpVal is num) totalXp = xpVal.toInt();
    if (p['xpToday'] is num) xpToday = (p['xpToday'] as num).toInt();
    if (p['dailyCompleted'] is num) dailyCompleted = (p['dailyCompleted'] as num).toInt();
    if (p['dailyTarget'] is num) dailyTarget = (p['dailyTarget'] as num).toInt();
    if (p['accuracyPercent'] is num) accuracyPercent = (p['accuracyPercent'] as num).toInt();
    if (p['streakDays'] is num) streakDays = (p['streakDays'] as num).toInt();
    if (p['streakFreezeCount'] is num) streakFreezeCount = (p['streakFreezeCount'] as num).toInt();
    if (p['selectedAccentTheme'] is String && (p['selectedAccentTheme'] as String).isNotEmpty) {
      selectedAccentTheme = p['selectedAccentTheme'] as String;
    }
    if (p['unlockedThemes'] is List) {
      unlockedThemes = (p['unlockedThemes'] as List).map((e) => e.toString()).toSet();
    }
    if (p['selectedAvatarFrame'] is String && (p['selectedAvatarFrame'] as String).isNotEmpty) {
      selectedAvatarFrame = p['selectedAvatarFrame'] as String;
    }
    if (p['unlockedFrames'] is List) {
      unlockedFrames = (p['unlockedFrames'] as List).map((e) => e.toString()).toSet();
    }
    if (p['completedSubjects'] is List) {
      completedSubjects = (p['completedSubjects'] as List).map((e) => e.toString()).toSet();
    }
    if (p['unreadNotifications'] is num) {
      unreadNotifications = (p['unreadNotifications'] as num).toInt();
    }
  }

  void applySyncState(Map<String, dynamic> data) {
    if (data['profile'] is Map) {
      applyProfileMap(Map<String, dynamic>.from(data['profile'] as Map));
    }
    if (data['settings'] is Map) {
      applySettingsMap(Map<String, dynamic>.from(data['settings'] as Map));
    }
    if (data['paragraphNotes'] is Map) {
      final raw = data['paragraphNotes'] as Map;
      paragraphNotes = raw.map((k, v) => MapEntry(k.toString(), v.toString()));
    }
    if (data['studyPlans'] is List) {
      final grouped = <String, List<StudyPlanItem>>{};
      for (final raw in data['studyPlans'] as List) {
        if (raw is Map) {
          final m = Map<String, dynamic>.from(raw);
          final day = m['dayCode']?.toString() ?? 'Sen';
          grouped.putIfAbsent(day, () => []).add(StudyPlanItem.fromJson(m));
        }
      }
      studyPlans = grouped;
    }
    if (data['weeklyQuests'] is List) {
      final quests = <WeeklyQuestItem>[];
      for (final raw in data['weeklyQuests'] as List) {
        if (raw is Map) {
          final m = Map<String, dynamic>.from(raw);
          quests.add(
            WeeklyQuestItem(
              id: m['id']?.toString() ?? 'q',
              title: m['title']?.toString() ?? '',
              subtitle: m['subtitle']?.toString() ?? '',
              progress: (m['progress'] is num) ? (m['progress'] as num).toInt() : 0,
              target: (m['target'] is num) ? (m['target'] as num).toInt() : 1,
              rewardXp: (m['rewardXp'] is num) ? (m['rewardXp'] as num).toInt() : 50,
              claimed: m['claimed'] == true,
            ),
          );
        }
      }
      weeklyQuests = quests;
    }
    _commit();
  }

  Future<bool> syncFromBackend() async {
    if (!isAuthenticated || isSyncing) return false;
    isSyncing = true;
    lastSyncError = null;
    notifyListeners();
    try {
      final syncData = await AuthRepository.instance.fetchSyncState();
      applySyncState(syncData);
      return true;
    } on ScryblApiException catch (e) {
      if (e.statusCode == 401) {
        await logout();
        lastSyncError = 'Sesi login berakhir. Silakan masuk kembali.';
        return false;
      }
      try {
        final me = await AuthRepository.instance.fetchMe();
        applyProfileMap(me);
        if (me['settings'] is Map) {
          applySettingsMap(Map<String, dynamic>.from(me['settings'] as Map));
        }
        _commit();
        return true;
      } catch (meErr) {
        lastSyncError = meErr.toString();
        return false;
      }
    } catch (e) {
      lastSyncError = e.toString();
      return false;
    } finally {
      isSyncing = false;
      notifyListeners();
    }
  }

  void _syncSettingsPatch(Map<String, dynamic> patch) {
    if (!isAuthenticated) return;
    AuthRepository.instance.updateSettings(patch).catchError((_) {});
  }

  Future<void> _safeUpdateMe(Map<String, dynamic> patch) async {
    try {
      await AuthRepository.instance.updateMe(patch);
    } catch (_) {
      // Tetap tersimpan secara lokal saat offline.
    }
  }

  Future<void> _safeCall(Future<dynamic> Function() action) async {
    try {
      await action();
    } catch (_) {
      // Tetap aman di mode offline/guest tanpa mengganggu UX.
    }
  }

  /// Membersihkan seluruh state lokal/demo sebelum menerapkan sesi akun real baru
  /// agar pengguna yang baru mendaftar atau login tidak mewarisi progres demo.
  void resetForAuthenticatedSession() {
    mainTabIndex = 0;
    role = 'student';
    username = '';
    school = '';
    phone = '';
    studyGoal = 'Belum diatur';
    avatarBytes = null;
    favoriteSubjects = [];
    totalXp = 0;
    xpToday = 0;
    dailyCompleted = 0;
    dailyTarget = 5;
    accuracyPercent = 0;
    streakDays = 0;
    streakFreezeCount = 0;
    selectedAccentTheme = 'Cobalt';
    unlockedThemes = {'Cobalt'};
    selectedAvatarFrame = 'Polos';
    unlockedFrames = {'Polos'};
    masteredNodesBySubject = {};
    completedSubjects = {};
    paragraphNotes = {};
    dailyStudyMinutes = {};
    lastOpenedSubject = 'Matematika';
    lastOpenedTopic = 'Persamaan Kuadrat';
    unreadNotifications = 0;
    weeklyQuests = [];
    studyPlans = {};
    joinedGroups = [];
    offlinePacks = [];
    cacheSizeMb = 0.0;
    activeSessions = [
      ActiveDeviceSession(
        id: 'curr',
        deviceName: 'Perangkat Ini',
        location: 'Lokasi saat ini',
        lastActive: 'Aktif sekarang',
        isCurrent: true,
      ),
    ];
    _commit();
  }

  Future<void> logout() async {
    userId = null;
    role = 'student';
    mainTabIndex = 0;
    await AuthRepository.instance.logout();
    resetDemo();
  }

  void removeOfflinePack(String id) {
    offlinePacks.removeWhere((p) => p.id == id);
    _commit();
  }

  void clearOfflinePacks() {
    offlinePacks.clear();
    _commit();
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
    _commit();
  }

  void resetDemo() {
    mainTabIndex = 0;
    displayName = 'Dzaky';
    username = '@dzaky_scrybl';
    email = 'dzaky@scrybl.app';
    school = 'SMK Telkom • RPL';
    phone = '0812-3456-7890';
    studyGoal = 'Siap Ujian Matematika & Sains (30 mnt/hari)';
    avatarBytes = null;
    favoriteSubjects = ['Matematika', 'Informatika'];
    totalXp = 1240;
    xpToday = 185;
    dailyCompleted = 3;
    dailyTarget = 5;
    accuracyPercent = 86;
    streakDays = 14;
    streakFreezeCount = 1;
    selectedAccentTheme = 'Cobalt';
    unlockedThemes = {'Cobalt'};
    selectedAvatarFrame = 'Polos';
    unlockedFrames = {'Polos'};
    homeWidgetEnabled = false;
    completedSubjects = {'Bahasa Indonesia'};
    paragraphNotes.clear();
    localExamHistory.clear();
    localMistakes.clear();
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
    masteredNodesBySubject = {
      'Matematika': {0, 1},
      'Sains (Fisika & Kimia)': {0},
      'Bahasa Indonesia': {0, 1, 2, 3, 4},
      'Bahasa Inggris': {0},
      'Bahasa Jepang': {0},
      'Bahasa Arab': {0},
      'Bahasa Mandarin': {0},
      'Rekayasa Perangkat Lunak (RPL)': {0, 1},
      'Informatika': {0},
      'Ekonomi & Statistika': {0},
      'Seni & Desain': {0, 1},
      'Sejarah & Budaya': {0},
    };
    restoreDemoPacks();
    _commit();
  }
}
