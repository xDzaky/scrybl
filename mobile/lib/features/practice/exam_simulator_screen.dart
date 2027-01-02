import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/practice_repository.dart';
import '../../core/data/scrybl_mock_data.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/learning_models.dart';
import '../../core/services/scrybl_native_service.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Exam Simulator (Mode Ujian 12 Mapel, PopScope Konfirmasi, & Analisis Hasil):
/// ATURAN PRODUK: Saat ujian berlangsung, layar BERSIH TANPA maskot Dazi.
class ExamSimulatorScreen extends StatefulWidget {
  const ExamSimulatorScreen({super.key});

  @override
  State<ExamSimulatorScreen> createState() => _ExamSimulatorScreenState();
}

class _SubjectExamPack {
  const _SubjectExamPack({
    required this.subject,
    required this.icon,
    required this.durationMinutes,
    required this.questions,
  });

  final String subject;
  final IconData icon;
  final int durationMinutes;
  final List<ExamQuestion> questions;
}

class _ExamSimulatorScreenState extends State<ExamSimulatorScreen> {
  static final List<_SubjectExamPack> _allSubjectPacks = [
    const _SubjectExamPack(
      subject: 'Matematika',
      icon: Icons.functions_rounded,
      durationMinutes: 15,
      questions: ScryblMockData.examQuestions,
    ),
    const _SubjectExamPack(
      subject: 'Sains (Fisika & Kimia)',
      icon: Icons.science_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Usaha & Energi',
          question: 'Gaya sebesar 20 N mendorong benda sejauh 5 meter searah gaya. Besar usaha (W) adalah...',
          options: ['100 Joule', '25 Joule', '4 Joule', '50 Joule'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Energi Kinetik',
          question: 'Rumus Energi Kinetik untuk benda bermassa m dengan kecepatan v adalah...',
          options: ['m · g · h', '½ · m · v²', 'F · s', 'm · a'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Hukum Kekekalan Energi',
          question: 'Dalam sistem tanpa gesekan, jumlah Energi Potensial dan Energi Kinetik (Energi Mekanik) selalu...',
          options: ['Bertambah terus', 'Menjadi nol', 'Tetap (konstan)', 'Berkurang setengah'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Hukum Newton II',
          question: 'Satuan SI yang benar untuk massa dalam perhitungan gaya F = m × a adalah...',
          options: ['Gram', 'Kilogram', 'Miligram', 'Ton'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Energi Potensial',
          question: 'Benda bermassa 2 kg berada di ketinggian 10 m (g = 10 m/s²). Energi potensialnya adalah...',
          options: ['20 Joule', '100 Joule', '200 Joule', '400 Joule'],
          correctIndex: 2,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Bahasa Indonesia',
      icon: Icons.menu_book_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Analisis Wacana',
          question: 'Kepaduan bentuk antarkalimat yang ditandai kata penghubung atau kata ganti disebut...',
          options: ['Koherensi', 'Kohesi', 'Deduksi', 'Analogi'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Analisis Wacana',
          question: 'Kepaduan makna dan alur logika antarparagraf agar wacana utuh disebut...',
          options: ['Koherensi', 'Konjungsi', 'Elipsis', 'Repetisi'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Fakta & Opini',
          question: 'Manakah kalimat berikut yang termasuk fakta?',
          options: [
            'Film tersebut terasa terlalu membosankan.',
            'Indonesia merdeka pada 17 Agustus 1945.',
            'Menurut saya, hujan hari ini sangat indah.',
            'Buku ini seharusnya dibaca semua orang.',
          ],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Paragraf',
          question: 'Paragraf yang kalimat utamanya terletak di awal paragraf disebut paragraf...',
          options: ['Induktif', 'Campuran', 'Deduktif', 'Deskriptif'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Ejaan',
          question: 'Penulisan kata baku yang sesuai KBBI adalah...',
          options: ['Aktifitas', 'Apotik', 'Kualitas', 'Praktek'],
          correctIndex: 2,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Bahasa Inggris',
      icon: Icons.translate_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Reading Comprehension',
          question: 'Which reading technique is best for finding the Main Idea quickly?',
          options: ['Scanning', 'Skimming', 'Translating word-by-word', 'Memorizing'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Reading Comprehension',
          question: 'Looking rapidly for a specific date, number, or name in a passage is called...',
          options: ['Skimming', 'Summarizing', 'Scanning', 'Paraphrasing'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Vocabulary',
          question: 'Guessing the meaning of an unfamiliar word from surrounding sentences uses...',
          options: ['Context Clues', 'Passive Voice', 'Pronouns', 'Prepositions'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Grammar',
          question: 'She ___ to the library every Saturday morning.',
          options: ['go', 'going', 'goes', 'gone'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Reading Strategy',
          question: 'A proven time-saving tip for reading exams is to...',
          options: [
            'Read the questions first before the passage',
            'Skip the title and headings',
            'Read every word out loud',
            'Start from the last word backwards',
          ],
          correctIndex: 0,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Bahasa Jepang',
      icon: Icons.language_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Aisatsu (Salam)',
          question: 'Salam sopan untuk "Selamat pagi" dalam bahasa Jepang adalah...',
          options: ['Konbanwa', 'Ohayou gozaimasu', 'Oyasuminasai', 'Sayounara'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Jikoshoukai',
          question: 'Ungkapan pembuka saat pertama kali berkenalan dalam bahasa Jepang adalah...',
          options: ['Hajimemashite', 'Arigatou', 'Sumimasen', 'Itadakimasu'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Aisatsu (Salam)',
          question: 'Salam "Selamat malam" saat bertemu orang di malam hari adalah...',
          options: ['Konnichiwa', 'Ohayou', 'Konbanwa', 'Mata ashita'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Etika Budaya',
          question: 'Tradisi membungkukkan badan sebagai tanda hormat di Jepang disebut...',
          options: ['Origami', 'Ojigi', 'Ikebana', 'Bento'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Jikoshoukai',
          question: 'Kalimat penutup sopan setelah memperkenalkan diri adalah...',
          options: ['Yoroshiku onegaishimasu', 'Gochisousama', 'Tadaima', 'Okaeri'],
          correctIndex: 0,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Bahasa Arab',
      icon: Icons.auto_stories_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Ilmu Nahwu',
          question: 'Kata benda, nama, atau sifat yang tidak terikat oleh waktu disebut...',
          options: ["Fi'il", 'Isim', 'Huruf', 'Jumlah'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Ilmu Nahwu',
          question: "Fi'il yang menunjukkan kata kerja masa lampau adalah...",
          options: ["Fi'il Mudhari", "Fi'il Amr", "Fi'il Madhi", 'Isim Isyarah'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Ilmu Nahwu',
          question: "Kata kerja perintah dalam bahasa Arab disebut...",
          options: ["Fi'il Amr", "Fi'il Madhi", 'Huruf Jar', 'Isim Alam'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Ilmu Nahwu',
          question: 'Kata penghubung seperti "fi" (di dalam) atau "ila" (ke) termasuk kategori...',
          options: ['Isim', "Fi'il", 'Huruf', 'Mubtada'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Ciri Isim',
          question: 'Salah satu ciri khas Isim dalam bahasa Arab adalah dapat menerima...',
          options: ['Tanwin atau Alif Lam (ال)', 'Tanda sukun saja', 'Huruf mudhara’ah', 'Waktu lampau'],
          correctIndex: 0,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Bahasa Mandarin',
      icon: Icons.record_voice_over_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Salam & Perkenalan',
          question: 'Bentuk sapaan "Halo" yang lebih sopan kepada guru atau orang tua adalah...',
          options: ['Nǐ hǎo (你好)', 'Nín hǎo (您好)', 'Zàijiàn (再见)', 'Xièxie (谢谢)'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Perkenalan Diri',
          question: 'Pola kalimat "Nama saya ..." dalam bahasa Mandarin adalah...',
          options: ['Wǒ jiào ... (我叫...)', 'Nǐ hǎo ...', 'Bú kèqi ...', 'Zǎoshang hǎo ...'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Ungkapan Sopan',
          question: 'Balasan sopan untuk "Xièxie" (Terima kasih) adalah...',
          options: ['Zàijiàn', 'Bú kèqi (不客气)', 'Nín hǎo', 'Duìbuqǐ'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Tone Sandhi',
          question: 'Ketika dua suku kata nada 3 bertemu (seperti Nǐ hǎo), nada suku kata pertama berubah menjadi...',
          options: ['Nada 1', 'Nada 2', 'Nada 4', 'Nada netral'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Salam Waktu',
          question: 'Arti dari ungkapan "Zǎoshang hǎo" (早上好) adalah...',
          options: ['Selamat malam', 'Sampai jumpa', 'Selamat pagi', 'Sama-sama'],
          correctIndex: 2,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Rekayasa Perangkat Lunak (RPL)',
      icon: Icons.code_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Konsep OOP',
          question: 'Dalam OOP, cetak biru (blueprint) yang mendefinisikan atribut dan method disebut...',
          options: ['Object', 'Class', 'Variable', 'Loop'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: '4 Pilar OOP',
          question: 'Membungkus data sensitif agar hanya dapat diakses lewat method tertentu disebut...',
          options: ['Encapsulation', 'Inheritance', 'Polymorphism', 'Compilation'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 3,
          topic: '4 Pilar OOP',
          question: 'Kemampuan Class anak mewarisi atribut dan method dari Class induk disebut...',
          options: ['Abstraction', 'Inheritance', 'Serialization', 'Refactoring'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 4,
          topic: '4 Pilar OOP',
          question: 'Satu nama method yang sama dapat berperilaku berbeda pada Class berbeda disebut...',
          options: ['Polymorphism', 'Encapsulation', 'Debugging', 'Instantiation'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 5,
          topic: '4 Pilar OOP',
          question: 'Menyembunyikan detail kerumitan internal dan hanya menampilkan antarmuka penting disebut...',
          options: ['Overloading', 'Abstraction', 'Recursion', 'Casting'],
          correctIndex: 1,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Informatika',
      icon: Icons.storage_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Struktur Data',
          question: 'Indeks elemen pertama pada struktur data Array umumnya dimulai dari angka...',
          options: ['1', '0', '-1', '2'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Struktur Data',
          question: 'Prinsip kerja Stack seperti fitur Undo (Ctrl+Z) adalah...',
          options: ['FIFO (First In, First Out)', 'LIFO (Last In, First Out)', 'Random Access', 'Key-Value'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Struktur Data',
          question: 'Antrean dokumen pada printer menggunakan struktur data...',
          options: ['Stack', 'Queue (FIFO)', 'Tree', 'Graph'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Struktur Data',
          question: 'Struktur data yang menyimpan pasangan Kunci (Key) dan Nilai (Value) adalah...',
          options: ['Map / Dictionary', 'Array 1D', 'Stack', 'Queue'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Kompleksitas',
          question: 'Keunggulan utama mengakses elemen Array menggunakan nomor indeks adalah...',
          options: ['Akses langsung sangat cepat O(1)', 'Harus dicek satu per satu', 'Ukuran selalu nol', 'Hanya bisa menyimpan teks'],
          correctIndex: 0,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Ekonomi & Statistika',
      icon: Icons.bar_chart_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Mean, Median & Modus',
          question: 'Dari data 20, 20, 25, 30, 55, berapakah nilai Mean (rata-rata)?',
          options: ['25', '30', '20', '35'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Mean, Median & Modus',
          question: 'Dari data terurut 20, 20, 25, 30, 55, berapakah nilai Median (nilai tengah)?',
          options: ['20', '25', '30', '55'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Mean, Median & Modus',
          question: 'Dari data 20, 20, 25, 30, 55, berapakah nilai Modusnya?',
          options: ['20', '25', '30', '55'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Outlier',
          question: 'Jika kumpulan data memiliki angka ekstrem (outlier) yang sangat tinggi, ukuran paling akurat adalah...',
          options: ['Mean', 'Median', 'Jangkauan', 'Total'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Data Berkelompok',
          question: 'Pada tabel data berkelompok, Modus terletak pada kelas dengan...',
          options: ['Nilai terkecil', 'Frekuensi tertinggi', 'Titik tengah nol', 'Interval terpanjang'],
          correctIndex: 1,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Seni & Desain',
      icon: Icons.palette_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Tipografi',
          question: 'Jenis font bersih tanpa kait yang paling nyaman dibaca di layar HP dan aplikasi adalah...',
          options: ['Serif', 'Sans-Serif', 'Script', 'Blackletter'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Tipografi',
          question: 'Font Display atau Script sebaiknya hanya digunakan untuk...',
          options: ['Paragraf panjang', 'Judul besar atau logo', 'Catatan kaki kecil', 'Tabel angka'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Hierarki Visual',
          question: 'Urutan tiga tingkat hierarki teks dari yang paling menonjol adalah...',
          options: [
            'Body Text → Subjudul → Headline',
            'Headline → Subjudul → Body Text',
            'Subjudul → Body Text → Headline',
            'Semua dibuat ukuran sama',
          ],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Aturan Desain',
          question: 'Batas maksimal ideal perpaduan jenis font dalam satu desain agar tetap rapi adalah...',
          options: ['2 jenis font', '5 jenis font', '7 jenis font', 'Bebas sebanyak mungkin'],
          correctIndex: 0,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Tata Letak',
          question: 'Ruang kosong di sekitar elemen teks agar desain lega dan mudah dipindai disebut...',
          options: ['Kerning', 'Whitespace', 'Gradient', 'Raster'],
          correctIndex: 1,
        ),
      ],
    ),
    const _SubjectExamPack(
      subject: 'Sejarah & Budaya',
      icon: Icons.history_edu_rounded,
      durationMinutes: 15,
      questions: [
        ExamQuestion(
          number: 1,
          topic: 'Era Pergerakan Nasional',
          question: 'Organisasi modern pertama yang berdiri 20 Mei 1908 dan menjadi Hari Kebangkitan Nasional adalah...',
          options: ['Sarekat Islam', 'Budi Utomo', 'Indische Partij', 'Perhimpunan Indonesia'],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 2,
          topic: 'Era Pergerakan Nasional',
          question: 'Siapakah tokoh Tiga Serangkai pendiri Indische Partij tahun 1912?',
          options: [
            'Soekarno, Hatta, Sjahrir',
            'Douwes Dekker, dr. Cipto Mangunkusumo, Ki Hajar Dewantara',
            'dr. Soetomo, dr. Wahidin, H. Samanhudi',
            'Diponegoro, Pattimura, Imam Bonjol',
          ],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 3,
          topic: 'Era Pergerakan Nasional',
          question: 'Sumpah Pemuda yang mempersatukan pemuda lintas daerah diikrarkan pada tanggal...',
          options: ['20 Mei 1908', '17 Agustus 1945', '28 Oktober 1928', '10 November 1945'],
          correctIndex: 2,
        ),
        ExamQuestion(
          number: 4,
          topic: 'Era Pergerakan Nasional',
          question: 'Ciri utama perjuangan bangsa Indonesia setelah tahun 1908 adalah...',
          options: [
            'Bersifat kedaerahan dan terpisah-pisah',
            'Menggunakan organisasi modern, pendidikan, pers, dan persatuan nasional',
            'Hanya mengandalkan satu pemimpin lokal',
            'Tanpa tujuan politik yang jelas',
          ],
          correctIndex: 1,
        ),
        ExamQuestion(
          number: 5,
          topic: 'Era Pergerakan Nasional',
          question: 'Organisasi massa besar yang dipimpin H.O.S. Tjokroaminoto untuk membela ekonomi dan keadilan rakyat adalah...',
          options: ['Sarekat Islam', 'Budi Utomo', 'Jong Java', 'Taman Siswa'],
          correctIndex: 0,
        ),
      ],
    ),
  ];

  String? _selectedSubject;
  List<ExamQuestion> _questions = List.of(ScryblMockData.examQuestions);
  String? _remoteExamId;
  String _examTitle = 'Tryout Matematika';
  int _initialSeconds = 15 * 60;
  int _currentIndex = 0;
  final Map<int, int> _answers = {};
  final Set<int> _doubtful = {};
  bool _submitted = false;
  bool _submitting = false;
  RemoteExamSubmitResult? _remoteResult;
  int _remainingSeconds = 15 * 60;
  Timer? _timer;

  void _startSubjectExam(_SubjectExamPack pack) {
    _timer?.cancel();
    setState(() {
      _selectedSubject = pack.subject;
      _remoteExamId = null;
      _remoteResult = null;
      _examTitle = 'Tryout ${ScryblStrings.subjectName(pack.subject)}';
      _questions = List.of(pack.questions);
      _initialSeconds = pack.durationMinutes * 60;
      _remainingSeconds = _initialSeconds;
      _currentIndex = 0;
      _answers.clear();
      _doubtful.clear();
      _submitted = false;
      _submitting = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      if (_remainingSeconds <= 1) {
        _timer?.cancel();
        setState(() => _remainingSeconds = 0);
        _finishExam();
        return;
      }
      setState(() => _remainingSeconds--);
    });
    if (pack.subject == 'Matematika') {
      _loadRemoteExam();
    }
  }

  Future<void> _loadRemoteExam() async {
    try {
      final exams = await PracticeRepository.instance.getExams();
      if (exams.isEmpty) return;
      final detail = await PracticeRepository.instance.getExamDetail(exams.first.id);
      if (!mounted || _submitted || _answers.isNotEmpty || detail.questions.isEmpty) return;
      setState(() {
        _remoteExamId = detail.id;
        _examTitle = detail.title;
        _initialSeconds = detail.durationMinutes * 60;
        _remainingSeconds = _initialSeconds;
        _currentIndex = 0;
        _questions = detail.questions
            .map(
              (q) => ExamQuestion(
                number: q.number,
                topic: q.topic,
                question: q.question,
                options: q.options,
                correctIndex: q.correctIndex,
              ),
            )
            .toList();
      });
    } catch (_) {
      // Fallback ke bank soal lokal 12 mapel bila offline.
    }
  }

  Future<bool> _confirmLeaveExam() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ScryblStrings.t('Keluar dari Ujian?'), style: ScryblTypography.display(17)),
        content: Text(
          ScryblStrings.t('Progres jawabanmu yang belum dikumpulkan akan hilang jika keluar sekarang.'),
          style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ScryblStrings.t('Lanjut Ujian')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ScryblColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ScryblStrings.t('Keluar')),
          ),
        ],
      ),
    );
    return leave == true;
  }

  Future<void> _finishExam() async {
    if (_submitting || _submitted) return;
    _timer?.cancel();
    setState(() => _submitting = true);
    final elapsed = (_initialSeconds - _remainingSeconds).clamp(1, _initialSeconds);
    if (ScryblAppState.instance.isAuthenticated && _remoteExamId != null) {
      try {
        final payload = <Map<String, int>>[];
        for (var i = 0; i < _questions.length; i++) {
          final sel = _answers[i];
          if (sel != null) {
            payload.add({'questionNumber': _questions[i].number, 'selectedIndex': sel});
          }
        }
        final res = await PracticeRepository.instance.submitExam(
          _remoteExamId!,
          answers: payload,
          durationSeconds: elapsed,
        );
        if (mounted) {
          _remoteResult = res;
          if (res.xpEarned > 0) ScryblAppState.instance.addXp(res.xpEarned);
        }
      } catch (_) {
        // Tetap tampilkan analisis lokal jika gagal kirim.
      }
    }
    // Hitung skor lokal, simpan ke Riwayat Ujian, dan auto-sync soal salah ke Bank Salah
    int localCorrect = 0;
    String firstWeakTopic = '';
    final state = ScryblAppState.instance;
    final subjectName = _selectedSubject ?? 'Matematika';
    for (var i = 0; i < _questions.length; i++) {
      final q = _questions[i];
      final selectedIdx = _answers[i];
      if (selectedIdx == q.correctIndex) {
        localCorrect++;
      } else {
        if (firstWeakTopic.isEmpty) firstWeakTopic = q.topic;
        final userAns = selectedIdx != null && selectedIdx >= 0 && selectedIdx < q.options.length
            ? q.options[selectedIdx]
            : 'Tidak dijawab';
        final rightAns = q.correctIndex >= 0 && q.correctIndex < q.options.length
            ? q.options[q.correctIndex]
            : '-';
        state.addLocalMistake(
          subject: subjectName,
          chapter: q.topic,
          questionPreview: q.question,
          userAnswer: userAns,
          correctAnswer: rightAns,
        );
      }
    }
    final finalScore = _remoteResult?.score ??
        (_questions.isEmpty ? 0 : ((localCorrect / _questions.length) * 100).round());
    state.recordLocalExamResult(
      title: _examTitle,
      score: finalScore,
      durationMinutes: (elapsed / 60).ceil(),
      weakTopic: _remoteResult?.weakTopic ?? firstWeakTopic,
    );
    state.recordStudyMinutes((elapsed / 60).ceil());
    if (_remoteResult == null && localCorrect > 0) {
      state.addXp(localCorrect * 10);
    }
    state.advanceQuest('q4');
    unawaited(ScryblNativeService.playSound(finalScore >= 70 ? 'levelUp' : 'correct'));
    if (mounted) {
      setState(() {
        _submitting = false;
        _submitted = true;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int sec) {
    final safe = sec < 0 ? 0 : sec;
    final h = (safe ~/ 3600).toString().padLeft(2, '0');
    final m = ((safe % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (safe % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedSubject == null) {
      return _buildSubjectPicker();
    }
    if (_submitted) {
      return _buildAnalysis();
    }

    final q = _questions[_currentIndex];
    final selected = _answers[_currentIndex];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmLeaveExam();
        if (leave && mounted) {
          _timer?.cancel();
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_examTitle),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: ScryblPill(
                  label: _formatTime(_remainingSeconds),
                  background: ScryblColors.dangerBg,
                  foreground: ScryblColors.danger,
                ),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ScryblCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ScryblStrings.t('Navigasi Soal'),
                    style: ScryblTypography.body(12, weight: FontWeight.w700, color: ScryblColors.ink),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(_questions.length, (i) {
                      final isNow = i == _currentIndex;
                      final isDoubt = _doubtful.contains(i);
                      final isDone = _answers.containsKey(i);
                      final bg = isDoubt
                          ? ScryblColors.warningBg
                          : isDone
                              ? ScryblColors.primary
                              : isNow
                                  ? ScryblColors.primarySoft
                                  : ScryblColors.surface;
                      final fg = isDone
                          ? Colors.white
                          : isDoubt
                              ? ScryblColors.warningInk
                              : isNow
                                  ? ScryblColors.primary
                                  : ScryblColors.inkSecondary;

                      return InkWell(
                        onTap: () => setState(() => _currentIndex = i),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isNow
                                  ? ScryblColors.primary
                                  : isDoubt
                                      ? ScryblColors.warning
                                      : ScryblColors.border,
                              width: isNow ? 2 : 1,
                            ),
                          ),
                          child: Text('${i + 1}', style: ScryblTypography.body(12, weight: FontWeight.w700, color: fg)),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ScryblCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ScryblPill(
                        label: '#${q.number} • ${q.topic}',
                        background: const Color(0xFFF1F5F9),
                        foreground: ScryblColors.inkSecondary,
                      ),
                      Text(
                        ScryblStrings.t('Tanpa bantuan AI'),
                        style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(q.question, style: ScryblTypography.body(14, weight: FontWeight.w600, color: ScryblColors.ink)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(q.options.length, (optIdx) {
              final isSel = selected == optIdx;
              final letter = String.fromCharCode(65 + optIdx);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ScryblCard(
                  onTap: () => setState(() => _answers[_currentIndex] = optIdx),
                  color: isSel ? ScryblColors.primarySoft : ScryblColors.surface,
                  borderColor: isSel ? ScryblColors.primary : ScryblColors.border,
                  child: Row(
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSel ? ScryblColors.primary : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          letter,
                          style: ScryblTypography.body(12, weight: FontWeight.w700, color: isSel ? Colors.white : ScryblColors.ink),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          q.options[optIdx],
                          style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ScryblPrimaryButton(
                    label: _doubtful.contains(_currentIndex)
                        ? ScryblStrings.t('Hapus Ragu')
                        : ScryblStrings.t('Ragu-ragu'),
                    outlined: true,
                    borderColor: ScryblColors.warningBorder,
                    onPressed: () => setState(() {
                      if (!_doubtful.add(_currentIndex)) _doubtful.remove(_currentIndex);
                    }),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: ScryblPrimaryButton(
                    label: _submitting
                        ? ScryblStrings.t('Mengirim Jawaban...')
                        : (_currentIndex == _questions.length - 1
                            ? ScryblStrings.t('Selesai & Lihat Analisis')
                            : ScryblStrings.t('Selanjutnya →')),
                    onPressed: _submitting
                        ? null
                        : () {
                            if (_currentIndex == _questions.length - 1) {
                              _finishExam();
                            } else {
                              setState(() => _currentIndex++);
                            }
                          },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectPicker() {
    return Scaffold(
      appBar: AppBar(title: Text(ScryblStrings.t('Exam Simulator'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Text(
            ScryblStrings.t('Pilih Mapel Ujian'),
            style: ScryblTypography.display(20),
          ),
          const SizedBox(height: 4),
          Text(
            ScryblStrings.tr(
              '12 mata pelajaran lengkap dengan timer ujian & analisis otomatis.',
              'All 12 subjects with timed exam mode & automatic score analysis.',
            ),
            style: ScryblTypography.body(12.5, color: ScryblColors.inkMuted),
          ),
          const SizedBox(height: 14),
          ..._allSubjectPacks.map(
            (pack) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScryblCard(
                onTap: () => _startSubjectExam(pack),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: ScryblColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(pack.icon, color: ScryblColors.primary, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ScryblStrings.subjectName(pack.subject),
                            style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${pack.questions.length} ${ScryblStrings.tr('soal', 'questions')} • ${pack.durationMinutes} ${ScryblStrings.tr('mnt', 'min')}',
                            style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    ScryblPill(
                      label: ScryblStrings.t('Mulai Ujian'),
                      background: ScryblColors.primarySoft,
                      foreground: ScryblColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysis() {
    int correct = 0;
    String? detectedWeakTopic;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) {
        correct++;
      } else {
        detectedWeakTopic ??= _questions[i].topic;
      }
    }
    final pct = _remoteResult?.score ??
        ((correct / (_questions.isEmpty ? 1 : _questions.length)) * 100).round();
    final shownCorrect = _remoteResult?.correctCount ?? correct;
    final shownTotal = _remoteResult?.totalQuestions ?? _questions.length;
    final weakTopic = (_remoteResult != null && _remoteResult!.weakTopic.isNotEmpty)
        ? _remoteResult!.weakTopic
        : (detectedWeakTopic ?? ScryblStrings.subjectName(_selectedSubject ?? 'Matematika'));

    return Scaffold(
      appBar: AppBar(title: Text(ScryblStrings.t('Analisis Hasil Tryout'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text('$pct%', style: ScryblTypography.display(34, color: ScryblColors.primary)),
                const SizedBox(height: 4),
                Text(
                  '$shownCorrect ${ScryblStrings.tr('Benar', 'Correct')} • ${shownTotal - shownCorrect} ${ScryblStrings.tr('Salah', 'Wrong')}',
                  style: ScryblTypography.body(14, weight: FontWeight.w600, color: ScryblColors.ink),
                ),
                if (_remoteResult != null && _remoteResult!.xpEarned > 0) ...[
                  const SizedBox(height: 6),
                  ScryblPill(
                    label: '+${_remoteResult!.xpEarned} XP',
                    background: ScryblColors.successBg,
                    foreground: ScryblColors.successInk,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          ScryblCard(
            color: ScryblColors.hintBg,
            borderColor: ScryblColors.hintBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScryblPill(label: 'Mastery Path', background: Color(0xFFE0E7FF), foreground: ScryblColors.indigo),
                const SizedBox(height: 8),
                Text(weakTopic, style: ScryblTypography.display(15)),
                const SizedBox(height: 4),
                Text(
                  ScryblStrings.tr(
                    'Soal yang keliru otomatis masuk ke Bank Salah untuk dibedah bersama Dazi.',
                    'Missed questions can be reviewed in Mistake Vault with Dazi.',
                  ),
                  style: ScryblTypography.body(12, color: ScryblColors.hintInk),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ScryblPrimaryButton(
            label: ScryblStrings.t('Uji Mapel Lain'),
            outlined: true,
            onPressed: () => setState(() => _selectedSubject = null),
          ),
          const SizedBox(height: 10),
          ScryblPrimaryButton(
            label: ScryblStrings.t('Kembali ke Beranda'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
