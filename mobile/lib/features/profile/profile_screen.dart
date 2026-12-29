import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const weekly = [
      ('Sen', 0.65),
      ('Sel', 0.85),
      ('Rab', 0.45),
      ('Kam', 0.90),
      ('Jum', 0.72),
      ('Sab', 0.25),
      ('Min', 0.60),
    ];

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          appBar: AppBar(title: const Text('Profil & Pengaturan')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ScryblCard(
                onTap: () => Navigator.pushNamed(context, ScryblRoutes.editProfile),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: ScryblColors.primary,
                      child: Text(
                        state.initials,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(state.displayName, style: ScryblTypography.display(18)),
                          Text('Liga Cobalt • 1.240 XP', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                          Text(
                            state.studyGoal,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ScryblTypography.body(11, color: ScryblColors.inkSecondary),
                          ),
                        ],
                      ),
                    ),
                    const ScryblPill(
                      label: '14 Hari',
                      background: ScryblColors.warningBg,
                      foreground: ScryblColors.warningInk,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Learning Insights', style: ScryblTypography.display(15)),
                        Text('Minggu ini', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 92,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: weekly.map((d) {
                          final (label, ratio) = d;
                          return Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: ratio),
                                    duration: const Duration(milliseconds: 650),
                                    curve: Curves.easeOutCubic,
                                    builder: (_, val, __) => FractionallySizedBox(
                                      heightFactor: val,
                                      child: Container(
                                        width: 18,
                                        decoration: BoxDecoration(
                                          color: ratio > 0.7 ? ScryblColors.primary : ScryblColors.primaryBorder,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                                const SizedBox(height: 6),
                                Text(label, style: ScryblTypography.body(10, color: ScryblColors.inkMuted)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Column(
                  children: [
                    _MenuTile(
                      icon: Icons.emoji_events_outlined,
                      title: 'Leaderboard Liga Cobalt',
                      subtitle: 'Peringkat #3 minggu ini',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.leaderboard),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.history_edu_outlined,
                      title: 'Riwayat Ujian',
                      subtitle: 'Rata-rata 85,3 / 100',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.examHistory),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.bookmark_border_rounded,
                      title: 'Materi & Rumus Tersimpan',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.bookmarks),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.notifications_none_rounded,
                      title: 'Notifikasi',
                      subtitle: state.unreadNotifications > 0
                          ? '${state.unreadNotifications} belum dibaca'
                          : 'Semua sudah dibaca',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.notifications),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.local_fire_department_outlined,
                      title: 'Status Streak & Recovery',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.streak),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.timer_outlined,
                      title: 'Focus Mode (Pomodoro 25/5)',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.focusMode),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.groups_outlined,
                      title: 'Study Buddy & 1v1 Quick Quiz',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.studyBuddy),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Column(
                  children: [
                    _MenuTile(
                      icon: Icons.person_outline_rounded,
                      title: 'Edit Profil',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.editProfile),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.offline_pin_outlined,
                      title: 'Unduhan Offline',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.offlineDownloads),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.settings_outlined,
                      title: 'Pengaturan',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.settings),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.shield_outlined,
                      title: 'Keamanan & Privasi',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.securityPrivacy),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.language_rounded,
                      title: 'Language Settings',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.language, arguments: true),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.help_outline_rounded,
                      title: 'Pusat Bantuan',
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.helpCenter),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    _MenuTile(
                      icon: Icons.info_outline_rounded,
                      title: 'About Scrybl',
                      subtitle: 'Versi 1.0.0 • Frontend Flutter',
                      onTap: () => showAboutDialog(
                        context: context,
                        applicationName: 'Scrybl',
                        applicationVersion: '1.0.0',
                        children: const [
                          Text('Aplikasi belajar mobile Scrybl dengan maskot pendamping materi teks Aru.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblPrimaryButton(
                label: 'Lihat Ulang Onboarding',
                outlined: true,
                onPressed: () => Navigator.pushReplacementNamed(context, ScryblRoutes.onboarding),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: ScryblColors.primarySoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 19, color: ScryblColors.primary),
      ),
      title: Text(title, style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
      subtitle: subtitle != null ? Text(subtitle!, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)) : null,
      trailing: const Icon(Icons.chevron_right_rounded, color: ScryblColors.inkMuted),
      onTap: onTap,
    );
  }
}
