import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class StreakScreen extends StatefulWidget {
  const StreakScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
  int _freezeRemaining = ScryblAppState.instance.streakFreezeCount;
  bool _protected = false;
  int _streakDays = ScryblAppState.instance.streakDays;

  @override
  void initState() {
    super.initState();
    _loadStreak();
  }

  Future<void> _loadStreak() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final res = await RetentionRepository.instance.getStreak();
      if (!mounted) return;
      setState(() {
        _streakDays = res.streakDays;
        _freezeRemaining = res.freezeRemaining;
        _protected = res.isProtected;
      });
    } catch (_) {
      // Fallback ke state lokal saat offline.
    }
  }

  @override
  Widget build(BuildContext context) {
    final days = [
      ('Sen', true),
      ('Sel', true),
      ('Rab', true),
      ('Kam', true),
      ('Jum', true),
      ('Sab', _protected ? true : false),
      ('Min', null),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: const Text('Status Streak'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          // Hero Card Streak dengan gradient hangat & ikon api menyala di samping angka hari
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _protected
                    ? const [Color(0xFF059669), Color(0xFF10B981)]
                    : const [Color(0xFFEA580C), Color(0xFFF97316)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: (_protected ? const Color(0xFF059669) : const Color(0xFFEA580C))
                      .withValues(alpha: 0.30),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _protected ? 'Dilindungi Streak Freeze' : 'Terancam Putus • Pulihkan Hari Ini',
                    style: ScryblTypography.body(11.5, weight: FontWeight.w700, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.20),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _protected ? Icons.ac_unit_rounded : Icons.local_fire_department_rounded,
                        size: 34,
                        color: const Color(0xFFFEF08A),
                      ),
                    ),
                    const SizedBox(width: 12),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: _streakDays.toDouble()),
                      duration: const Duration(milliseconds: 750),
                      curve: Curves.easeOutCubic,
                      builder: (_, val, __) => Text(
                        '${val.round()} Hari',
                        style: ScryblTypography.display(38, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _protected
                      ? 'Streak kamu aman! Jangan lupa review singkat hari ini.'
                      : 'Kamu melewatkan hari kemarin. Selesaikan misi agar tidak ulang dari 0.',
                  textAlign: TextAlign.center,
                  style: ScryblTypography.body(12.5, color: Colors.white.withValues(alpha: 0.92)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Kalender 7 Hari Terakhir
          ScryblCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('7 Hari Terakhir', style: ScryblTypography.display(15)),
                    Text(
                      '${_protected ? 6 : 5}/6 tercapai',
                      style: ScryblTypography.body(12, weight: FontWeight.w600, color: ScryblColors.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: days.map((d) {
                    final (label, hit) = d;
                    final bg = hit == true
                        ? const Color(0xFFFFF7ED)
                        : hit == false
                            ? ScryblColors.dangerBg
                            : const Color(0xFFF1F5F9);
                    final border = hit == true
                        ? const Color(0xFFFDBA74)
                        : hit == false
                            ? ScryblColors.dangerBorder
                            : ScryblColors.border;
                    final iconColor = hit == true
                        ? const Color(0xFFEA580C)
                        : hit == false
                            ? ScryblColors.danger
                            : ScryblColors.inkMuted;
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: border),
                        ),
                        child: Column(
                          children: [
                            Text(label, style: ScryblTypography.body(11, weight: FontWeight.w700, color: ScryblColors.inkSecondary)),
                            const SizedBox(height: 6),
                            Icon(
                              hit == true
                                  ? Icons.local_fire_department_rounded
                                  : hit == false
                                      ? Icons.priority_high_rounded
                                      : Icons.circle_outlined,
                              size: 19,
                              color: iconColor,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Streak Freeze Bulanan
          ScryblCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2FE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.ac_unit_rounded, color: Color(0xFF0284C7), size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Streak Freeze Bulanan', style: ScryblTypography.display(14.5)),
                          Text(
                            'Lindungi streak saat tidak sempat belajar.',
                            style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    ScryblPill(
                      label: '$_freezeRemaining Tersisa',
                      background: const Color(0xFFE0F2FE),
                      foreground: const Color(0xFF0369A1),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ScryblPrimaryButton(
                  label: _freezeRemaining > 0 ? 'Pakai 1 Streak Freeze' : 'Streak Sudah Dilindungi ✓',
                  outlined: _freezeRemaining > 0,
                  onPressed: _freezeRemaining > 0
                      ? () {
                          setState(() {
                            _freezeRemaining--;
                            _protected = true;
                          });
                          if (ScryblAppState.instance.isAuthenticated) {
                            RetentionRepository.instance.activateStreakFreeze().catchError((_) => <String, dynamic>{});
                          }
                        }
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Misi Pemulihan
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ScryblColors.hintBg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ScryblColors.hintBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Misi Pemulihan', style: TextStyle(fontWeight: FontWeight.w800, color: ScryblColors.hintInk)),
                    ScryblPill(label: '2 / 5 Soal', background: Color(0xFFE0E7FF), foreground: ScryblColors.indigo),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: const LinearProgressIndicator(
                    value: 0.4,
                    minHeight: 8,
                    backgroundColor: Colors.white,
                    valueColor: AlwaysStoppedAnimation(ScryblColors.indigo),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Selesaikan 3 soal review lagi untuk menyelamatkan streak 14 hari.',
                  style: ScryblTypography.body(12, color: ScryblColors.hintInk),
                ),
                const SizedBox(height: 12),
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
