import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';

class _MindBranch {
  const _MindBranch({
    required this.title,
    required this.summary,
    required this.children,
    required this.color,
  });

  final String title;
  final String summary;
  final List<String> children;
  final Color color;
}

class MindMapScreen extends StatefulWidget {
  const MindMapScreen({super.key});

  @override
  State<MindMapScreen> createState() => _MindMapScreenState();
}

class _MindMapScreenState extends State<MindMapScreen> {
  String _selectedTopic = 'Persamaan Kuadrat';

  static const _topics = <String, List<_MindBranch>>{
    'Persamaan Kuadrat': [
      _MindBranch(
        title: 'Bentuk Umum',
        summary: 'Persamaan berderajat dua ditulis ax² + bx + c = 0 dengan syarat a ≠ 0.',
        children: ['Koefisien a, b', 'Konstanta c', 'Syarat a ≠ 0'],
        color: Color(0xFF1D4ED8),
      ),
      _MindBranch(
        title: 'Diskriminan (D)',
        summary: 'D = b² − 4ac menentukan banyaknya akar real suatu persamaan kuadrat.',
        children: ['D > 0: 2 akar beda', 'D = 0: akar kembar', 'D < 0: imajiner'],
        color: Color(0xFF059669),
      ),
      _MindBranch(
        title: 'Cara Penyelesaian',
        summary: 'Tiga metode utama mencari nilai x₁ dan x₂.',
        children: ['Pemfaktoran', 'Kuadrat Sempurna', 'Rumus ABC'],
        color: Color(0xFF7C3AED),
      ),
      _MindBranch(
        title: 'Jumlah & Kali Akar',
        summary: 'Hubungan langsung akar-akar dengan koefisien tanpa menghitung akar.',
        children: ['x₁ + x₂ = −b/a', 'x₁ · x₂ = c/a'],
        color: Color(0xFFD97706),
      ),
    ],
    'Git & SQL (RPL)': [
      _MindBranch(
        title: 'Version Control (Git)',
        summary: 'Mencatat riwayat perubahan kode dan kolaborasi tim dengan aman.',
        children: ['git add / commit', 'Branch & Merge', 'Pull Request'],
        color: Color(0xFF0284C7),
      ),
      _MindBranch(
        title: 'Database SQL',
        summary: 'Mengelola data terstruktur dalam tabel yang saling berelasi.',
        children: ['SELECT / WHERE', 'INSERT / UPDATE', 'JOIN Relasi'],
        color: Color(0xFF059669),
      ),
      _MindBranch(
        title: 'OOP Dasar',
        summary: 'Paradigma pemrograman berbasis objek agar kode mudah dirawat.',
        children: ['Class & Object', 'Inheritance', 'Encapsulation'],
        color: Color(0xFF7C3AED),
      ),
    ],
    'Bahasa Arab (Nahwu)': [
      _MindBranch(
        title: 'Pembagian Kata',
        summary: 'Dalam ilmu nahwu, seluruh kata terbagi menjadi tiga jenis utama.',
        children: ['Isim (Kata Benda)', 'Fi\'il (Kata Kerja)', 'Huruf (Sambung)'],
        color: Color(0xFF059669),
      ),
      _MindBranch(
        title: 'Tanda Isim',
        summary: 'Ciri mudah mengenali isim dalam kalimat bahasa Arab.',
        children: ['Berawalan Al (ال)', 'Bertanwin', 'Didahului Huruf Jar'],
        color: Color(0xFF1D4ED8),
      ),
      _MindBranch(
        title: 'Sharaf Dasar',
        summary: 'Perubahan bentuk kata untuk menunjukkan waktu dan pelaku.',
        children: ['Fi\'il Madhi (Lampau)', 'Fi\'il Mudhari\' (Sekarang)', 'Fi\'il Amr (Perintah)'],
        color: Color(0xFFD97706),
      ),
    ],
  };

  void _inspectBranch(_MindBranch b) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: b.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Cabang Konsep',
                style: ScryblTypography.body(11, weight: FontWeight.w700, color: b.color),
              ),
            ),
            const SizedBox(height: 8),
            Text(b.title, style: ScryblTypography.display(18)),
            const SizedBox(height: 6),
            Text(b.summary, style: ScryblTypography.body(13.5, color: ScryblColors.inkSecondary)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: b.children
                  .map(
                    (c) => Chip(
                      label: Text(c, style: ScryblTypography.body(12, weight: FontWeight.w600, color: b.color)),
                      backgroundColor: b.color.withValues(alpha: 0.08),
                      side: BorderSide(color: b.color.withValues(alpha: 0.28)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final branches = _topics[_selectedTopic]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(title: Text(ScryblStrings.t('Mind Map Bab Otomatis'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _topics.keys.map((topic) {
                final selected = topic == _selectedTopic;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(topic),
                    selected: selected,
                    selectedColor: ScryblColors.primary,
                    labelStyle: ScryblTypography.body(
                      12.5,
                      weight: FontWeight.w700,
                      color: selected ? Colors.white : ScryblColors.inkSecondary,
                    ),
                    onSelected: (_) => setState(() => _selectedTopic = topic),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          // Pusat Peta Konsep
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              decoration: BoxDecoration(
                color: ScryblColors.ink,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: ScryblColors.ink.withValues(alpha: 0.18),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'KONSEP UTAMA',
                    style: ScryblTypography.body(
                      10,
                      weight: FontWeight.w800,
                      color: const Color(0xFF93C5FD),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _selectedTopic,
                    style: ScryblTypography.display(17, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          // Batang penghubung & cabang-cabang interaktif
          for (var i = 0; i < branches.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 34,
                  height: 112,
                  child: CustomPaint(
                    painter: _BranchConnectorPainter(
                      color: branches[i].color,
                      isLast: i == branches.length - 1,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _inspectBranch(branches[i]),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: branches[i].color.withValues(alpha: 0.30),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ScryblColors.ink.withValues(alpha: 0.03),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: branches[i].color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    branches[i].title,
                                    style: ScryblTypography.display(
                                      14.5,
                                      color: ScryblColors.ink,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.open_in_new_rounded,
                                  size: 16,
                                  color: branches[i].color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: branches[i].children
                                  .map(
                                    (c) => Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 9,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: branches[i].color.withValues(alpha: 0.09),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        c,
                                        style: ScryblTypography.body(
                                          11,
                                          weight: FontWeight.w600,
                                          color: branches[i].color,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          Center(
            child: Text(
              'Ketuk cabang mana pun untuk melihat penjelasan lengkapnya.',
              style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchConnectorPainter extends CustomPainter {
  _BranchConnectorPainter({required this.color, required this.isLast});

  final Color color;
  final bool isLast;

  @override
  void paint(Canvas canvas, Size size) {
    final trunkPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final branchPaint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      const Offset(12, 0),
      Offset(12, isLast ? 42 : size.height),
      trunkPaint,
    );

    final curve = Path()
      ..moveTo(12, 22)
      ..quadraticBezierTo(12, 42, size.width, 42);
    canvas.drawPath(curve, branchPaint);
  }

  @override
  bool shouldRepaint(covariant _BranchConnectorPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isLast != isLast;
}
