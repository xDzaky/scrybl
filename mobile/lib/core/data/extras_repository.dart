import 'scrybl_api_client.dart';

class RemoteFormulaItem {
  const RemoteFormulaItem({
    required this.id,
    required this.category,
    required this.title,
    required this.formula,
    required this.note,
  });

  final String id;
  final String category;
  final String title;
  final String formula;
  final String note;

  static RemoteFormulaItem fromJson(Map<String, dynamic> json) {
    return RemoteFormulaItem(
      id: json['id']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Umum',
      title: json['title']?.toString() ?? '',
      formula: json['formula']?.toString() ?? '',
      note: json['note']?.toString() ?? '',
    );
  }
}

class RemoteQuestItem {
  const RemoteQuestItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.target,
    required this.rewardXp,
    required this.claimed,
  });

  final String id;
  final String title;
  final String subtitle;
  final int progress;
  final int target;
  final int rewardXp;
  final bool claimed;

  static RemoteQuestItem fromJson(Map<String, dynamic> json) {
    return RemoteQuestItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      progress: (json['progress'] as num?)?.toInt() ?? 0,
      target: (json['target'] as num?)?.toInt() ?? 1,
      rewardXp: (json['rewardXp'] as num?)?.toInt() ?? 50,
      claimed: json['claimed'] == true,
    );
  }
}

class RemoteCertificateItem {
  const RemoteCertificateItem({
    required this.courseId,
    required this.subject,
    required this.unlocked,
    required this.completedLessons,
    required this.totalLessons,
  });

  final String courseId;
  final String subject;
  final bool unlocked;
  final int completedLessons;
  final int totalLessons;

  static RemoteCertificateItem fromJson(Map<String, dynamic> json) {
    return RemoteCertificateItem(
      courseId: json['courseId']?.toString() ?? '',
      subject: json['subject']?.toString() ?? '',
      unlocked: json['unlocked'] == true,
      completedLessons: (json['completedLessons'] as num?)?.toInt() ?? 0,
      totalLessons: (json['totalLessons'] as num?)?.toInt() ?? 5,
    );
  }
}

class RemoteCertificatesResponse {
  const RemoteCertificatesResponse({
    required this.recipientName,
    required this.completedSubjects,
    required this.certificates,
  });

  final String recipientName;
  final List<String> completedSubjects;
  final List<RemoteCertificateItem> certificates;

  static RemoteCertificatesResponse fromJson(Map<String, dynamic> json) {
    final rawCompleted = json['completedSubjects'];
    final completed = rawCompleted is List
        ? rawCompleted.map((e) => e.toString()).toList()
        : const <String>[];
    final rawCerts = json['certificates'];
    final certs = rawCerts is List
        ? rawCerts
            .whereType<Map>()
            .map((e) => RemoteCertificateItem.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <RemoteCertificateItem>[];
    return RemoteCertificatesResponse(
      recipientName: json['recipientName']?.toString() ?? '',
      completedSubjects: completed,
      certificates: certs,
    );
  }
}

/// Repository untuk fitur Extras: Rumus, Misi, Jadwal, Grup, Catatan, Toko XP, & Sertifikat.
class ExtrasRepository {
  ExtrasRepository._();

  static final ExtrasRepository instance = ExtrasRepository._();
  final ScryblApiClient _api = ScryblApiClient.instance;

  Future<List<RemoteFormulaItem>> getFormulas({
    String? category,
    String? query,
  }) async {
    final params = <String, String>{};
    if (category != null && category.isNotEmpty && category != 'Semua') {
      params['category'] = category;
    }
    if (query != null && query.trim().isNotEmpty) {
      params['q'] = query.trim();
    }
    final res = await _api.get('/formulas', query: params, auth: false);
    final raw = res['formulas'];
    if (raw is! List) return const <RemoteFormulaItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteFormulaItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<RemoteQuestItem>> getQuests() async {
    final res = await _api.get('/quests');
    final raw = res['quests'];
    if (raw is! List) return const <RemoteQuestItem>[];
    return raw
        .whereType<Map>()
        .map((e) => RemoteQuestItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> advanceQuest(String questId, {int delta = 1}) async {
    await _api.post(
      '/quests/$questId/progress',
      body: <String, dynamic>{'delta': delta},
    );
  }

  Future<int?> claimQuest(String questId) async {
    final res = await _api.post('/quests/$questId/claim');
    return (res['xpEarned'] as num?)?.toInt();
  }

  Future<Map<String, dynamic>> getStudyPlans() {
    return _api.get('/study-plans');
  }

  Future<Map<String, dynamic>> createStudyPlan({
    required String dayCode,
    required String subject,
    required String topic,
    required String time,
  }) {
    return _api.post(
      '/study-plans',
      body: <String, dynamic>{
        'dayCode': dayCode,
        'subject': subject,
        'topic': topic,
        'time': time,
      },
    );
  }

  Future<void> updateStudyPlan(
    String id, {
    bool? done,
    String? dayCode,
    String? subject,
    String? topic,
    String? time,
  }) async {
    await _api.patch(
      '/study-plans/$id',
      body: <String, dynamic>{
        if (done != null) 'done': done,
        if (dayCode != null) 'dayCode': dayCode,
        if (subject != null) 'subject': subject,
        if (topic != null) 'topic': topic,
        if (time != null) 'time': time,
      },
    );
  }

  Future<void> deleteStudyPlan(String id) async {
    await _api.delete('/study-plans/$id');
  }

  Future<Map<String, dynamic>> getStudyGroups() {
    return _api.get('/study-groups');
  }

  Future<Map<String, dynamic>> createStudyGroup({
    required String name,
    required String subject,
  }) {
    return _api.post(
      '/study-groups',
      body: <String, dynamic>{'name': name, 'subject': subject},
    );
  }

  Future<Map<String, dynamic>> joinStudyGroup(String code) {
    return _api.post(
      '/study-groups/join',
      body: <String, dynamic>{'code': code},
    );
  }

  Future<void> leaveStudyGroup(String code) async {
    await _api.delete('/study-groups/$code/leave');
  }

  Future<Map<String, String>> getNotes() async {
    final res = await _api.get('/notes');
    final raw = res['notes'];
    if (raw is! Map) return const <String, String>{};
    return raw.map((k, v) => MapEntry(k.toString(), v.toString()));
  }

  Future<void> saveNote(String noteKey, String content) async {
    await _api.put(
      '/notes',
      body: <String, dynamic>{'noteKey': noteKey, 'content': content},
    );
  }

  Future<void> deleteNote(String noteKey) async {
    await _api.delete('/notes/${Uri.encodeComponent(noteKey)}');
  }

  Future<Map<String, dynamic>> getShop() {
    return _api.get('/shop');
  }

  Future<Map<String, dynamic>> purchaseShopItem(String itemId) {
    return _api.post(
      '/shop/purchase',
      body: <String, dynamic>{'itemId': itemId},
    );
  }

  Future<void> equipShopItem({String? accentTheme, String? avatarFrame}) async {
    await _api.post(
      '/shop/equip',
      body: <String, dynamic>{
        if (accentTheme != null) 'accentTheme': accentTheme,
        if (avatarFrame != null) 'avatarFrame': avatarFrame,
      },
    );
  }

  Future<RemoteCertificatesResponse> getCertificates() async {
    final res = await _api.get('/certificates');
    return RemoteCertificatesResponse.fromJson(res);
  }
}
