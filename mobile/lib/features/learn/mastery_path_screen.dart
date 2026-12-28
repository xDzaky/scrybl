import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/scrybl_mock_data.dart';
import '../../core/models/learning_models.dart';
import '../../core/widgets/scrybl_ui.dart';

class MasteryPathScreen extends StatelessWidget {
  const MasteryPathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nodes = ScryblMockData.mathNodes;
    return Scaffold(
      appBar: AppBar(title: const Text('Matematika')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const CircularProgressIndicator(
                        value: 0.72,
                        strokeWidth: 6,
                        backgroundColor: ScryblColors.divider,
                        valueColor: AlwaysStoppedAnimation(ScryblColors.primary),
                      ),
                      Text('72%', style: ScryblTypography.body(12, weight: FontWeight.w700, color: ScryblColors.ink)),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mastery Progress', style: ScryblTypography.body(15, weight: FontWeight.w700, color: ScryblColors.ink)),
                      const SizedBox(height: 2),
                      Text('18/25 Pelajaran • 1.240 XP', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(nodes.length, (i) {
            final node = nodes[i];
            final isLast = i == nodes.length - 1;
            return _NodeTile(
              node: node,
              showConnector: !isLast,
              onTap: () {
                if (node.isVideoLesson) {
                  Navigator.pushNamed(context, ScryblRoutes.videoLesson);
                } else if (node.status != MasteryStatus.locked) {
                  Navigator.pushNamed(context, ScryblRoutes.textLesson);
                }
              },
            );
          }),
        ],
      ),
    );
  }
}

class _NodeTile extends StatelessWidget {
  const _NodeTile({required this.node, required this.showConnector, required this.onTap});

  final MasteryNode node;
  final bool showConnector;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (Color badgeColor, IconData icon, Color pillBg, Color pillFg) = switch (node.status) {
      MasteryStatus.mastered => (ScryblColors.success, Icons.check_rounded, ScryblColors.successBg, ScryblColors.successInk),
      MasteryStatus.reviewNeeded => (ScryblColors.warning, Icons.schedule_rounded, ScryblColors.warningBg, ScryblColors.warningInk),
      MasteryStatus.active => (ScryblColors.primary, node.isVideoLesson ? Icons.play_arrow_rounded : Icons.menu_book_rounded, ScryblColors.primarySoft, ScryblColors.primary),
      MasteryStatus.locked => (ScryblColors.inkMuted, Icons.lock_outline_rounded, const Color(0xFFF1F5F9), ScryblColors.inkMuted),
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 48,
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                    border: Border.all(color: badgeColor, width: 2),
                  ),
                  child: Icon(icon, size: 20, color: badgeColor),
                ),
                if (showConnector)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: ScryblColors.divider,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ScryblCard(
                onTap: node.status == MasteryStatus.locked ? null : onTap,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(node.title, style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink)),
                          const SizedBox(height: 6),
                          ScryblPill(label: node.subtitle, background: pillBg, foreground: pillFg),
                        ],
                      ),
                    ),
                    Icon(
                      node.isVideoLesson ? Icons.videocam_outlined : Icons.description_outlined,
                      size: 18,
                      color: ScryblColors.inkMuted,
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
}
