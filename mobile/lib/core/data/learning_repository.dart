import 'scrybl_api_client.dart';

class RemoteCourse {
  const RemoteCourse({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.aruPose,
    required this.totalLessons,
    required this.completedLessons,
    required this.progress,
  });

  final String id;
  final String title;
  final String subtitle;
  final String aruPose;
  final int totalLessons;
  final int completedLessons;
  final double progress;

  static RemoteCourse fromJson(Map<String, dynamic> j) => RemoteCourse(
        id: j['id']?.toString() ?? '',
        title: j['title']?.toString() ?? '',
        subtitle: j['subtitle']?.toString() ?? '',
        aruPose: j['aruPose']?.toString() ?? 'defaultPose',
        totalLessons: (j['totalLessons'] is num)
            ? (j['totalLessons'] as num).toInt()
            : 0,
        completedLessons: (j['completedLessons'] is num)
            ? (j['completedLessons'] as num).toInt()
            : 0,
        progress: (j['progress'] is num)
            ? (j['progress'] as num).toDouble().clamp(0.0, 1.0)
            : 0.0,
      );
}

class RemotePathNode {
  const RemotePathNode({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.isVideoLesson,
    required this.xpReward,
    this.imageUrl = '',
    this.levelGroup = '',
    this.chapterName = '',
  });

  final String id;
  final String title;
  final String subtitle;
  final String status; // 'mastered' | 'reviewNeeded' | 'active' | 'locked'
  final bool isVideoLesson;
  final int xpReward;
  final String imageUrl;
  final String levelGroup;
  final String chapterName;

  static RemotePathNode fromJson(Map<String, dynamic> j) => RemotePathNode(
        id: j['id']?.toString() ?? '',
        title: j['title']?.toString() ?? '',
        subtitle: j['subtitle']?.toString() ?? '',
        status: j['status']?.toString() ?? 'locked',
        isVideoLesson: j['isVideoLesson'] == true,
        xpReward:
            (j['xpReward'] is num) ? (j['xpReward'] as num).toInt() : 50,
        imageUrl: j['imageUrl']?.toString() ?? '',
        levelGroup: j['levelGroup']?.toString() ?? '',
        chapterName: j['chapterName']?.toString() ?? '',
      );
}

class RemoteLessonDetail {
  const RemoteLessonDetail({
    required this.id,
    required this.courseId,
    required this.courseTitle,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.daziEnabled,
    required this.bodyMarkdown,
    required this.formula,
    required this.highlightText,
    required this.tapExplainAnalogy,
    required this.daziHint,
    required this.videoUrl,
    required this.xpReward,
    this.imageUrl = '',
    this.levelGroup = '',
    this.chapterName = '',
  });

  final String id;
  final String courseId;
  final String courseTitle;
  final String title;
  final String subtitle;
  final String type; // 'text' | 'video'
  final bool daziEnabled;
  final String bodyMarkdown;
  final String formula;
  final String highlightText;
  final String tapExplainAnalogy;
  final String daziHint;
  final String videoUrl;
  final int xpReward;
  final String imageUrl;
  final String levelGroup;
  final String chapterName;

  static RemoteLessonDetail fromJson(Map<String, dynamic> j) =>
      RemoteLessonDetail(
        id: j['id']?.toString() ?? '',
        courseId: j['courseId']?.toString() ?? '',
        courseTitle: j['courseTitle']?.toString() ?? '',
        title: j['title']?.toString() ?? '',
        subtitle: j['subtitle']?.toString() ?? '',
        type: j['type']?.toString() ?? 'text',
        daziEnabled: j['aruEnabled'] != false,
        bodyMarkdown: j['bodyMarkdown']?.toString() ?? '',
        formula: j['formula']?.toString() ?? '',
        highlightText: j['highlightText']?.toString() ?? '',
        tapExplainAnalogy: j['tapExplainAnalogy']?.toString() ?? '',
        daziHint: j['aruHint']?.toString() ?? '',
        videoUrl: j['videoUrl']?.toString() ?? '',
        xpReward:
            (j['xpReward'] is num) ? (j['xpReward'] as num).toInt() : 50,
        imageUrl: j['imageUrl']?.toString() ?? '',
        levelGroup: j['levelGroup']?.toString() ?? '',
        chapterName: j['chapterName']?.toString() ?? '',
      );
}

class FeynmanCheckResult {
  const FeynmanCheckResult({
    required this.score,
    required this.passed,
    required this.feedback,
  });

  final int score;
  final bool passed;
  final String feedback;

  static FeynmanCheckResult fromJson(Map<String, dynamic> j) =>
      FeynmanCheckResult(
        score: (j['score'] is num) ? (j['score'] as num).toInt() : 70,
        passed: j['passed'] == true,
        feedback: j['feedback']?.toString() ??
            'Konsep inti sudah cukup baik! Teruskan latihanmu ya.',
      );
}

/// Repository kurikulum 12 mapel, Mastery Path, materi, Feynman check & AI Dazi.
/// Semua method melempar [ScryblApiException] jika gagal agar UI bisa fallback ke data lokal dengan aman.
class LearningRepository {
  LearningRepository._();

  static final LearningRepository instance = LearningRepository._();

  final ScryblApiClient _api = ScryblApiClient.instance;

  List<RemoteCourse>? _cachedCourses;

  Future<List<RemoteCourse>> fetchCourses({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedCourses != null && _cachedCourses!.isNotEmpty) {
      return _cachedCourses!;
    }
    final res = await _api.get('/courses');
    final raw = res['courses'];
    final list = <RemoteCourse>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          list.add(RemoteCourse.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    if (list.isNotEmpty) {
      _cachedCourses = list;
    }
    return list;
  }

  /// Mencocokkan nama mapel di frontend ke `course.id` di backend D1.
  Future<RemoteCourse?> findCourseByTitle(String subjectTitle) async {
    final courses = await fetchCourses();
    final target = subjectTitle.trim().toLowerCase();
    for (final c in courses) {
      if (c.title.trim().toLowerCase() == target) return c;
    }
    for (final c in courses) {
      final ct = c.title.trim().toLowerCase();
      if (target.contains(ct) || ct.contains(target)) return c;
    }
    if (target.contains('rpl') || target.contains('rekayasa perangkat')) {
      for (final c in courses) {
        if (c.title.toLowerCase().contains('rpl')) return c;
      }
    }
    if (target.contains('sains') ||
        target.contains('fisika') ||
        target.contains('kimia')) {
      for (final c in courses) {
        if (c.title.toLowerCase().contains('sains')) return c;
      }
    }
    return null;
  }

  Future<List<RemotePathNode>> fetchMasteryPath(String courseId) async {
    final res = await _api.get('/courses/$courseId/mastery-path');
    final raw = res['nodes'];
    final nodes = <RemotePathNode>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          nodes.add(RemotePathNode.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return nodes;
  }

  Future<RemoteLessonDetail> fetchLesson(String lessonId) async {
    final res = await _api.get('/lessons/$lessonId', auth: false);
    return RemoteLessonDetail.fromJson(res);
  }

  Future<int> completeLesson(String lessonId) async {
    final res = await _api.post('/lessons/$lessonId/complete');
    return (res['xpEarned'] is num) ? (res['xpEarned'] as num).toInt() : 50;
  }

  Future<Map<String, dynamic>> completeLessonDetailed(String lessonId) async {
    return _api.post('/lessons/$lessonId/complete');
  }

  Future<FeynmanCheckResult> submitFeynmanCheck(
    String lessonId,
    String explanation,
  ) async {
    final res = await _api.post(
      '/lessons/$lessonId/feynman-check',
      body: {'explanation': explanation.trim()},
    );
    return FeynmanCheckResult.fromJson(res);
  }

  Future<String> sendAiChat({
    required String message,
    String? subject,
    List<Map<String, String>> history = const [],
  }) async {
    final body = <String, dynamic>{
      'message': message.trim(),
      if (subject != null && subject.trim().isNotEmpty)
        'subject': subject.trim(),
      if (history.isNotEmpty) 'history': history,
    };
    final res = await _api.post('/ai/chat', body: body);
    final reply = res['reply']?.toString().trim() ?? '';
    if (reply.isEmpty) {
      throw const ScryblApiException(
        'Balasan dari AI Dazi kosong.',
        statusCode: 500,
      );
    }
    return reply;
  }
}
