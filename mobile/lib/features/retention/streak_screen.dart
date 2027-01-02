import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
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
    final activeHits = _streakDays.clamp(0, 6);
    final days = [
      ('Sen', activeHits >= 1 ? true : null),
      ('Sel', activeHits >= 2 ? true : null),
      ('Rab', activeHits >= 3 ? true : null),
      ('Kam', activeHits >= 4 ? true : null),
      ('Jum', activeHits >= 5 ? true : null),
      ('Sab', _protected ? true : (activeHits >= 6 ? true : (_streakDays > 0 ? false : null))),
      ('Min', null),
    ];
    final hasStreak = _streakDays > 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: Text(ScryblStrings.t('Streak Belajar')),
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
                    : hasStreak
                        ? const [Color(0xFFEA580C), Color(0xFFF97316)]
                        : const [Color(0xFF334155), Color(0xFF475569)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: (_protected
                          ? const Color(0xFF059669)
                          : hasStreak
                              ? const Color(0xFFEA580C)
                              : const Color(0xFF334155))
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
                    _protected
                        ? 'Dilindungi Streak Freeze'
                        : hasStreak
                            ? 'Terancam Putus • Pulihkan Hari Ini'
                            : 'Mulai Streak Pertamamu',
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
                      : hasStreak
                          ? 'Kamu melewatkan hari kemarin. Selesaikan misi agar tidak ulang dari 0.'
                          : 'Selesaikan 1 sesi belajar hari ini untuk menyalakan streak pertamamu.',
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
                      '${_protected ? (activeHits < 6 ? activeHits + 1 : 6) : activeHits}/6 tercapai',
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      hasStreak ? 'Misi Pemulihan' : 'Misi Harian Pertama',
                      style: const TextStyle(fontWeight: FontWeight.w800, color: ScryblColors.hintInk),
                    ),
                    ScryblPill(
                      label: '${ScryblAppState.instance.dailyCompleted} / ${ScryblAppState.instance.dailyTarget} Soal',
                      background: const Color(0xFFE0E7FF),
                      foreground: ScryblColors.indigo,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: (ScryblAppState.instance.dailyCompleted /
                            (ScryblAppState.instance.dailyTarget == 0 ? 1 : ScryblAppState.instance.dailyTarget))
                        .clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: Colors.white,
                    valueColor: const AlwaysStoppedAnimation(ScryblColors.indigo),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  hasStreak
                      ? 'Selesaikan ${(ScryblAppState.instance.dailyTarget - ScryblAppState.instance.dailyCompleted).clamp(0, ScryblAppState.instance.dailyTarget)} soal review lagi untuk menyelamatkan streak $_streakDays hari.'
                      : 'Selesaikan sesi pertamamu hari ini untuk menyalakan streak.',
                  style: ScryblTypography.body(12, color: ScryblColors.hintInk),
                ),
                const SizedBox(height: 12),
                ScryblPrimaryButton(
                  label: hasStreak ? 'Lanjut Misi Pemulihan →' : 'Mulai Latihan Pertama →',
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
