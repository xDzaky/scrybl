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
      'Bahasa Arab': const [
        _PathNode('Huruf Hijaiyah & Harakat', 'Mastered', MasteryStatus.mastered, false, '14 mnt'),
        _PathNode('Kosakata Harian (Mufradat)', 'Lanjut Belajar', MasteryStatus.active, false, '16 mnt'),
        _PathNode('Isim, Fi\'il & Huruf (Nahwu)', 'Terkunci', MasteryStatus.locked, true, '18 mnt'),
        _PathNode('Perubahan Kata (Sharaf Dasar)', 'Terkunci', MasteryStatus.locked, false, '20 mnt'),
        _PathNode('Percakapan & Hiwar', 'Terkunci', MasteryStatus.locked, false, '22 mnt'),
      ],
      'Bahasa Mandarin': const [
        _PathNode('Pinyin & 4 Nada Dasar', 'Mastered', MasteryStatus.mastered, false, '15 mnt'),
        _PathNode('Salam & Perkenalan (你好)', 'Lanjut Belajar', MasteryStatus.active, true, '14 mnt'),
        _PathNode('Angka & Tanggal', 'Terkunci', MasteryStatus.locked, false, '16 mnt'),
        _PathNode('Goresan Hanzi (汉字)', 'Terkunci', MasteryStatus.locked, false, '20 mnt'),
        _PathNode('Dialog HSK 1 Dasar', 'Terkunci', MasteryStatus.locked, false, '24 mnt'),
      ],
      'Rekayasa Perangkat Lunak (RPL)': const [
        _PathNode('Git & Version Control', 'Mastered', MasteryStatus.mastered, false, '15 mnt'),
        _PathNode('Database & Query SQL', 'Review Needed', MasteryStatus.reviewNeeded, false, '20 mnt'),
        _PathNode('Konsep OOP & Class', 'Lanjut Belajar', MasteryStatus.active, true, '22 mnt'),
        _PathNode('Dasar UI/UX & Wireframe', 'Terkunci', MasteryStatus.locked, false, '18 mnt'),
        _PathNode('REST API & Deployment', 'Terkunci', MasteryStatus.locked, false, '25 mnt'),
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
          // Header card warna solid (tanpa gradien) sesuai warna mapel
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
                        style: ScryblTypography.body(12, color: Colors.white.withValues(alpha: 0.90)),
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
          const SizedBox(height: 20),
          // Timeline vertikal lurus & rapi — garis sejajar node, kartu tersusun seragam tanpa tabrakan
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
                      onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                    ),
                  ),
                  Positioned(
                    top: 38.0 + i * rowHeight - 36,
                    left: cardLeftOffset,
                    right: 0,
                    child: _NodeInfoCard(
                      node: nodes[i],
                      onTap: () => _openNode(context, nodes[i], subjectTitle, pose),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Final Boss Card yang elegan & jelas di bagian bawah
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
                    child: const Icon(Icons.emoji_events_rounded, size: 28, color: Color(0xFF78350F)),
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
  bool shouldRepaint(covariant _VerticalTimelinePainter oldDelegate) => false;
}

class _LevelOrbNode extends StatelessWidget {
  const _LevelOrbNode({
    required this.node,
    required this.index,
    required this.size,
    required this.onTap,
  });

  final _PathNode node;
  final int index;
  final double size;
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
          ScryblColors.primary,
          const Color(0xFF1E3A8A),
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
                color: ScryblColors.primary.withValues(alpha: 0.28),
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
    required this.onTap,
  });

  final _PathNode node;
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
            color: isActive ? ScryblColors.primaryBorder : const Color(0xFFE6EBF3),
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
                          style: ScryblTypography.body(10.5, weight: FontWeight.w700, color: pillFg),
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
                  : (node.isVideoLesson ? Icons.play_circle_outline_rounded : Icons.chevron_right_rounded),
              size: 20,
              color: isActive ? ScryblColors.primary : ScryblColors.inkMuted,
            ),
          ],
        ),
      ),
    );
  }
}
