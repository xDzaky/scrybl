import 'scrybl_api_client.dart';

class RemoteStreakStatus {
  const RemoteStreakStatus({
    required this.streakDays,
    required this.freezeRemaining,
    required this.isProtected,
    required this.recoveryProgress,
    required this.recoveryTarget,
  });

  final int streakDays;
  final int freezeRemaining;
  final bool isProtected;
  final int recoveryProgress;
  final int recoveryTarget;

  static RemoteStreakStatus fromJson(Map<String, dynamic> json) {
    final recovery = json['recoveryMission'];
    final recMap = recovery is Map
        ? Map<String, dynamic>.from(recovery)
        : const <String, dynamic>{};
    return RemoteStreakStatus(
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      freezeRemaining: (json['freezeRemaining'] as num?)?.toInt() ?? 0,
      isProtected: json['isProtected'] == true,
      recoveryProgress: (recMap['progress'] as num?)?.toInt() ?? 0,
      recoveryTarget: (recMap['target'] as num?)?.toInt() ?? 3,
    );
  }
}

class RemoteLeaderboardEntry {
  const RemoteLeaderboardEntry({
    required this.rank,
    required this.userId,
    required this.name,
    required this.initials,
    required this.xp,
    required this.streak,
  });

  final int rank;
  final String userId;
  final String name;
  final String initials;
  final int xp;
  final int streak;

  static RemoteLeaderboardEntry fromJson(Map<String, dynamic> json) {
    return RemoteLeaderboardEntry(
      rank: (json['rank'] as num?)?.toInt() ?? 0,
      userId: json['userId']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Pelajar',
      initials: json['initials']?.toString() ?? 'PL',
      xp: (json['xp'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
    );
  }
}

class RemoteLeaderboardResponse {
  const RemoteLeaderboardResponse({
    required this.period,
    required this.league,
    required this.ranks,
  });

  final String period;
  final String league;
  final List<RemoteLeaderboardEntry> ranks;

  static RemoteLeaderboardResponse fromJson(Map<String, dynamic> json) {
    final raw = json['ranks'];
    final ranks = raw is List
        ? raw
            .whereType<Map>()
            .map((e) => RemoteLeaderboardEntry.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <RemoteLeaderboardEntry>[];
    return RemoteLeaderboardResponse(
      period: json['period']?.toString() ?? 'weekly',
      league: json['league']?.toString() ?? 'Liga Cobalt',
      ranks: ranks,
    );
  }
}

class RemoteNotificationItem {
  const RemoteNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String body;
  final String type;
  final bool isRead;
  final String createdAt;

  static RemoteNotificationItem fromJson(Map<String, dynamic> json) {
    return RemoteNotificationItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      type: json['type']?.toString() ?? 'info',
      isRead: json['isRead'] == true,
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }
}

class RemoteBookmarkItem {
  const RemoteBookmarkItem({
    required this.id,
    required this.category,
    required this.subject,
    required this.title,
    required this.preview,
    required this.aruPose,
  });

  final String id;
  final String category;
  final String subject;
  final String title;
  final String preview;
  final String aruPose;

  static RemoteBookmarkItem fromJson(Map<String, dynamic> json) {
    return RemoteBookmarkItem(
      id: json['id']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Materi Teks',
      subject: json['subject']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      preview: json['preview']?.toString() ?? '',
      aruPose: json['aruPose']?.toString() ?? 'defaultPose',
    );
  }
}

class RemoteChallengeItem {
  const RemoteChallengeItem({
    required this.id,
    required this.opponentName,
    required this.opponentInitials,
    required this.topic,
    required this.questionCount,
    required this.challengerScore,
    required this.opponentScore,
    required this.status,
    required this.xpReward,
  });

  final String id;
  final String opponentName;
  final String opponentInitials;
  final String topic;
  final int questionCount;
  final int challengerScore;
  final int opponentScore;
  final String status;
  final int xpReward;

  static RemoteChallengeItem fromJson(Map<String, dynamic> json) {
    return RemoteChallengeItem(
      id: json['id']?.toString() ?? '',
      opponentName: json['opponentName']?.toString() ?? 'Rafi',
      opponentInitials: json['opponentInitials']?.toString() ?? 'RF',
      topic: json['topic']?.toString() ?? 'Fungsi Kuadrat',
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 5,
      challengerScore: (json['challengerScore'] as num?)?.toInt() ?? 0,
      opponentScore: (json['opponentScore'] as num?)?.toInt() ?? 0,
      status: json['status']?.toString() ?? 'active',
      xpReward: (json['xpReward'] as num?)?.toInt() ?? 40,
    );
  }
}

/// Repository untuk Streak, Leaderboard, Focus Mode, Study Buddy, Bookmark, & Notifikasi.
class RetentionRepository {
  RetentionRepository._();

  static final RetentionRepository instance = RetentionRepository._();
  final ScryblApiClient _api = ScryblApiClient.instance;

  Future<RemoteStreakStatus> getStreak() async {
    final res = await _api.get('/streak');
    return RemoteStreakStatus.fromJson(res);
  }

  Future<Map<String, dynamic>> activateStreakFreeze() {
    return _api.post('/streak/freeze');
  }

  Future<Map<String, dynamic>> submitRecoveryProgress({
    int completedQuestions = 1,
  }) {
    return _api.post(
      '/streak/recovery',
      body: <String, dynamic>{'completedQuestions': completedQuestions},
    );
  }

  Future<RemoteLeaderboardResponse> getLeaderboard({
    String period = 'weekly',
  }) async {
    final res = await _api.get(
      '/leaderboard',
      query: <String, String>{'period': period},
      auth: false,
    );
    return RemoteLeaderboardResponse.fromJson(res);
  }

  Future<Map<String, dynamic>> logFocusSession({
    required int durationMinutes,
    int breakMinutes = 5,
    String? topic,
    bool completed = true,
  }) {
    return _api.post(
      '/focus-sessions',
      body: <String, dynamic>{
        'durationMinutes': durationMinutes,
        'breakMinutes': breakMinutes,
        if (topic != null) 'topic': topic,
        'completed': completed,
      },
    );
  }

  Future<List<RemoteChallengeItem>> getStudyBuddyChallenges() async {
    final res = await _api.get('/study-buddy/challenges');
    final raw = res['challenges'];
    if (raw is! List) return const <RemoteChallengeItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteChallengeItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<Map<String, dynamic>> createStudyBuddyChallenge({
    required String opponentName,
    required String topic,
    int questionCount = 5,
  }) {
    return _api.post(
      '/study-buddy/challenges',
      body: <String, dynamic>{
        'opponentName': opponentName,
        'topic': topic,
        'questionCount': questionCount,
      },
    );
  }

  Future<List<RemoteBookmarkItem>> getBookmarks({String? category}) async {
    final query = <String, String>{};
    if (category != null && category.isNotEmpty && category != 'Semua') {
      query['category'] = category;
    }
    final res = await _api.get('/bookmarks', query: query);
    final raw = res['bookmarks'];
    if (raw is! List) return const <RemoteBookmarkItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteBookmarkItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<String> createBookmark({
    required String subject,
    required String title,
    String? lessonId,
    String category = 'Materi Teks',
    String preview = '',
    String aruPose = 'defaultPose',
  }) async {
    final body = <String, dynamic>{
      'subject': subject,
      'title': title,
      'category': category,
      'preview': preview,
      'aruPose': aruPose,
    };
    if (lessonId != null && lessonId.isNotEmpty) {
      body['lessonId'] = lessonId;
    }
    final res = await _api.post('/bookmarks', body: body);
    return res['id']?.toString() ?? '';
  }

  Future<void> deleteBookmark(String id) async {
    await _api.delete('/bookmarks/$id');
  }

  Future<List<RemoteNotificationItem>> getNotifications() async {
    final res = await _api.get('/notifications');
    final raw = res['notifications'];
    if (raw is! List) return const <RemoteNotificationItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteNotificationItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> markNotificationRead(String id) async {
    if (id.isEmpty) return;
    await _api.post('/notifications/$id/read');
  }

  Future<void> markAllNotificationsRead() async {
    await _api.post('/notifications/read-all');
  }
}
