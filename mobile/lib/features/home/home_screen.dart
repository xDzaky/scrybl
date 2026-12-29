import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_animations.dart';
import '../../core/widgets/scrybl_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Halo, ${state.displayName}', style: ScryblTypography.body(13, color: ScryblColors.inkMuted)),
                          const SizedBox(height: 2),
                          Text('Siap lanjut belajar?', style: ScryblTypography.display(22)),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Stack(
                          children: [
                            IconButton(
                              tooltip: 'Notifikasi',
                              onPressed: () => Navigator.pushNamed(context, ScryblRoutes.notifications),
                              icon: const Icon(Icons.notifications_none_rounded, color: ScryblColors.ink),
                            ),
                            if (state.unreadNotifications > 0)
                              const Positioned(
                                right: 10,
                                top: 10,
                                child: ScryblPulseDot(color: ScryblColors.primary),
                              ),
                          ],
                        ),
                        // Streak Pill dengan ikon api menyala sesuai tema Scrybl
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => Navigator.pushNamed(context, ScryblRoutes.streak),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFF7ED), Color(0xFFFEF3C7)],
                              ),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: const Color(0xFFFDBA74)),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFF97316).withValues(alpha: 0.22),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.local_fire_department_rounded,
                                  size: 16,
                                  color: Color(0xFFEA580C),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '14 Hari',
                                  style: ScryblTypography.body(
                                    12,
                                    weight: FontWeight.w800,
                                    color: const Color(0xFF9A3412),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Compact Daily Stats Row agar Home lebih hidup & informatif
                const Row(
                  children: [
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.bolt_rounded,
                        iconColor: ScryblColors.primary,
                        iconBg: ScryblColors.primarySoft,
                        value: '185 XP',
                        label: 'XP Hari Ini',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.flag_rounded,
                        iconColor: ScryblColors.indigo,
                        iconBg: ScryblColors.hintBg,
                        value: '3 / 5',
                        label: 'Target Harian',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.track_changes_rounded,
                        iconColor: ScryblColors.success,
                        iconBg: ScryblColors.successBg,
                        value: '86%',
                        label: 'Akurasi',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // 3-Minute Daily Warmup Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [ScryblColors.primary, ScryblColors.indigo],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.primary.withValues(alpha: 0.24),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const ScryblPill(
                            label: '3-Minute Daily Warmup',
                            background: Color(0x33FFFFFF),
                            foreground: Colors.white,
                          ),
                          Text(
                            '+25 XP',
                            style: ScryblTypography.body(12, weight: FontWeight.w700, color: const Color(0xFFDBEAFE)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '3 Soal Cepat dari Bab "Review Needed"',
                        style: ScryblTypography.display(18, color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Menjaga streak tetap aktif sebelum tidur.',
                        style: ScryblTypography.body(13, color: const Color(0xFFDBEAFE)),
                      ),
                      const SizedBox(height: 14),
                      ScryblPrimaryButton(
                        label: 'Mulai 3 Soal Sekarang',
                        background: Colors.white,
                        foreground: ScryblColors.primary,
                        onPressed: () => Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('Lanjutkan Materi', style: ScryblTypography.display(16)),
                const SizedBox(height: 10),
                ScryblCard(
                  onTap: () => Navigator.pushNamed(context, ScryblRoutes.textLesson),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Matematika • Persamaan Kuadrat',
                              style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const ScryblPill(label: 'Teks + Dazi'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 0.65),
                          duration: const Duration(milliseconds: 850),
                          curve: Curves.easeOutCubic,
                          builder: (_, value, __) => LinearProgressIndicator(
                            value: value,
                            minHeight: 8,
                            backgroundColor: ScryblColors.divider,
                            valueColor: const AlwaysStoppedAnimation(ScryblColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Dilengkapi Tap-to-Explain & Feynman Check.',
                        style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text('Fitur Belajar & Retensi', style: ScryblTypography.display(16)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.38,
                  children: [
                    _QuickFeatureTile(
                      icon: Icons.play_circle_outline_rounded,
                      title: 'Video Lesson',
                      subtitle: 'Bersih tanpa Dazi',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.videoLesson),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.assignment_outlined,
                      title: 'Exam Simulator',
                      subtitle: 'Timer & Analisis',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.examSimulator),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.timer_outlined,
                      title: 'Focus Mode',
                      subtitle: 'Pomodoro 25/5',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.focusMode),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.groups_outlined,
                      title: 'Study Buddy',
                      subtitle: '1v1 Quick Quiz',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.studyBuddy),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: ScryblColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ScryblColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(height: 8),
          Text(value, style: ScryblTypography.display(14)),
          Text(label, style: ScryblTypography.body(10.5, color: ScryblColors.inkMuted)),
        ],
      ),
    );
  }
}

class _QuickFeatureTile extends StatelessWidget {
  const _QuickFeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ScryblCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: ScryblColors.primarySoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: ScryblColors.primary),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
              Text(subtitle, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
            ],
          ),
        ],
      ),
    );
  }
}
