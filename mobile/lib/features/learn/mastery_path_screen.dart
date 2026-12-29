import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/models/learning_models.dart';

class MasteryPathScreen extends StatelessWidget {
  const MasteryPathScreen({super.key});

  List<_PathNode> _buildNodesForSubject(String subject) {
    final map = <String, List<_PathNode>>{
      'Matematika': const [
        _PathNode('Aljabar Dasar', 'Mastered', MasteryStatus.mastered, false, '15 mnt'),
        _PathNode('Persamaan Kuadrat', 'Review Needed', MasteryStatus.reviewNeeded, false, '20 mnt'),
        _PathNode('Fungsi Kuadrat', 'Lanjut Belajar', MasteryStatus.active, true, '18 mnt'),
        _PathNode('Geometri Analitik', 'Terkunci', MasteryStatus.locked, false, '22 mnt'),
        _PathNode('Kalkulus Dasar', 'Terkunci', MasteryStatus.locked, false, '25 mnt'),
      ],
      'Sains (Fisika & Kimia)': const [
        _PathNode('Besaran & Satuan', 'Mastered', MasteryStatus.mastered, false, '12 mnt'),
        _PathNode('Hukum Newton II', 'Review Needed', MasteryStatus.reviewNeeded, false, '18 mnt'),
        _PathNode('Usaha & Energi', 'Lanjut Belajar', MasteryStatus.active, true, '20 mnt'),
        _PathNode('Reaksi Kimia Dasar', 'Terkunci', MasteryStatus.locked, false, '16 mnt'),
        _PathNode('Stoikiometri', 'Terkunci', MasteryStatus.locked, false, '24 mnt'),
      ],
      'Bahasa Indonesia': const [
        _PathNode('Ide Pokok Paragraf', 'Mastered', MasteryStatus.mastered, false, '10 mnt'),
        _PathNode('Teks Argumentasi', 'Mastered', MasteryStatus.mastered, false, '15 mnt'),
        _PathNode('Kalimat Efektif', 'Lanjut Belajar', MasteryStatus.active, false, '14 mnt'),
        _PathNode('Analisis Wacana', 'Terkunci', MasteryStatus.locked, true, '20 mnt'),
        _PathNode('Karya Tulis Ilmiah', 'Terkunci', MasteryStatus.locked, false, '22 mnt'),
      ],
      'Bahasa Inggris': const [
        _PathNode('Parts of Speech', 'Mastered', MasteryStatus.mastered, false, '12 mnt'),
        _PathNode('Present & Past Tenses', 'Review Needed', MasteryStatus.reviewNeeded, false, '18 mnt'),
        _PathNode('Reading Comprehension', 'Lanjut Belajar', MasteryStatus.active, true, '20 mnt'),
        _PathNode('Passive Voice', 'Terkunci', MasteryStatus.locked, false, '16 mnt'),
        _PathNode('Essay Writing', 'Terkunci', MasteryStatus.locked, false, '25 mnt'),
      ],
      'Bahasa Jepang': const [
        _PathNode('Huruf Hiragana', 'Mastered', MasteryStatus.mastered, false, '15 mnt'),
        _PathNode('Huruf Katakana', 'Lanjut Belajar', MasteryStatus.active, false, '15 mnt'),
        _PathNode('Salam & Perkenalan', 'Terkunci', MasteryStatus.locked, true, '12 mnt'),
        _PathNode('Partikel Dasar (は・が・を)', 'Terkunci', MasteryStatus.locked, false, '20 mnt'),
        _PathNode('Percakapan Harian N5', 'Terkunci', MasteryStatus.locked, false, '22 mnt'),
      ],
    };

    return map[subject] ??
        [
          _PathNode('Pengantar $subject', 'Mastered', MasteryStatus.mastered, false, '12 mnt'),
          const _PathNode('Konsep Inti', 'Review Needed', MasteryStatus.reviewNeeded, false, '16 mnt'),
          const _PathNode('Studi Kasus & Video', 'Lanjut Belajar', MasteryStatus.active, true, '20 mnt'),
          const _PathNode('Analisis Lanjutan', 'Terkunci', MasteryStatus.locked, false, '22 mnt'),
          const _PathNode('Latihan Terpadu', 'Terkunci', MasteryStatus.locked, false, '25 mnt'),
        ];
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final mapArgs = args is Map<String, dynamic> ? args : null;
    final subjectTitle = (mapArgs?['title'] as String?) ?? 'Matematika';
    final pose = (mapArgs?['pose'] as AruPose?) ?? AruPose.math;
    final progress = (mapArgs?['progress'] as double?) ?? 0.72;
    final accent = (mapArgs?['accent'] as Color?) ?? ScryblColors.primary;
    final pct = (progress * 100).round();
    final xp = (progress * 1720).round();

    final nodes = _buildNodesForSubject(subjectTitle);
    const rowHeight = 118.0;
    const nodeRadius = 31.0;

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
          // Header card bergradien halus sesuai warna mapel
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent,
                  Color.lerp(accent, ScryblColors.indigo, 0.55) ?? ScryblColors.indigo,
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.24),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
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
                        style: ScryblTypography.body(13, weight: FontWeight.w800, color: Colors.white),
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
                              style: ScryblTypography.body(11.5, weight: FontWeight.w700, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${(progress * 25).round()} dari 25 pelajaran selesai',
                        style: ScryblTypography.body(12, color: Colors.white.withValues(alpha: 0.88)),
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
          const SizedBox(height: 22),
          // Curved S-Path yang mengalir mulus — teks & kartu TIDAK PERNAH menutupi garis
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final leftNodeX = 48.0;
              final rightNodeX = width - 48.0;

              final centers = <Offset>[
                for (var i = 0; i < nodes.length; i++)
                  Offset(i.isEven ? leftNodeX : rightNodeX, 42.0 + i * rowHeight),
              ];

              final totalHeight = (nodes.length - 1) * rowHeight + 92;

              return SizedBox(
                height: totalHeight,
                child: Stack(
                  children: [
                    // Kurva Bézier S halus di belakang node
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _SmoothCurvePathPainter(
                          points: centers,
                          statuses: nodes.map((n) => n.status).toList(),
                        ),
                      ),
                    ),
                    // Setiap baris menempatkan kartu info di SISI KOSONG (berlawanan dengan garis/node)
                    for (var i = 0; i < nodes.length; i++) ...[
                      // Node ikon bundar/squircle di titik kurva
                      Positioned(
                        left: centers[i].dx - nodeRadius,
                        top: centers[i].dy - nodeRadius,
                        child: _LevelOrbNode(
                          node: nodes[i],
                          index: i + 1,
                          onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                        ),
                      ),
                      // Kartu judul & status di sisi yang bersih, jauh dari kurva
                      Positioned(
                        top: centers[i].dy - 36,
                        left: i.isEven ? centers[i].dx + nodeRadius + 16 : 0,
                        right: i.isEven ? 0 : (width - centers[i].dx) + nodeRadius + 16,
                        child: _NodeInfoCard(
                          node: nodes[i],
                          alignEnd: !i.isEven,
                          onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          // Final Boss Card yang elegan & jelas di bagian bawah
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, ScryblRoutes.examSimulator),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [ScryblColors.ink, Color(0xFF312E81)],
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.45)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF312E81).withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFDE68A), Color(0xFFF59E0B)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.emoji_events_rounded, size: 30, color: Color(0xFF78350F)),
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
                          'Selesaikan seluruh bab untuk buka lencana.',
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
  }

  void _openNode(BuildContext context, _PathNode n, String subjectTitle, AruPose pose) {
    if (n.status == MasteryStatus.locked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selesaikan materi sebelumnya untuk membuka "${n.title}".')),
      );
      return;
    }
    if (n.isVideoLesson) {
      Navigator.pushNamed(context, ScryblRoutes.videoLesson);
    } else {
      Navigator.pushNamed(
        context,
        ScryblRoutes.textLesson,
        arguments: {'title': '$subjectTitle • ${n.title}', 'pose': pose},
      );
    }
  }
}

class _PathNode {
  const _PathNode(this.title, this.subtitle, this.status, this.isVideoLesson, this.duration);

  final String title;
  final String subtitle;
  final MasteryStatus status;
  final bool isVideoLesson;
  final String duration;
}

class _SmoothCurvePathPainter extends CustomPainter {
  _SmoothCurvePathPainter({required this.points, required this.statuses});

  final List<Offset> points;
  final List<MasteryStatus> statuses;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final midY = (p0.dy + p1.dy) / 2;

      final path = Path()
        ..moveTo(p0.dx, p0.dy)
        ..cubicTo(p0.dx, midY, p1.dx, midY, p1.dx, p1.dy);

      final isDone = statuses[i] == MasteryStatus.mastered;
      final isReview = statuses[i] == MasteryStatus.reviewNeeded;

      if (isDone || isReview) {
        final paint = Paint()
          ..strokeWidth = 5.0
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDone
                ? const [ScryblColors.success, Color(0xFF0EA5E9)]
                : const [ScryblColors.warning, ScryblColors.primary],
          ).createShader(Rect.fromPoints(p0, p1));
        canvas.drawPath(path, paint);
      } else {
        // Garis putus-putus lembut untuk level yang belum selesai
        final dashPaint = Paint()
          ..strokeWidth = 3.5
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke
          ..color = const Color(0xFFCBD5E1);
        for (final metric in path.computeMetrics()) {
          double dist = 0;
          const dashLen = 8.0;
          const gapLen = 8.0;
          while (dist < metric.length) {
            final end = (dist + dashLen).clamp(0.0, metric.length);
            canvas.drawPath(metric.extractPath(dist, end), dashPaint);
            dist += dashLen + gapLen;
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SmoothCurvePathPainter oldDelegate) => false;
}

class _LevelOrbNode extends StatelessWidget {
  const _LevelOrbNode({
    required this.node,
    required this.index,
    required this.onTap,
  });

  final _PathNode node;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (List<Color> grad, Color lipColor, Widget symbol, bool hasHalo) = switch (node.status) {
      MasteryStatus.mastered => (
          const [Color(0xFF22C55E), Color(0xFF16A34A)],
          const Color(0xFF15803D),
          const Icon(Icons.check_rounded, size: 28, color: Colors.white),
          false,
        ),
      MasteryStatus.reviewNeeded => (
          const [Color(0xFFFBBF24), Color(0xFFF59E0B)],
          const Color(0xFFD97706),
          const Icon(Icons.schedule_rounded, size: 26, color: Colors.white),
          false,
        ),
      MasteryStatus.active => (
          const [ScryblColors.primary, ScryblColors.indigo],
          const Color(0xFF1E3A8A),
          Icon(
            node.isVideoLesson ? Icons.play_arrow_rounded : Icons.menu_book_rounded,
            size: 28,
            color: Colors.white,
          ),
          true,
        ),
      MasteryStatus.locked => (
          const [Color(0xFFF1F5F9), Color(0xFFE2E8F0)],
          const Color(0xFFCBD5E1),
          Text(
            '$index',
            style: ScryblTypography.display(18, color: const Color(0xFF64748B)),
          ),
          false,
        ),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: grad,
          ),
          border: Border.all(
            color: hasHalo ? Colors.white : lipColor.withValues(alpha: 0.4),
            width: hasHalo ? 3 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: lipColor.withValues(alpha: 0.35),
              blurRadius: 0,
              offset: const Offset(0, 4),
            ),
            if (hasHalo)
              BoxShadow(
                color: ScryblColors.primary.withValues(alpha: 0.32),
                blurRadius: 16,
                spreadRadius: 3,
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
    required this.alignEnd,
    required this.onTap,
  });

  final _PathNode node;
  final bool alignEnd;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (Color pillBg, Color pillFg) = switch (node.status) {
      MasteryStatus.mastered => (ScryblColors.successBg, ScryblColors.successInk),
      MasteryStatus.reviewNeeded => (ScryblColors.warningBg, ScryblColors.warningInk),
      MasteryStatus.active => (ScryblColors.primarySoft, ScryblColors.primary),
      MasteryStatus.locked => (const Color(0xFFF1F5F9), ScryblColors.inkMuted),
    };

    final isActive = node.status == MasteryStatus.active;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: node.status == MasteryStatus.locked ? const Color(0xFFF8FAFC) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isActive ? ScryblColors.primaryBorder : const Color(0xFFE6EBF3),
            width: isActive ? 1.4 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: ScryblColors.ink.withValues(alpha: isActive ? 0.06 : 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              node.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: alignEnd ? TextAlign.right : TextAlign.left,
              style: ScryblTypography.body(
                13.5,
                weight: FontWeight.w700,
                color: node.status == MasteryStatus.locked ? ScryblColors.inkMuted : ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!alignEnd) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: pillBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      node.subtitle,
                      style: ScryblTypography.body(10.5, weight: FontWeight.w700, color: pillFg),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    node.duration,
                    style: ScryblTypography.body(10.5, color: ScryblColors.inkMuted),
                  ),
                ] else ...[
                  Text(
                    node.duration,
                    style: ScryblTypography.body(10.5, color: ScryblColors.inkMuted),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: pillBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      node.subtitle,
                      style: ScryblTypography.body(10.5, weight: FontWeight.w700, color: pillFg),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
