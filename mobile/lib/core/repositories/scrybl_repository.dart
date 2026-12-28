import '../data/scrybl_mock_data.dart';
import '../models/learning_models.dart';

/// Kontrak repository utama frontend Scrybl.
/// Saat REST API backend siap, cukup buat implementasi `ApiScryblRepository`
/// tanpa mengubah UI screen.
abstract class ScryblRepository {
  Future<List<MasteryNode>> getMasteryNodes(String courseId);
  Future<List<MistakeItem>> getMistakes();
  Future<List<ExamQuestion>> getExamQuestions(String examId);
}

/// Implementasi lokal berbasis `ScryblMockData` untuk pengembangan & demo UI.
class MockScryblRepository implements ScryblRepository {
  const MockScryblRepository();

  @override
  Future<List<MasteryNode>> getMasteryNodes(String courseId) async {
    return ScryblMockData.mathNodes;
  }

  @override
  Future<List<MistakeItem>> getMistakes() async {
    return ScryblMockData.mistakes;
  }

  @override
  Future<List<ExamQuestion>> getExamQuestions(String examId) async {
    return ScryblMockData.examQuestions;
  }
}
