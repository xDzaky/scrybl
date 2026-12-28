import '../models/learning_models.dart';

/// Data dummy lokal sementara sebelum REST API backend terhubung.
class ScryblMockData {
  ScryblMockData._();

  static const List<MasteryNode> mathNodes = [
    MasteryNode(
      id: 'm1',
      title: 'Aljabar Dasar',
      subtitle: 'Mastered',
      status: MasteryStatus.mastered,
      isVideoLesson: false,
    ),
    MasteryNode(
      id: 'm2',
      title: 'Persamaan Kuadrat',
      subtitle: 'Review Needed',
      status: MasteryStatus.reviewNeeded,
      isVideoLesson: false,
    ),
    MasteryNode(
      id: 'm3',
      title: 'Fungsi & Grafik (Video)',
      subtitle: 'Lanjut Belajar',
      status: MasteryStatus.active,
      isVideoLesson: true,
    ),
    MasteryNode(
      id: 'm4',
      title: 'Geometri Analitik',
      subtitle: 'Tersedia',
      status: MasteryStatus.locked,
      isVideoLesson: false,
    ),
  ];

  static const List<MistakeItem> mistakes = [
    MistakeItem(
      id: 'mk1',
      subject: 'Matematika',
      chapter: 'Persamaan Kuadrat',
      questionPreview: 'Akar dari 2x² − 4x − 6 = 0 adalah…',
      userAnswer: 'x = −3, 1',
      reviewLabel: 'Review Hari Ini',
      isDueToday: true,
      aruExplanation:
          'Pada rumus diskriminan b² − 4ac, nilai (−4)(2)(−6) adalah +48, bukan −48. Jadi D = 16 + 48 = 64 dan akarnya x = 3 atau x = −1.',
    ),
    MistakeItem(
      id: 'mk2',
      subject: 'Fisika',
      chapter: 'Hukum Newton II',
      questionPreview: 'Sebuah benda 500 gram didorong gaya 4 N…',
      userAnswer: 'a = 0,008 m/s²',
      reviewLabel: '2 Hari Lagi',
      isDueToday: false,
      aruExplanation: 'Jangan lupa ubah massa 500 gram ke 0,5 kg terlebih dahulu sebelum membagi gaya F / m.',
    ),
    MistakeItem(
      id: 'mk3',
      subject: 'Bahasa Indonesia',
      chapter: 'Teks Argumentasi',
      questionPreview: 'Kalimat yang memuat fakta pada paragraf 2 adalah…',
      userAnswer: 'Kalimat (3)',
      reviewLabel: '4 Hari Lagi',
      isDueToday: false,
      aruExplanation: 'Kalimat fakta selalu menyertakan data terukur atau peristiwa yang bisa diverifikasi, tanpa kata sifat subjektif.',
    ),
  ];

  static const List<ExamQuestion> examQuestions = [
    ExamQuestion(
      number: 1,
      topic: 'Aljabar Dasar',
      question: 'Jika 3x − 5 = 10, maka nilai dari 2x + 1 adalah…',
      options: ['9', '11', '13', '15'],
      correctIndex: 1,
    ),
    ExamQuestion(
      number: 2,
      topic: 'Fungsi Kuadrat',
      question: 'Jika grafik f(x) = x² − 6x + k menyinggung sumbu-x, maka nilai k adalah…',
      options: ['6', '9', '12', '−9'],
      correctIndex: 1,
    ),
    ExamQuestion(
      number: 3,
      topic: 'Trigonometri',
      question: 'Nilai dari sin 30° + cos 60° adalah…',
      options: ['0,5', '1', '√3', '1,5'],
      correctIndex: 1,
    ),
  ];
}
