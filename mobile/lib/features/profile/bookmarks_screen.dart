import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  String _filter = 'Semua';

  final List<({String category, String subject, String title, String preview, AruPose pose})> _items = [
    (
      category: 'Rumus',
      subject: 'Matematika',
      title: 'Rumus Diskriminan Persamaan Kuadrat',
      preview: 'D = b² − 4ac. Jika D = 0 memiliki satu akar kembar.',
      pose: AruPose.math,
    ),
    (
      category: 'Materi Teks',
      subject: 'Sains',
      title: 'Hukum Newton II (Gaya & Percepatan)',
      preview: 'F = m × a. Pastikan satuan massa diubah ke kilogram.',
      pose: AruPose.science,
    ),
    (
      category: 'Materi Teks',
      subject: 'Bahasa & Literasi',
      title: 'Membedakan Fakta & Opini',
      preview: 'Fakta didukung data terukur dan dapat diverifikasi.',
      pose: AruPose.language,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _filter == 'Semua'
        ? _items
        : _items.where((i) => i.category == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmark Materi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            children: ['Semua', 'Materi Teks', 'Rumus'].map((f) {
              final sel = f == _filter;
              return ChoiceChip(
                label: Text(f),
                selected: sel,
                onSelected: (_) => setState(() => _filter = f),
                selectedColor: ScryblColors.primarySoft,
                labelStyle: ScryblTypography.body(
                  12,
                  weight: FontWeight.w600,
                  color: sel ? ScryblColors.primary : ScryblColors.inkSecondary,
                ),
                side: BorderSide(color: sel ? ScryblColors.primaryBorder : ScryblColors.border),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            const ScryblEmptyState(
              icon: Icons.bookmark_border_rounded,
              title: 'Tidak Ada Bookmark',
              description: 'Belum ada materi tersimpan di kategori ini.',
            )
          else
            ...filtered.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ScryblCard(
                  onTap: () => Navigator.pushNamed(
                    context,
                    ScryblRoutes.textLesson,
                    arguments: {'title': item.subject, 'pose': item.pose},
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ScryblPill(label: item.category),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(item.subject, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                          ),
                          IconButton(
                            tooltip: 'Hapus bookmark',
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.bookmark_remove_outlined, size: 20, color: ScryblColors.inkMuted),
                            onPressed: () => setState(() => _items.remove(item)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(item.title, style: ScryblTypography.display(15)),
                      const SizedBox(height: 4),
                      Text(item.preview, style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
