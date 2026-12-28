import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class StudyBuddyScreen extends StatelessWidget {
  const StudyBuddyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Study Buddy')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ScryblPill(label: '1v1 Quick Quiz'),
                    Text('Fungsi Kuadrat • 5 Soal', style: TextStyle(fontSize: 12, color: ScryblColors.inkMuted)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const _PlayerColumn(initials: 'KM', name: 'Kamu', score: 'Skor 4/5', color: ScryblColors.primary),
                    Text('VS', style: ScryblTypography.display(18, color: ScryblColors.inkMuted)),
                    const _PlayerColumn(initials: 'RF', name: 'Rafi', score: 'Skor 3/5', color: ScryblColors.ink),
                  ],
                ),
                const SizedBox(height: 16),
                ScryblPrimaryButton(
                  label: 'Tantang Ulang (+40 XP)',
                  onPressed: () => Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Focus Room Mini', style: ScryblTypography.display(16)),
              const ScryblPill(label: '3 Online', background: ScryblColors.successBg, foreground: ScryblColors.successInk),
            ],
          ),
          const SizedBox(height: 10),
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Belajar Bareng Ujian', style: ScryblTypography.display(14)),
                        Text('Timer bersama • tanpa chat ramai', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                      ],
                    ),
                    const ScryblPill(label: '18:40'),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    _MiniAvatar(initials: 'KM', color: ScryblColors.primary),
                    SizedBox(width: 6),
                    _MiniAvatar(initials: 'NA', color: ScryblColors.indigo),
                    SizedBox(width: 6),
                    _MiniAvatar(initials: 'DK', color: Color(0xFF0EA5E9)),
                    SizedBox(width: 8),
                    Text('+1 slot kosong', style: TextStyle(fontSize: 12, color: ScryblColors.inkMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                ScryblPrimaryButton(
                  label: 'Gabung Room →',
                  outlined: true,
                  onPressed: () => Navigator.pushNamed(context, ScryblRoutes.focusMode),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayerColumn extends StatelessWidget {
  const _PlayerColumn({
    required this.initials,
    required this.name,
    required this.score,
    required this.color,
  });

  final String initials;
  final String name;
  final String score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: color,
          child: Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 6),
        Text(name, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
        Text(score, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
      ],
    );
  }
}

class _MiniAvatar extends StatelessWidget {
  const _MiniAvatar({required this.initials, required this.color});

  final String initials;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 15,
      backgroundColor: color,
      child: Text(initials, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
    );
  }
}
