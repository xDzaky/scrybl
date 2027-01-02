import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/learning_repository.dart';
import '../../core/models/aru_pose.dart';
import '../../core/models/learning_models.dart';
import '../../core/state/scrybl_app_state.dart';

class MasteryPathScreen extends StatefulWidget {
  const MasteryPathScreen({super.key});

  @override
  State<MasteryPathScreen> createState() => _MasteryPathScreenState();
}

class _MasteryPathScreenState extends State<MasteryPathScreen> {
  bool _loadedRemote = false;
  List<RemotePathNode> _remoteNodes = const [];
  int? _expandedNodeIndex;
  String _selectedLevelFilter = 'Semua';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loadedRemote) return;
    _loadedRemote = true;
    final args = ModalRoute.of(context)?.settings.arguments;
    final mapArgs = args is Map<String, dynamic> ? args : null;
    final subjectTitle = (mapArgs?['title'] as String?) ?? 'Matematika';
    _syncMasteryPath(subjectTitle);
  }

  Future<void> _syncMasteryPath(String subjectTitle) async {
    try {
      final course = await LearningRepository.instance.findCourseByTitle(subjectTitle);
      if (course == null) return;
      final nodes = await LearningRepository.instance.fetchMasteryPath(course.id);
      if (!mounted || nodes.isEmpty) return;
      setState(() => _remoteNodes = nodes);
    } catch (_) {
      // Tetap gunakan struktur lokal saat offline.
    }
  }

  (String category, String description, IconData icon) _metaForSubject(String subject) {
    final map = <String, (String, String, IconData)>{
      'Matematika': ('MIPA', 'Persamaan kuadrat, fungsi, dan geometri terpadu.', Icons.calculate_rounded),
      'Sains (Fisika & Kimia)': ('MIPA', 'Hukum Newton, energi, dan reaksi kimia dasar.', Icons.science_rounded),
      'Bahasa Indonesia': ('BAHASA', 'Ide pokok, teks argumentasi, dan karya tulis.', Icons.menu_book_rounded),
      'Bahasa Inggris': ('BAHASA', 'Reading, grammar, dan percakapan sehari-hari.', Icons.translate_rounded),
      'Bahasa Jepang': ('BAHASA', 'Hiragana, Katakana, partikel, dan dialog N5.', Icons.language_rounded),
      'Bahasa Arab': ('BAHASA', 'Mufradat, nahwu/sharaf dasar, dan hiwar.', Icons.auto_stories_rounded),
      'Bahasa Mandarin': ('BAHASA', 'Pinyin, 4 nada dasar, dan hanzi HSK 1.', Icons.translate_rounded),
      'Rekayasa Perangkat Lunak (RPL)': ('TEKNOLOGI', 'Git, database SQL, OOP, dan REST API.', Icons.terminal_rounded),
      'Informatika': ('TEKNOLOGI', 'Berpikir komputasional, algoritma, dan struktur data.', Icons.code_rounded),
      'Ekonomi & Statistika': ('SOSIAL', 'Permintaan, penawaran, dan analisis data.', Icons.bar_chart_rounded),
      'Seni & Desain': ('SENI', 'Teori warna, tipografi, dan tata letak visual.', Icons.palette_rounded),
      'Sejarah & Budaya': ('SOSIAL', 'Peristiwa dunia, Nusantara, dan linimasa sejarah.', Icons.account_balance_rounded),
    };
    return map[subject] ?? ('MATERI', 'Pelajari konsep inti secara bertahap bersama Dazi.', Icons.auto_stories_rounded);
  }

  List<_NodeTemplate> _buildTemplatesForSubject(String subject) {
    final map = <String, List<_NodeTemplate>>{
      'Matematika': const [
        _NodeTemplate('Aljabar Dasar', false, '15 mnt', 'Operasi variabel, faktorisasi, dan penyederhanaan ekspresi.'),
        _NodeTemplate('Persamaan Kuadrat', false, '20 mnt', 'Mencari akar persamaan ax² + bx + c = 0 dengan rumus ABC.'),
        _NodeTemplate('Fungsi Kuadrat', true, '2 mnt', 'Video ringkas memahami grafik parabola dan titik puncak.'),
        _NodeTemplate('Geometri Analitik', false, '22 mnt', 'Jarak dua titik, gradien, dan persamaan garis lurus.'),
        _NodeTemplate('Kalkulus Dasar', false, '25 mnt', 'Pengenalan konsep limit dan turunan fungsi polinomial.'),
      ],
      'Sains (Fisika & Kimia)': const [
        _NodeTemplate('Besaran & Satuan', false, '12 mnt', 'Besaran pokok, turunan, dan konversi satuan SI.'),
        _NodeTemplate('Hukum Newton II', false, '18 mnt', 'Hubungan gaya, massa, dan percepatan benda (ΣF = m · a).'),
        _NodeTemplate('Usaha & Energi', true, '2 mnt', 'Video ringkas memahami usaha, energi kinetik, potensial, dan kekekalan energi.'),
        _NodeTemplate('Reaksi Kimia Dasar', false, '16 mnt', 'Penyetaraan reaksi sederhana dan jenis-jenis reaksi.'),
        _NodeTemplate('Stoikiometri', false, '24 mnt', 'Perhitungan mol, massa molekul relatif, dan molaritas.'),
      ],
      'Bahasa Indonesia': const [
        _NodeTemplate('Ide Pokok Paragraf', false, '10 mnt', 'Menemukan kalimat utama dan gagasan inti bacaan.'),
        _NodeTemplate('Teks Argumentasi', false, '15 mnt', 'Menyusun klaim, bukti logis, dan simpulan yang kuat.'),
        _NodeTemplate('Kalimat Efektif', false, '14 mnt', 'Menghindari pemborosan kata dan ambiguitas struktur.'),
        _NodeTemplate('Analisis Wacana', true, '2 mnt', 'Video ringkas memahami kohesi, koherensi, dan kepaduan antarparagraf.'),
        _NodeTemplate('Karya Tulis Ilmiah', false, '22 mnt', 'Sistematika laporan dan kaidah penulisan referensi.'),
      ],
      'Bahasa Inggris': const [
        _NodeTemplate('Parts of Speech', false, '12 mnt', 'Fungsi noun, verb, adjective, dan adverb dalam kalimat.'),
        _NodeTemplate('Present & Past Tenses', false, '18 mnt', 'Pola kalimat aktif untuk kebiasaan dan peristiwa lampau.'),
        _NodeTemplate('Reading Comprehension', true, '2 mnt', 'Video ringkas teknik skimming, scanning, dan context clues membaca teks bahasa Inggris.'),
        _NodeTemplate('Passive Voice', false, '16 mnt', 'Mengubah kalimat aktif menjadi pasif dengan tepat.'),
        _NodeTemplate('Essay Writing', false, '25 mnt', 'Struktur thesis statement, body paragraph, dan conclusion.'),
      ],
      'Bahasa Jepang': const [
        _NodeTemplate('Huruf Hiragana', false, '15 mnt', 'Membaca dan menulis karakter dasar Hiragana.'),
        _NodeTemplate('Huruf Katakana', false, '15 mnt', 'Karakter Katakana untuk kata serapan asing.'),
        _NodeTemplate('Salam & Perkenalan', true, '2 mnt', 'Video ringkas salam waktu (aisatsu), perkenalan diri 3 langkah, dan etika ojigi.'),
        _NodeTemplate('Partikel Dasar (は・が・を)', false, '20 mnt', 'Membedakan fungsi partikel topik, subjek, dan objek.'),
        _NodeTemplate('Percakapan Harian N5', false, '22 mnt', 'Dialog singkat di sekolah, toko, dan stasiun.'),
      ],
      'Bahasa Arab': const [
        _NodeTemplate('Huruf Hijaiyah & Harakat', false, '14 mnt', 'Pengucapan makhraj dan tanda baca dasar.'),
        _NodeTemplate('Kosakata Harian (Mufradat)', false, '16 mnt', 'Kumpulan kata benda dan kata kerja sehari-hari.'),
        _NodeTemplate("Isim, Fi'il & Huruf (Nahwu)", true, '2 mnt', "Video ringkas membedakan Isim, Fi'il, Huruf, dan bedah kalimat bahasa Arab."),
        _NodeTemplate('Perubahan Kata (Sharaf Dasar)', false, '20 mnt', 'Pola dasar tasrif untuk kata kerja lampau dan kini.'),
        _NodeTemplate('Percakapan & Hiwar', false, '22 mnt', 'Latihan dialog perkenalan dan aktivitas harian.'),
      ],
      'Bahasa Mandarin': const [
        _NodeTemplate('Pinyin & 4 Nada Dasar', false, '15 mnt', 'Pelafalan intonasi Mandarin agar makna tidak tertukar.'),
        _NodeTemplate('Salam & Perkenalan (你好)', true, '2 mnt', 'Video ringkas sapaan Nǐ hǎo/Nín hǎo, perkenalan Wǒ jiào, ungkapan sopan, dan tips nada.'),
        _NodeTemplate('Angka & Tanggal', false, '16 mnt', 'Menyebutkan angka, jam, hari, dan bulan.'),
        _NodeTemplate('Goresan Hanzi (汉字)', false, '20 mnt', 'Urutan goresan dasar untuk menulis aksara Hanzi.'),
        _NodeTemplate('Dialog HSK 1 Dasar', false, '24 mnt', 'Percakapan singkat untuk pemula tingkat HSK 1.'),
      ],
      'Rekayasa Perangkat Lunak (RPL)': const [
        _NodeTemplate('Git & Version Control', false, '15 mnt', 'Alur branch, pull, commit, dan push kolaborasi tim.'),
        _NodeTemplate('Database & Query SQL', false, '20 mnt', 'Relasi tabel dan query SELECT, WHERE, JOIN dasar.'),
        _NodeTemplate('Konsep OOP & Class', true, '2 mnt', 'Video ringkas Class vs Object dan 4 pilar OOP (Encapsulation, Inheritance, Polymorphism, Abstraction).'),
        _NodeTemplate('Dasar UI/UX & Wireframe', false, '18 mnt', 'Hierarki visual, user flow, dan prinsip aksesibilitas.'),
        _NodeTemplate('REST API & Deployment', false, '25 mnt', 'Integrasi endpoint JSON dan rilis aplikasi ke server.'),
      ],
      'Informatika': const [
        _NodeTemplate('Berpikir Komputasional', false, '12 mnt', 'Dekomposisi masalah, pola, abstraksi, dan algoritma.'),
        _NodeTemplate('Algoritma & Flowchart', false, '16 mnt', 'Menyusun langkah logis dengan percabangan dan perulangan.'),
        _NodeTemplate('Struktur Data Dasar', true, '2 mnt', 'Video ringkas memahami Array, Stack (LIFO), Queue (FIFO), dan Map (Key-Value).'),
        _NodeTemplate('Jaringan & Internet', false, '18 mnt', 'Cara kerja IP address, DNS, dan protokol HTTP.'),
        _NodeTemplate('Keamanan Digital', false, '22 mnt', 'Melindungi akun, sandi, dan data pribadi.'),
      ],
      'Ekonomi & Statistika': const [
        _NodeTemplate('Permintaan & Penawaran', false, '14 mnt', 'Hukum permintaan, penawaran, dan kurva pasar.'),
        _NodeTemplate('Keseimbangan Pasar', false, '16 mnt', 'Menentukan harga dan kuantitas ekuilibrium.'),
        _NodeTemplate('Mean, Median & Modus', true, '2 mnt', 'Video ringkas memahami Mean, Median, Modus, pengaruh outlier, dan data berkelompok.'),
        _NodeTemplate('Simpangan Baku & Data', false, '22 mnt', 'Mengukur sebaran data menggunakan varians dan deviasi.'),
        _NodeTemplate('Inflasi & Kebijakan', false, '24 mnt', 'Dampak inflasi dan instrumen kebijakan moneter.'),
      ],
      'Seni & Desain': const [
        _NodeTemplate('Unsur & Prinsip Desain', false, '12 mnt', 'Titik, garis, bentuk, ruang, dan keseimbangan.'),
        _NodeTemplate('Teori & Harmoni Warna', false, '15 mnt', 'Aturan warna 60-30-10 dan kontras aksesibilitas.'),
        _NodeTemplate('Tipografi & Hierarki', true, '2 mnt', 'Video ringkas memahami keluarga font, 3 tingkat hierarki visual, whitespace, dan aturan 2 font.'),
        _NodeTemplate('Komposisi & Grid', false, '20 mnt', 'Menata elemen dengan grid dan whitespace rapi.'),
        _NodeTemplate('Portofolio Visual', false, '22 mnt', 'Menyusun karya desain menjadi presentasi profesional.'),
      ],
      'Sejarah & Budaya': const [
        _NodeTemplate('Konsep Ruang & Waktu', false, '12 mnt', 'Pendekatan diakronik dan sinkronik dalam sejarah.'),
        _NodeTemplate('Peradaban Nusantara', false, '18 mnt', 'Kerajaan maritim dan agraris di kepulauan Indonesia.'),
        _NodeTemplate('Era Pergerakan Nasional', true, '2 mnt', 'Video ringkas memahami Budi Utomo (1908), Sarekat Islam, Indische Partij, dan Sumpah Pemuda (1928).'),
        _NodeTemplate('Proklamasi & Reformasi', false, '22 mnt', 'Dinamika politik dan sosial Indonesia modern.'),
        _NodeTemplate('Warisan Budaya Dunia', false, '24 mnt', 'Pelestarian tradisi dan identitas budaya bangsa.'),
      ],
    };

    return map[subject] ??
        [
          _NodeTemplate('Pengantar $subject', false, '12 mnt', 'Dasar-dasar konsep utama yang wajib dikuasai.'),
          const _NodeTemplate('Konsep Inti', false, '16 mnt', 'Memahami hubungan antar konsep penting.'),
          const _NodeTemplate('Studi Kasus & Video', true, '20 mnt', 'Pembahasan contoh penerapan nyata.'),
          const _NodeTemplate('Analisis Lanjutan', false, '22 mnt', 'Membedah masalah kompleks secara bertahap.'),
          const _NodeTemplate('Latihan Terpadu', false, '25 mnt', 'Evaluasi mandiri seluruh materi bab.'),
        ];
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final mapArgs = args is Map<String, dynamic> ? args : null;
    final subjectTitle = (mapArgs?['title'] as String?) ?? 'Matematika';
    final pose = (mapArgs?['pose'] as AruPose?) ?? AruPose.math;
    final routeAccent = mapArgs?['accent'] as Color?;
    final meta = _metaForSubject(subjectTitle);

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final accent = routeAccent ?? state.accentColor;
        final darkAccent = Color.lerp(accent, Colors.black, 0.30)!;
        final templates = _buildTemplatesForSubject(subjectTitle);
        final useRemoteCatalog = _remoteNodes.length > templates.length;
        final availableLevels = <String>{
          'Semua',
          for (final rn in _remoteNodes)
            if (rn.levelGroup.trim().isNotEmpty) rn.levelGroup.trim(),
        }.toList();
        final filteredRemoteNodes = useRemoteCatalog
            ? _remoteNodes
                .where((rn) =>
                    _selectedLevelFilter == 'Semua' ||
                    rn.levelGroup.trim() == _selectedLevelFilter)
                .toList()
            : const <RemotePathNode>[];

        final totalCount = useRemoteCatalog ? _remoteNodes.length : templates.length;
        final masteredSet = state.masteredNodesBySubject[subjectTitle] ?? <int>{};
        final masteredCount = masteredSet.length.clamp(0, totalCount);
        final progress = state.subjectProgress(subjectTitle, totalNodes: totalCount);
        final pct = (progress * 100).round();
        final xp = masteredCount * 50;
        final isCertUnlocked = state.completedSubjects.contains(subjectTitle) ||
            masteredCount >= totalCount;

        int firstUnmastered = -1;
        final displayedLength = useRemoteCatalog ? filteredRemoteNodes.length : templates.length;
        for (var i = 0; i < displayedLength; i++) {
          if (!state.isNodeMastered(subjectTitle, i)) {
            firstUnmastered = i;
            break;
          }
        }

        final nodes = useRemoteCatalog
            ? <_PathNode>[
                for (var i = 0; i < filteredRemoteNodes.length; i++)
                  _PathNode(
                    index: i,
                    remoteLessonId: filteredRemoteNodes[i].id,
                    title: filteredRemoteNodes[i].title,
                    summary: filteredRemoteNodes[i].subtitle,
                    subtitle: filteredRemoteNodes[i].status == 'mastered' ||
                            state.isNodeMastered(subjectTitle, i)
                        ? 'Mastered'
                        : '${filteredRemoteNodes[i].subtitle} • +${filteredRemoteNodes[i].xpReward} XP',
                    status: filteredRemoteNodes[i].status == 'mastered' ||
                            state.isNodeMastered(subjectTitle, i)
                        ? MasteryStatus.mastered
                        : MasteryStatus.active,
                    isVideoLesson: filteredRemoteNodes[i].isVideoLesson,
                    duration: filteredRemoteNodes[i].isVideoLesson ? '2 mnt' : '10 mnt',
                  ),
              ]
            : <_PathNode>[
                for (var i = 0; i < templates.length; i++)
                  _PathNode(
                    index: i,
                    remoteLessonId: i < _remoteNodes.length ? _remoteNodes[i].id : null,
                    title: templates[i].title,
                    summary: templates[i].summary,
                    subtitle: state.isNodeMastered(subjectTitle, i)
                        ? 'Mastered'
                        : (i == firstUnmastered ? 'Lanjut Belajar' : 'Terkunci'),
                    status: state.isNodeMastered(subjectTitle, i)
                        ? MasteryStatus.mastered
                        : (i == firstUnmastered ? MasteryStatus.active : MasteryStatus.locked),
                    isVideoLesson: templates[i].isVideoLesson,
                    duration: templates[i].duration,
                  ),
              ];

        final activeNode = nodes.isNotEmpty
            ? (firstUnmastered >= 0 && firstUnmastered < nodes.length
                ? nodes[firstUnmastered]
                : nodes.last)
            : _PathNode(
                index: 0,
                remoteLessonId: null,
                title: templates.first.title,
                summary: templates.first.summary,
                subtitle: 'Lanjut Belajar',
                status: MasteryStatus.active,
                isVideoLesson: templates.first.isVideoLesson,
                duration: templates.first.duration,
              );

        return Scaffold(
          backgroundColor: const Color(0xFFF6F7FB),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.only(bottom: 100),
                children: [
                  // 1. Subject-themed illustrated hero header + unified Mastery Progress glass card
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [darkAccent, accent],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -18,
                          top: 18,
                          child: Icon(
                            meta.$3,
                            size: 168,
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _GlassIconButton(
                                      icon: Icons.chevron_left_rounded,
                                      onTap: () => Navigator.pop(context),
                                    ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 11,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(999),
                                        border: Border.all(
                                          color: Colors.white.withValues(alpha: 0.24),
                                        ),
                                      ),
                                      child: Text(
                                        '${meta.$1} • ${templates.length} Bab',
                                        style: ScryblTypography.body(
                                          11,
                                          weight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    _GlassIconButton(
                                      icon: Icons.bookmark_border_rounded,
                                      onTap: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('$subjectTitle disimpan ke Bookmark.'),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Container(
                                      width: 58,
                                      height: 58,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.94),
                                        borderRadius: BorderRadius.circular(18),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(alpha: 0.14),
                                            blurRadius: 12,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Icon(meta.$3, size: 30, color: accent),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            subjectTitle,
                                            style: ScryblTypography.display(20, color: Colors.white),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            meta.$2,
                                            style: ScryblTypography.body(
                                              12,
                                              color: Colors.white.withValues(alpha: 0.88),
                                              height: 1.35,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                // Glass Mastery Progress Card
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 54,
                                        height: 54,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            CircularProgressIndicator(
                                              value: progress.clamp(0.0, 1.0),
                                              strokeWidth: 5.5,
                                              strokeCap: StrokeCap.round,
                                              backgroundColor: Colors.white.withValues(alpha: 0.24),
                                              valueColor: const AlwaysStoppedAnimation(Colors.white),
                                            ),
                                            Text(
                                              '$pct%',
                                              style: ScryblTypography.body(
                                                12.5,
                                                weight: FontWeight.w800,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  'Mastery Progress',
                                                  style: ScryblTypography.display(
                                                    14.5,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const Spacer(),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 9,
                                                    vertical: 3,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFFFBBF24),
                                                    borderRadius: BorderRadius.circular(999),
                                                  ),
                                                  child: Text(
                                                    '$xp XP',
                                                    style: ScryblTypography.body(
                                                      11,
                                                      weight: FontWeight.w800,
                                                      color: const Color(0xFF78350F),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              '$masteredCount dari ${templates.length} bab selesai',
                                              style: ScryblTypography.body(
                                                11.5,
                                                color: Colors.white.withValues(alpha: 0.90),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(999),
                                              child: LinearProgressIndicator(
                                                value: progress.clamp(0.0, 1.0),
                                                minHeight: 5.5,
                                                backgroundColor:
                                                    Colors.white.withValues(alpha: 0.25),
                                                valueColor:
                                                    const AlwaysStoppedAnimation(Colors.white),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isCertUnlocked) ...[
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(context, ScryblRoutes.certificates),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: ScryblColors.successBg,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: ScryblColors.successBorder),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.workspace_premium_rounded,
                                    color: ScryblColors.successInk,
                                    size: 26,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Sertifikat $subjectTitle Terbuka!',
                                          style: ScryblTypography.body(
                                            13,
                                            weight: FontWeight.w800,
                                            color: ScryblColors.successInk,
                                          ),
                                        ),
                                        Text(
                                          'Ketuk untuk lihat & simpan sertifikat PNG ke Galeri.',
                                          style: ScryblTypography.body(
                                            11.5,
                                            color: ScryblColors.successInk,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    color: ScryblColors.successInk,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Alur Belajar',
                              style: ScryblTypography.display(15.5, color: ScryblColors.ink),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '$masteredCount/$totalCount Bab',
                                style: ScryblTypography.body(
                                  11,
                                  weight: FontWeight.w800,
                                  color: accent,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (useRemoteCatalog && availableLevels.length > 1) ...[
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                for (final lvl in availableLevels)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: ChoiceChip(
                                      label: Text(lvl),
                                      selected: _selectedLevelFilter == lvl,
                                      onSelected: (_) => setState(() {
                                        _selectedLevelFilter = lvl;
                                        _expandedNodeIndex = null;
                                      }),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 14),

                        // Expandable Vertical Timeline Nodes
                        for (var i = 0; i < nodes.length; i++)
                          _TimelineRow(
                            node: nodes[i],
                            displayIndex: i + 1,
                            isLast: i == nodes.length - 1,
                            activeColor: accent,
                            isExpanded: (_expandedNodeIndex ?? firstUnmastered) == i,
                            onToggleExpand: () {
                              setState(() {
                                final cur = _expandedNodeIndex ?? firstUnmastered;
                                _expandedNodeIndex = cur == i ? -1 : i;
                              });
                            },
                            onStart: () => _openNode(context, nodes[i], subjectTitle, pose),
                          ),

                        const SizedBox(height: 10),
                        // Final Boss Card
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, ScryblRoutes.examSimulator),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: ScryblColors.ink,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: const Color(0xFF6366F1).withValues(alpha: 0.40),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: ScryblColors.ink.withValues(alpha: 0.20),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 54,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF59E0B),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.emoji_events_rounded,
                                    size: 28,
                                    color: Color(0xFF78350F),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'FINAL BOSS • UJIAN AKHIR',
                                        style: ScryblTypography.body(
                                          10.5,
                                          weight: FontWeight.w800,
                                          color: const Color(0xFFFCD34D),
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        'Evaluasi $subjectTitle',
                                        style: ScryblTypography.display(15.5, color: Colors.white),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        isCertUnlocked
                                            ? 'Semua bab tuntas! Uji skormu sekarang.'
                                            : 'Selesaikan ${templates.length - masteredCount} bab lagi untuk sertifikat.',
                                        style: ScryblTypography.body(
                                          11.5,
                                          color: const Color(0xFFC7D2FE),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: Colors.white70,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Sticky bottom CTA bar
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    12,
                    16,
                    MediaQuery.of(context).padding.bottom + 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.96),
                    border: const Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.ink.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () => _openNode(context, activeNode, subjectTitle, pose),
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              isCertUnlocked
                                  ? 'Ulas Kembali — ${activeNode.title}'
                                  : 'Lanjut Belajar — Bab ${activeNode.index + 1} • ${activeNode.title}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ScryblTypography.body(
                                13,
                                weight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openNode(BuildContext context, _PathNode n, String subjectTitle, AruPose pose) {
    if (n.status == MasteryStatus.locked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selesaikan bab sebelumnya untuk membuka "${n.title}".')),
      );
      return;
    }
    ScryblAppState.instance.setLastOpenedLesson(subjectTitle, n.title);
    if (n.isVideoLesson) {
      Navigator.pushNamed(
        context,
        ScryblRoutes.videoLesson,
        arguments: {
          'title': n.title,
          'subject': subjectTitle,
          'nodeIndex': n.index,
          if (n.remoteLessonId != null) 'lessonId': n.remoteLessonId,
        },
      );
    } else {
      Navigator.pushNamed(
        context,
        ScryblRoutes.textLesson,
        arguments: {
          'title': n.title,
          'subject': subjectTitle,
          'nodeIndex': n.index,
          'pose': pose,
          if (n.remoteLessonId != null) 'lessonId': n.remoteLessonId,
        },
      );
    }
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
        ),
        child: Icon(icon, size: 21, color: Colors.white),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.node,
    required this.displayIndex,
    required this.isLast,
    required this.activeColor,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onStart,
  });

  final _PathNode node;
  final int displayIndex;
  final bool isLast;
  final Color activeColor;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final isMastered = node.status == MasteryStatus.mastered;
    final isActive = node.status == MasteryStatus.active;
    final isLocked = node.status == MasteryStatus.locked;

    final Color orbColor = isMastered
        ? ScryblColors.success
        : isActive
            ? activeColor
            : const Color(0xFFE2E8F0);
    final Color pillBg = isMastered
        ? ScryblColors.successBg
        : isActive
            ? activeColor.withValues(alpha: 0.12)
            : const Color(0xFFF1F5F9);
    final Color pillFg = isMastered
        ? ScryblColors.successInk
        : isActive
            ? activeColor
            : ScryblColors.inkMuted;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 48,
            child: Column(
              children: [
                GestureDetector(
                  onTap: onStart,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: orbColor,
                      border: Border.all(
                        color: isActive ? Colors.white : Colors.transparent,
                        width: 2.5,
                      ),
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: activeColor.withValues(alpha: 0.34),
                                blurRadius: 12,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: isMastered
                        ? const Icon(Icons.check_rounded, size: 22, color: Colors.white)
                        : isActive
                            ? Icon(
                                node.isVideoLesson
                                    ? Icons.play_arrow_rounded
                                    : Icons.menu_book_rounded,
                                size: 22,
                                color: Colors.white,
                              )
                            : Text(
                                '$displayIndex',
                                style: ScryblTypography.display(
                                  15,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 3,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isMastered ? ScryblColors.success : const Color(0xFFCBD5E1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: isLocked ? onStart : onToggleExpand,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isLocked ? const Color(0xFFF8FAFC) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isActive
                          ? activeColor.withValues(alpha: 0.50)
                          : const Color(0xFFE6EBF3),
                      width: isActive ? 1.4 : 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.ink.withValues(alpha: isActive ? 0.06 : 0.025),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              node.title,
                              style: ScryblTypography.body(
                                13.8,
                                weight: FontWeight.w700,
                                color: isLocked ? ScryblColors.inkMuted : ScryblColors.ink,
                              ),
                            ),
                          ),
                          Icon(
                            isLocked
                                ? Icons.lock_outline_rounded
                                : isExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.chevron_right_rounded,
                            size: 19,
                            color: isActive ? activeColor : ScryblColors.inkMuted,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                            decoration: BoxDecoration(
                              color: pillBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              node.subtitle,
                              style: ScryblTypography.body(
                                10.5,
                                weight: FontWeight.w700,
                                color: pillFg,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            node.duration,
                            style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                          ),
                          const Spacer(),
                          Text(
                            '+50 XP',
                            style: ScryblTypography.body(
                              10.5,
                              weight: FontWeight.w700,
                              color: isLocked ? ScryblColors.inkMuted : const Color(0xFFD97706),
                            ),
                          ),
                        ],
                      ),
                      if (isExpanded && !isLocked) ...[
                        const SizedBox(height: 10),
                        Text(
                          node.summary,
                          style: ScryblTypography.body(
                            12,
                            color: ScryblColors.inkSecondary,
                            height: 1.38,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.icon(
                            onPressed: onStart,
                            style: FilledButton.styleFrom(
                              backgroundColor: isMastered ? ScryblColors.success : activeColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: Icon(
                              node.isVideoLesson
                                  ? Icons.play_arrow_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 16,
                            ),
                            label: Text(
                              isMastered ? 'Ulas Kembali' : 'Mulai Bab',
                              style: ScryblTypography.body(
                                12,
                                weight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NodeTemplate {
  const _NodeTemplate(this.title, this.isVideoLesson, this.duration, this.summary);

  final String title;
  final bool isVideoLesson;
  final String duration;
  final String summary;
}

class _PathNode {
  const _PathNode({
    required this.index,
    required this.title,
    required this.summary,
    required this.subtitle,
    required this.status,
    required this.isVideoLesson,
    required this.duration,
    this.remoteLessonId,
  });

  final int index;
  final String title;
  final String summary;
  final String subtitle;
  final MasteryStatus status;
  final bool isVideoLesson;
  final String duration;
  final String? remoteLessonId;
}
