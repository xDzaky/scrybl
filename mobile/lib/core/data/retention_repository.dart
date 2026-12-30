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

/// Repository untuk Streak, Leaderboard, Focus Mode, Bookmark, & Notifikasi.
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

  Future<void> logFocusSession({
    required int durationMinutes,
    String? subject,
  }) async {
    await _api.post(
      '/focus-sessions',
      body: <String, dynamic>{
        'durationMinutes': durationMinutes,
        if (subject != null) 'subject': subject,
      },
    );
  }

  Future<void> markAllNotificationsRead() async {
    await _api.post('/notifications/read-all');
  }
}
