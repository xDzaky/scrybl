import 'scrybl_api_client.dart';

class RemoteExamSummary {
  const RemoteExamSummary({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.questionCount,
  });

  final String id;
  final String courseId;
  final String title;
  final String description;
  final int durationMinutes;
  final int questionCount;

  static RemoteExamSummary fromJson(Map<String, dynamic> json) {
    return RemoteExamSummary(
      id: json['id']?.toString() ?? '',
      courseId: json['courseId']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Simulasi Ujian',
      description: json['description']?.toString() ?? '',
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 15,
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
    );
  }
}

class RemoteExamQuestion {
  const RemoteExamQuestion({
    required this.id,
    required this.number,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String id;
  final int number;
  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;

  static RemoteExamQuestion fromJson(Map<String, dynamic> json) {
    final rawOpts = json['options'];
    final opts = rawOpts is List
        ? rawOpts.map((e) => e.toString()).toList()
        : const <String>[];
    return RemoteExamQuestion(
      id: json['id']?.toString() ?? '',
      number: (json['number'] as num?)?.toInt() ?? 1,
      topic: json['topic']?.toString() ?? 'Umum',
      question: json['question']?.toString() ?? '',
      options: opts,
      correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
    );
  }
}

class RemoteExamDetail {
  const RemoteExamDetail({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.questions,
  });

  final String id;
  final String courseId;
  final String title;
  final String description;
  final int durationMinutes;
  final List<RemoteExamQuestion> questions;

  static RemoteExamDetail fromJson(Map<String, dynamic> json) {
    final rawQs = json['questions'];
    final qs = rawQs is List
        ? rawQs
            .whereType<Map>()
            .map((e) => RemoteExamQuestion.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <RemoteExamQuestion>[];
    return RemoteExamDetail(
      id: json['id']?.toString() ?? '',
      courseId: json['courseId']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Simulasi Ujian',
      description: json['description']?.toString() ?? '',
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 15,
      questions: qs,
    );
  }
}

class RemoteExamSubmitResult {
  const RemoteExamSubmitResult({
    required this.attemptId,
    required this.examId,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.weakTopic,
    required this.xpEarned,
    required this.addedToMistakeVault,
  });

  final String attemptId;
  final String examId;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final String weakTopic;
  final int xpEarned;
  final int addedToMistakeVault;

  static RemoteExamSubmitResult fromJson(Map<String, dynamic> json) {
    return RemoteExamSubmitResult(
      attemptId: json['attemptId']?.toString() ?? '',
      examId: json['examId']?.toString() ?? '',
      score: (json['score'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      weakTopic: json['weakTopic']?.toString() ?? '',
      xpEarned: (json['xpEarned'] as num?)?.toInt() ?? 0,
      addedToMistakeVault: (json['addedToMistakeVault'] as num?)?.toInt() ?? 0,
    );
  }
}

class RemoteExamHistoryItem {
  const RemoteExamHistoryItem({
    required this.id,
    required this.examId,
    required this.title,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.durationSeconds,
    required this.weakTopic,
    required this.createdAt,
  });

  final String id;
  final String examId;
  final String title;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final int durationSeconds;
  final String weakTopic;
  final String createdAt;

  static RemoteExamHistoryItem fromJson(Map<String, dynamic> json) {
    return RemoteExamHistoryItem(
      id: json['id']?.toString() ?? '',
      examId: json['examId']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Simulasi Ujian',
      score: (json['score'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      weakTopic: json['weakTopic']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }
}

class RemoteExamHistoryResponse {
  const RemoteExamHistoryResponse({
    required this.averageScore,
    required this.totalSessions,
    required this.sessions,
  });

  final int averageScore;
  final int totalSessions;
  final List<RemoteExamHistoryItem> sessions;

  static RemoteExamHistoryResponse fromJson(Map<String, dynamic> json) {
    final raw = json['sessions'];
    final sessions = raw is List
        ? raw
            .whereType<Map>()
            .map((e) => RemoteExamHistoryItem.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <RemoteExamHistoryItem>[];
    return RemoteExamHistoryResponse(
      averageScore: (json['averageScore'] as num?)?.toInt() ?? 0,
      totalSessions: (json['totalSessions'] as num?)?.toInt() ?? sessions.length,
      sessions: sessions,
    );
  }
}

class RemoteMistakeItem {
  const RemoteMistakeItem({
    required this.id,
    required this.subject,
    required this.chapter,
    required this.questionPreview,
    required this.userAnswer,
    required this.correctAnswer,
    required this.reviewLabel,
    required this.isDueToday,
    required this.aruExplanation,
  });

  final String id;
  final String subject;
  final String chapter;
  final String questionPreview;
  final String userAnswer;
  final String correctAnswer;
  final String reviewLabel;
  final bool isDueToday;
  final String aruExplanation;

  static RemoteMistakeItem fromJson(Map<String, dynamic> json) {
    return RemoteMistakeItem(
      id: json['id']?.toString() ?? '',
      subject: json['subject']?.toString() ?? 'Umum',
      chapter: json['chapter']?.toString() ?? '',
      questionPreview: json['questionPreview']?.toString() ?? '',
      userAnswer: json['userAnswer']?.toString() ?? '',
      correctAnswer: json['correctAnswer']?.toString() ?? '',
      reviewLabel: json['reviewLabel']?.toString() ?? 'Hari ini',
      isDueToday: json['isDueToday'] == true,
      aruExplanation: json['aruExplanation']?.toString() ?? '',
    );
  }
}

/// Repository untuk Exam Simulator & Mistake Vault.
class PracticeRepository {
  PracticeRepository._();

  static final PracticeRepository instance = PracticeRepository._();
  final ScryblApiClient _api = ScryblApiClient.instance;

  Future<List<RemoteExamSummary>> getExams() async {
    final res = await _api.get('/exams', auth: false);
    final raw = res['exams'];
    if (raw is! List) return const <RemoteExamSummary>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteExamSummary.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<RemoteExamDetail> getExamDetail(String examId) async {
    final res = await _api.get('/exams/$examId', auth: false);
    return RemoteExamDetail.fromJson(res);
  }

  Future<RemoteExamHistoryResponse> getExamHistory() async {
    final res = await _api.get('/exams/history');
    return RemoteExamHistoryResponse.fromJson(res);
  }

  Future<RemoteExamSubmitResult> submitExam(
    String examId, {
    required List<Map<String, int>> answers,
    required int durationSeconds,
  }) async {
    final res = await _api.post(
      '/exams/$examId/submit',
      body: <String, dynamic>{
        'answers': answers,
        'durationSeconds': durationSeconds,
      },
    );
    return RemoteExamSubmitResult.fromJson(res);
  }

  Future<List<RemoteMistakeItem>> getMistakes() async {
    final res = await _api.get('/mistakes');
    final raw = res['mistakes'];
    if (raw is! List) return const <RemoteMistakeItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteMistakeItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<String> createMistake({
    required String subject,
    required String chapter,
    required String questionPreview,
    required String userAnswer,
    String correctAnswer = '',
    String? aruExplanation,
  }) async {
    final body = <String, dynamic>{
      'subject': subject,
      'chapter': chapter,
      'questionPreview': questionPreview,
      'userAnswer': userAnswer,
      'correctAnswer': correctAnswer,
    };
    if (aruExplanation != null && aruExplanation.trim().isNotEmpty) {
      body['aruExplanation'] = aruExplanation.trim();
    }
    final res = await _api.post('/mistakes', body: body);
    return res['id']?.toString() ?? '';
  }

  Future<String> explainMistake(String mistakeId) async {
    final res = await _api.post('/mistakes/$mistakeId/explain');
    return res['aruExplanation']?.toString() ?? '';
  }

  Future<void> reviewMistake(String mistakeId, {bool resolved = true}) async {
    await _api.post(
      '/mistakes/$mistakeId/review',
      body: <String, dynamic>{'resolved': resolved},
    );
  }
}
