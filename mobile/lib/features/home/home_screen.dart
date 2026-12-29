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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Halo, ${state.displayName}', style: ScryblTypography.body(13, color: ScryblColors.inkMuted)),
                        const SizedBox(height: 2),
                        Text('Siap lanjut belajar?', style: ScryblTypography.display(22)),
                      ],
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
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => Navigator.pushNamed(context, ScryblRoutes.streak),
                          child: const ScryblPill(
                            label: '14 Hari Streak',
                            background: ScryblColors.warningBg,
                            foreground: ScryblColors.warningInk,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
            const SizedBox(height: 16),
            // 3-Minute Daily Warmup Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ScryblColors.primary,
                borderRadius: BorderRadius.circular(20),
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
                      Text('Matematika • Persamaan Kuadrat', style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink)),
                      const ScryblPill(label: 'Teks + Aru'),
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
                  Text('Dilengkapi Tap-to-Explain & Feynman Check.', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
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
                  subtitle: 'Bersih tanpa Aru',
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
