import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  bool _weekly = true;

  static const _weeklyRanks = [
    (name: 'Rafi Pratama', initials: 'RP', xp: 1680, streak: 21, isMe: false),
    (name: 'Nadia Aulia', initials: 'NA', xp: 1510, streak: 18, isMe: false),
    (name: 'Dzaky (Kamu)', initials: 'DZ', xp: 1240, streak: 14, isMe: true),
    (name: 'Dika Kurnia', initials: 'DK', xp: 1120, streak: 11, isMe: false),
    (name: 'Salsa Putri', initials: 'SP', xp: 980, streak: 9, isMe: false),
    (name: 'Bima Wijaya', initials: 'BW', xp: 845, streak: 6, isMe: false),
  ];

  static const _monthlyRanks = [
    (name: 'Nadia Aulia', initials: 'NA', xp: 5420, streak: 18, isMe: false),
    (name: 'Dzaky (Kamu)', initials: 'DZ', xp: 4980, streak: 14, isMe: true),
    (name: 'Rafi Pratama', initials: 'RP', xp: 4710, streak: 21, isMe: false),
    (name: 'Dika Kurnia', initials: 'DK', xp: 4120, streak: 11, isMe: false),
    (name: 'Salsa Putri', initials: 'SP', xp: 3690, streak: 9, isMe: false),
    (name: 'Bima Wijaya', initials: 'BW', xp: 3250, streak: 6, isMe: false),
  ];

  @override
  Widget build(BuildContext context) {
    final ranks = _weekly ? _weeklyRanks : _monthlyRanks;
    return Scaffold(
      appBar: AppBar(title: const Text('Liga Cobalt • Peringkat')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: ScryblColors.divider,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _PeriodTab(label: 'Mingguan', active: _weekly, onTap: () => setState(() => _weekly = true)),
                _PeriodTab(label: 'Bulanan', active: !_weekly, onTap: () => setState(() => _weekly = false)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ScryblCard(
            color: ScryblColors.primarySoft,
            borderColor: ScryblColors.primaryBorder,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ScryblPill(label: 'Zona Promosi'),
                    const SizedBox(height: 6),
                    Text('Pertahankan 3 Besar!', style: ScryblTypography.display(15, color: ScryblColors.primary)),
                    Text('Reset liga dalam 2 hari 14 jam.', style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                  ],
                ),
                const Icon(Icons.emoji_events_rounded, size: 36, color: ScryblColors.primary),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(ranks.length, (i) {
            final r = ranks[i];
            final rankNo = i + 1;
            final medalColor = switch (rankNo) {
              1 => const Color(0xFFD97706),
              2 => const Color(0xFF64748B),
              3 => const Color(0xFFB45309),
              _ => ScryblColors.inkMuted,
            };
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScryblCard(
                color: r.isMe ? ScryblColors.primarySoft : ScryblColors.surface,
                borderColor: r.isMe ? ScryblColors.primary : ScryblColors.border,
                child: Row(
                  children: [
                    SizedBox(
                      width: 26,
                      child: Text(
                        '#$rankNo',
                        style: ScryblTypography.body(13, weight: FontWeight.w800, color: medalColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleAvatar(
                      radius: 19,
                      backgroundColor: r.isMe ? ScryblColors.primary : ScryblColors.ink,
                      child: Text(
                        r.initials,
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.name, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
                          Text('${r.streak} hari streak', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                        ],
                      ),
                    ),
                    Text(
                      '${r.xp} XP',
                      style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.primary),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  const _PeriodTab({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? ScryblColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: ScryblTypography.body(13, weight: FontWeight.w700, color: active ? ScryblColors.ink : ScryblColors.inkMuted),
          ),
        ),
      ),
    );
  }
}
