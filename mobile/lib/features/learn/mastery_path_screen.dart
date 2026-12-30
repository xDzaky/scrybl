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

  List<_NodeTemplate> _buildTemplatesForSubject(String subject) {
    final map = <String, List<_NodeTemplate>>{
      'Matematika': const [
        _NodeTemplate('Aljabar Dasar', false, '15 mnt'),
        _NodeTemplate('Persamaan Kuadrat', false, '20 mnt'),
        _NodeTemplate('Fungsi Kuadrat', true, '2 mnt'),
        _NodeTemplate('Geometri Analitik', false, '22 mnt'),
        _NodeTemplate('Kalkulus Dasar', false, '25 mnt'),
      ],
      'Sains (Fisika & Kimia)': const [
        _NodeTemplate('Besaran & Satuan', false, '12 mnt'),
        _NodeTemplate('Hukum Newton II', false, '18 mnt'),
        _NodeTemplate('Usaha & Energi', true, '20 mnt'),
        _NodeTemplate('Reaksi Kimia Dasar', false, '16 mnt'),
        _NodeTemplate('Stoikiometri', false, '24 mnt'),
      ],
      'Bahasa Indonesia': const [
        _NodeTemplate('Ide Pokok Paragraf', false, '10 mnt'),
        _NodeTemplate('Teks Argumentasi', false, '15 mnt'),
        _NodeTemplate('Kalimat Efektif', false, '14 mnt'),
        _NodeTemplate('Analisis Wacana', true, '20 mnt'),
        _NodeTemplate('Karya Tulis Ilmiah', false, '22 mnt'),
      ],
      'Bahasa Inggris': const [
        _NodeTemplate('Parts of Speech', false, '12 mnt'),
        _NodeTemplate('Present & Past Tenses', false, '18 mnt'),
        _NodeTemplate('Reading Comprehension', true, '20 mnt'),
        _NodeTemplate('Passive Voice', false, '16 mnt'),
        _NodeTemplate('Essay Writing', false, '25 mnt'),
      ],
      'Bahasa Jepang': const [
        _NodeTemplate('Huruf Hiragana', false, '15 mnt'),
        _NodeTemplate('Huruf Katakana', false, '15 mnt'),
        _NodeTemplate('Salam & Perkenalan', true, '12 mnt'),
        _NodeTemplate('Partikel Dasar (は・が・を)', false, '20 mnt'),
        _NodeTemplate('Percakapan Harian N5', false, '22 mnt'),
      ],
      'Bahasa Arab': const [
        _NodeTemplate('Huruf Hijaiyah & Harakat', false, '14 mnt'),
        _NodeTemplate('Kosakata Harian (Mufradat)', false, '16 mnt'),
        _NodeTemplate('Isim, Fi\'il & Huruf (Nahwu)', true, '18 mnt'),
        _NodeTemplate('Perubahan Kata (Sharaf Dasar)', false, '20 mnt'),
        _NodeTemplate('Percakapan & Hiwar', false, '22 mnt'),
      ],
      'Bahasa Mandarin': const [
        _NodeTemplate('Pinyin & 4 Nada Dasar', false, '15 mnt'),
        _NodeTemplate('Salam & Perkenalan (你好)', true, '14 mnt'),
        _NodeTemplate('Angka & Tanggal', false, '16 mnt'),
        _NodeTemplate('Goresan Hanzi (汉字)', false, '20 mnt'),
        _NodeTemplate('Dialog HSK 1 Dasar', false, '24 mnt'),
      ],
      'Rekayasa Perangkat Lunak (RPL)': const [
        _NodeTemplate('Git & Version Control', false, '15 mnt'),
        _NodeTemplate('Database & Query SQL', false, '20 mnt'),
        _NodeTemplate('Konsep OOP & Class', true, '22 mnt'),
        _NodeTemplate('Dasar UI/UX & Wireframe', false, '18 mnt'),
        _NodeTemplate('REST API & Deployment', false, '25 mnt'),
      ],
      'Informatika': const [
        _NodeTemplate('Berpikir Komputasional', false, '12 mnt'),
        _NodeTemplate('Algoritma & Flowchart', false, '16 mnt'),
        _NodeTemplate('Struktur Data Dasar', true, '20 mnt'),
        _NodeTemplate('Jaringan & Internet', false, '18 mnt'),
        _NodeTemplate('Keamanan Digital', false, '22 mnt'),
      ],
      'Ekonomi & Statistika': const [
        _NodeTemplate('Permintaan & Penawaran', false, '14 mnt'),
        _NodeTemplate('Keseimbangan Pasar', false, '16 mnt'),
        _NodeTemplate('Mean, Median & Modus', true, '18 mnt'),
        _NodeTemplate('Simpangan Baku & Data', false, '22 mnt'),
        _NodeTemplate('Inflasi & Kebijakan', false, '24 mnt'),
      ],
      'Seni & Desain': const [
        _NodeTemplate('Unsur & Prinsip Desain', false, '12 mnt'),
        _NodeTemplate('Teori & Harmoni Warna', false, '15 mnt'),
        _NodeTemplate('Tipografi & Hierarki', true, '18 mnt'),
        _NodeTemplate('Komposisi & Grid', false, '20 mnt'),
        _NodeTemplate('Portofolio Visual', false, '22 mnt'),
      ],
      'Sejarah & Budaya': const [
        _NodeTemplate('Konsep Ruang & Waktu', false, '12 mnt'),
        _NodeTemplate('Peradaban Nusantara', false, '18 mnt'),
        _NodeTemplate('Era Pergerakan Nasional', true, '20 mnt'),
        _NodeTemplate('Proklamasi & Reformasi', false, '22 mnt'),
        _NodeTemplate('Warisan Budaya Dunia', false, '24 mnt'),
      ],
    };

    return map[subject] ??
        [
          _NodeTemplate('Pengantar $subject', false, '12 mnt'),
          const _NodeTemplate('Konsep Inti', false, '16 mnt'),
          const _NodeTemplate('Studi Kasus & Video', true, '20 mnt'),
          const _NodeTemplate('Analisis Lanjutan', false, '22 mnt'),
          const _NodeTemplate('Latihan Terpadu', false, '25 mnt'),
        ];
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final mapArgs = args is Map<String, dynamic> ? args : null;
    final subjectTitle = (mapArgs?['title'] as String?) ?? 'Matematika';
    final pose = (mapArgs?['pose'] as AruPose?) ?? AruPose.math;
    final routeAccent = mapArgs?['accent'] as Color?;

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final accent = routeAccent ?? state.accentColor;
        final templates = _buildTemplatesForSubject(subjectTitle);
        final masteredSet = state.masteredNodesBySubject[subjectTitle] ?? <int>{};
        final masteredCount = masteredSet.length.clamp(0, templates.length);
        final progress = state.subjectProgress(subjectTitle, totalNodes: templates.length);
        final pct = (progress * 100).round();
        final xp = masteredCount * 50;
        final isCertUnlocked = state.completedSubjects.contains(subjectTitle) ||
            masteredCount >= templates.length;

        // Hitung status dinamis: mastered -> pertama belum mastered = active -> sisanya locked
        int firstUnmastered = -1;
        for (var i = 0; i < templates.length; i++) {
          if (!state.isNodeMastered(subjectTitle, i)) {
            firstUnmastered = i;
            break;
          }
        }

        final nodes = <_PathNode>[
          for (var i = 0; i < templates.length; i++)
            _PathNode(
              index: i,
              remoteLessonId: i < _remoteNodes.length ? _remoteNodes[i].id : null,
              title: templates[i].title,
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

        const nodeSize = 54.0;
        const nodeCenterX = nodeSize / 2;
        const rowHeight = 96.0;
        const cardLeftOffset = nodeSize + 16.0;

        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          appBar: AppBar(
            title: Text(subjectTitle),
            actions: [
              IconButton(
                tooltip: 'Simpan ke Bookmark',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$subjectTitle disimpan ke Bookmark.')),
                  );
                },
                icon: const Icon(Icons.bookmark_border_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 36),
            children: [
              // Header card warna solid sesuai warna mapel / tema aktif
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.22),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: progress.clamp(0.0, 1.0),
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                            backgroundColor: Colors.white.withValues(alpha: 0.25),
                            valueColor: const AlwaysStoppedAnimation(Colors.white),
                          ),
                          Text(
                            '$pct%',
                            style: ScryblTypography.body(
                              13,
                              weight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Mastery Progress',
                                style: ScryblTypography.display(15.5, color: Colors.white),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.20),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  '$xp XP',
                                  style: ScryblTypography.body(
                                    11.5,
                                    weight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$masteredCount dari ${templates.length} bab selesai',
                            style: ScryblTypography.body(
                              12,
                              color: Colors.white.withValues(alpha: 0.90),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: progress.clamp(0.0, 1.0),
                              minHeight: 6,
                              backgroundColor: Colors.white.withValues(alpha: 0.24),
                              valueColor: const AlwaysStoppedAnimation(Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (isCertUnlocked) ...[
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, ScryblRoutes.certificates),
                  child: Container(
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
                        const Icon(Icons.chevron_right_rounded, color: ScryblColors.successInk),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              SizedBox(
                height: (nodes.length - 1) * rowHeight + 80,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _VerticalTimelinePainter(
                          count: nodes.length,
                          centerX: nodeCenterX,
                          startY: 38.0,
                          rowHeight: rowHeight,
                          statuses: nodes.map((n) => n.status).toList(),
                        ),
                      ),
                    ),
                    for (var i = 0; i < nodes.length; i++) ...[
                      Positioned(
                        left: 0,
                        top: 38.0 + i * rowHeight - (nodeSize / 2),
                        child: _LevelOrbNode(
                          node: nodes[i],
                          index: i + 1,
                          size: nodeSize,
                          activeColor: accent,
                          onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                        ),
                      ),
                      Positioned(
                        top: 38.0 + i * rowHeight - 36,
                        left: cardLeftOffset,
                        right: 0,
                        child: _NodeInfoCard(
                          node: nodes[i],
                          activeColor: accent,
                          onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                        ),
                      ),
                    ],
                  ],
                ),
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
                    border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.40)),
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
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF59E0B),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.32),
                              blurRadius: 10,
                            ),
                          ],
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
                              style: ScryblTypography.display(16, color: Colors.white),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isCertUnlocked
                                  ? 'Semua bab tuntas! Uji skormu sekarang.'
                                  : 'Selesaikan ${templates.length - masteredCount} bab lagi untuk sertifikat.',
                              style: ScryblTypography.body(11.5, color: const Color(0xFFC7D2FE)),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white70),
                    ],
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

class _NodeTemplate {
  const _NodeTemplate(this.title, this.isVideoLesson, this.duration);

  final String title;
  final bool isVideoLesson;
  final String duration;
}

class _PathNode {
  const _PathNode({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.isVideoLesson,
    required this.duration,
    this.remoteLessonId,
  });

  final int index;
  final String title;
  final String subtitle;
  final MasteryStatus status;
  final bool isVideoLesson;
  final String duration;
  final String? remoteLessonId;
}

class _VerticalTimelinePainter extends CustomPainter {
  _VerticalTimelinePainter({
    required this.count,
    required this.centerX,
    required this.startY,
    required this.rowHeight,
    required this.statuses,
  });

  final int count;
  final double centerX;
  final double startY;
  final double rowHeight;
  final List<MasteryStatus> statuses;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < count - 1; i++) {
      final y0 = startY + i * rowHeight;
      final y1 = startY + (i + 1) * rowHeight;
      final isDone = statuses[i] == MasteryStatus.mastered;
      final isReview = statuses[i] == MasteryStatus.reviewNeeded;

      if (isDone || isReview) {
        final paint = Paint()
          ..strokeWidth = 4.0
          ..strokeCap = StrokeCap.round
          ..color = isDone ? ScryblColors.success : ScryblColors.warning;
        canvas.drawLine(Offset(centerX, y0), Offset(centerX, y1), paint);
      } else {
        final dashPaint = Paint()
          ..strokeWidth = 3.0
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFFCBD5E1);
        double y = y0;
        const dashLen = 6.0;
        const gapLen = 7.0;
        while (y < y1) {
          final end = (y + dashLen).clamp(y0, y1);
          canvas.drawLine(Offset(centerX, y), Offset(centerX, end), dashPaint);
          y += dashLen + gapLen;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VerticalTimelinePainter oldDelegate) {
    if (oldDelegate.statuses.length != statuses.length) return true;
    for (var i = 0; i < statuses.length; i++) {
      if (oldDelegate.statuses[i] != statuses[i]) return true;
    }
    return false;
  }
}

class _LevelOrbNode extends StatelessWidget {
  const _LevelOrbNode({
    required this.node,
    required this.index,
    required this.size,
    required this.activeColor,
    required this.onTap,
  });

  final _PathNode node;
  final int index;
  final double size;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (Color bgColor, Color lipColor, Widget symbol, bool hasHalo) = switch (node.status) {
      MasteryStatus.mastered => (
          ScryblColors.success,
          const Color(0xFF15803D),
          const Icon(Icons.check_rounded, size: 25, color: Colors.white),
          false,
        ),
      MasteryStatus.reviewNeeded => (
          ScryblColors.warning,
          const Color(0xFFD97706),
          const Icon(Icons.schedule_rounded, size: 23, color: Colors.white),
          false,
        ),
      MasteryStatus.active => (
          activeColor,
          Color.lerp(activeColor, Colors.black, 0.25)!,
          Icon(
            node.isVideoLesson ? Icons.play_arrow_rounded : Icons.menu_book_rounded,
            size: 25,
            color: Colors.white,
          ),
          true,
        ),
      MasteryStatus.locked => (
          const Color(0xFFE2E8F0),
          const Color(0xFFCBD5E1),
          Text(
            '$index',
            style: ScryblTypography.display(16, color: const Color(0xFF64748B)),
          ),
          false,
        ),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bgColor,
          border: Border.all(
            color: hasHalo ? Colors.white : lipColor.withValues(alpha: 0.35),
            width: hasHalo ? 2.5 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: lipColor.withValues(alpha: 0.32),
              blurRadius: 0,
              offset: const Offset(0, 3),
            ),
            if (hasHalo)
              BoxShadow(
                color: activeColor.withValues(alpha: 0.28),
                blurRadius: 14,
                spreadRadius: 2,
              ),
          ],
        ),
        alignment: Alignment.center,
        child: symbol,
      ),
    );
  }
}

class _NodeInfoCard extends StatelessWidget {
  const _NodeInfoCard({
    required this.node,
    required this.activeColor,
    required this.onTap,
  });

  final _PathNode node;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (Color pillBg, Color pillFg) = switch (node.status) {
      MasteryStatus.mastered => (ScryblColors.successBg, ScryblColors.successInk),
      MasteryStatus.reviewNeeded => (ScryblColors.warningBg, ScryblColors.warningInk),
      MasteryStatus.active => (activeColor.withValues(alpha: 0.12), activeColor),
      MasteryStatus.locked => (const Color(0xFFF1F5F9), ScryblColors.inkMuted),
    };

    final isActive = node.status == MasteryStatus.active;
    final isLocked = node.status == MasteryStatus.locked;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        decoration: BoxDecoration(
          color: isLocked ? const Color(0xFFF8FAFC) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isActive ? activeColor.withValues(alpha: 0.45) : const Color(0xFFE6EBF3),
            width: isActive ? 1.4 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: ScryblColors.ink.withValues(alpha: isActive ? 0.06 : 0.03),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    node.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ScryblTypography.body(
                      13.5,
                      weight: FontWeight.w700,
                      color: isLocked ? ScryblColors.inkMuted : ScryblColors.ink,
                    ),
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
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              isLocked
                  ? Icons.lock_outline_rounded
                  : (node.isVideoLesson
                      ? Icons.play_circle_outline_rounded
                      : Icons.chevron_right_rounded),
              size: 20,
              color: isActive ? activeColor : ScryblColors.inkMuted,
            ),
          ],
        ),
      ),
    );
  }
}
