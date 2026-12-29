import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class StreakScreen extends StatefulWidget {
  const StreakScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
  int _freezeRemaining = 1;
  bool _protected = false;

  @override
  Widget build(BuildContext context) {
    final days = [
      ('Sen', true),
      ('Sel', true),
      ('Rab', true),
      ('Kam', true),
      ('Jum', true),
      ('Sab', false),
      ('Min', null),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: const Text('Status Streak'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            color: _protected ? ScryblColors.successBg : ScryblColors.dangerBg,
            borderColor: _protected ? ScryblColors.successBorder : ScryblColors.dangerBorder,
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                ScryblPill(
                  label: _protected ? 'Dilindungi Streak Freeze' : 'Terancam Putus',
                  background: _protected ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                  foreground: _protected ? ScryblColors.successInk : ScryblColors.danger,
                ),
                const SizedBox(height: 8),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 14),
                  duration: const Duration(milliseconds: 750),
                  curve: Curves.easeOutCubic,
                  builder: (_, val, __) => Text(
                    '${val.round()} Hari',
                    style: ScryblTypography.display(
                      32,
                      color: _protected ? ScryblColors.successInk : ScryblColors.dangerInk,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _protected
                      ? 'Streak kamu aman! Jangan lupa review singkat hari ini.'
                      : 'Kamu melewatkan hari kemarin. Pulihkan agar tidak ulang dari 0.',
                  textAlign: TextAlign.center,
                  style: ScryblTypography.body(12, color: _protected ? ScryblColors.successInk : ScryblColors.dangerInk),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('7 Hari Terakhir', style: ScryblTypography.display(14)),
                const SizedBox(height: 10),
                Row(
                  children: days.map((d) {
                    final (label, hit) = d;
                    final bg = hit == true
                        ? ScryblColors.primarySoft
                        : hit == false
                            ? ScryblColors.dangerBg
                            : const Color(0xFFF8FAFC);
                    final fg = hit == true
                        ? ScryblColors.primary
                        : hit == false
                            ? ScryblColors.danger
                            : ScryblColors.inkMuted;
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: ScryblColors.border),
                        ),
                        child: Column(
                          children: [
                            Text(label, style: ScryblTypography.body(11, weight: FontWeight.w600, color: fg)),
                            const SizedBox(height: 2),
                            Text(hit == true ? '✓' : hit == false ? '!' : '•', style: TextStyle(fontWeight: FontWeight.w800, color: fg)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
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
                    Text('Streak Freeze Bulanan', style: ScryblTypography.display(14)),
                    ScryblPill(label: '$_freezeRemaining Tersisa'),
                  ],
                ),
                const SizedBox(height: 6),
                Text('Lindungi streak otomatis saat tidak sempat belajar seharian.', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                const SizedBox(height: 10),
                ScryblPrimaryButton(
                  label: _freezeRemaining > 0 ? 'Pakai 1 Streak Freeze' : 'Sudah Dipakai',
                  outlined: true,
                  onPressed: _freezeRemaining > 0
                      ? () => setState(() {
                            _freezeRemaining--;
                            _protected = true;
                          })
                      : null,
                ),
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
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Misi Pemulihan', style: TextStyle(fontWeight: FontWeight.w700, color: ScryblColors.hintInk)),
                    ScryblPill(label: '2 / 5 Soal', background: Color(0xFFE0E7FF), foreground: ScryblColors.indigo),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: const LinearProgressIndicator(
                    value: 0.4,
                    minHeight: 8,
                    backgroundColor: ScryblColors.divider,
                    valueColor: AlwaysStoppedAnimation(ScryblColors.indigo),
                  ),
                ),
                const SizedBox(height: 8),
                Text('Selesaikan 3 soal review lagi untuk menyelamatkan streak 14 hari.', style: ScryblTypography.body(12, color: ScryblColors.hintInk)),
                const SizedBox(height: 10),
                ScryblPrimaryButton(
                  label: 'Lanjut Misi Pemulihan →',
                  onPressed: () => Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
