import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _rankTitleForXp(int xp) {
    if (xp >= 3000) return 'Grandmaster';
    if (xp >= 1800) return 'Diamond';
    if (xp >= 1000) return 'Platinum';
    if (xp >= 500) return 'Gold';
    if (xp >= 200) return 'Silver';
    return 'Bronze';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final days = state.last7DaysMinutes();
        final totalMinutes = days.fold<int>(0, (sum, d) => sum + d.minutes);
        final maxMinutes = days.fold<int>(0, (m, d) => d.minutes > m ? d.minutes : m);
        final hasActivity =
            totalMinutes > 0 || state.totalXp > 0 || state.xpToday > 0 || state.streakDays > 0;
        final bestDay = totalMinutes > 0
            ? days.reduce((a, b) => a.minutes >= b.minutes ? a : b)
            : null;
        final rankTitle = _rankTitleForXp(state.totalXp);

        String formatTotal(int mins) {
          if (mins <= 0) return '0m';
          final h = mins ~/ 60;
          final m = mins % 60;
          if (h == 0) return '${m}m';
          return '${h}j ${m}m';
        }

        final weekly = days.map((d) {
          final ratio = maxMinutes > 0 ? (d.minutes / maxMinutes).clamp(0.06, 1.0) : 0.04;
          return (
            label: d.label,
            ratio: ratio,
            duration: '${d.minutes}m',
            isPeak: bestDay != null &&
                d.label == bestDay.label &&
                d.minutes > 0 &&
                d.minutes == maxMinutes,
            isStrong: maxMinutes > 0 && (d.minutes / maxMinutes) > 0.7,
          );
        }).toList();

        return Scaffold(
          appBar: AppBar(title: Text(ScryblStrings.tr('Profil & Pengaturan', 'Profile & Settings'))),
          body: RefreshIndicator(
            onRefresh: () async {
              if (state.isAuthenticated) {
                await state.syncFromBackend();
              }
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                if (state.lastSyncError != null) ...[
                  ScryblOfflineBanner(
                    message: ScryblStrings.tr(
                      'Mode offline • Menampilkan data lokal',
                      'Offline mode • Showing local data',
                    ),
                    onRetry: () => state.syncFromBackend(),
                  ),
                  const SizedBox(height: 12),
                ],
                // Profile header with Rank badge & XP directly underneath (ala Free Fire)
                ScryblCard(
                  onTap: () => Navigator.pushNamed(context, ScryblRoutes.editProfile),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: ScryblColors.primary,
                        backgroundImage:
                            state.avatarBytes != null ? MemoryImage(state.avatarBytes!) : null,
                        child: state.avatarBytes == null
                            ? Text(
                                state.initials,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 19,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.displayName,
                              style: ScryblTypography.display(17.5),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              state.studyGoal,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ScryblTypography.body(11.5, color: ScryblColors.inkSecondary),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Rank & XP stacked cleanly on the right
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF0F172A), Color(0xFF1E3A8A)],
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: ScryblColors.primary.withValues(alpha: 0.22),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.military_tech_rounded,
                                  size: 15,
                                  color: Color(0xFFFCD34D),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  rankTitle,
                                  style: ScryblTypography.body(
                                    11.5,
                                    weight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${state.totalXp} XP',
                              style: ScryblTypography.body(
                                10.5,
                                weight: FontWeight.w700,
                                color: const Color(0xFFFDE68A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                // Upgraded Learning Insights Card with Streak merged inside
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.ink.withValues(alpha: 0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Learning Insights', style: ScryblTypography.display(15.5)),
                              Text(
                                ScryblStrings.tr(
                                  'Aktivitas & streak 7 hari terakhir',
                                  'Last 7 days study activity & streak',
                                ),
                                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: ScryblColors.successBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.trending_up_rounded,
                                    size: 13, color: ScryblColors.successInk),
                                const SizedBox(width: 3),
                                Text(
                                  totalMinutes > 0
                                      ? '${days.where((d) => d.minutes > 0).length}/7 hr'
                                      : '0/7 hr',
                                  style: ScryblTypography.body(
                                    11,
                                    weight: FontWeight.w700,
                                    color: ScryblColors.successInk,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Streak merged into Learning Insights summary strip
                      Row(
                        children: [
                          Expanded(
                            child: _InsightChip(
                              label: ScryblStrings.t('Streak'),
                              value: ScryblStrings.daysCount(state.streakDays),
                              color: const Color(0xFFEA580C),
                              bgColor: const Color(0xFFFFF7ED),
                              borderColor: const Color(0xFFFDBA74),
                              icon: Icons.local_fire_department_rounded,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _InsightChip(
                              label: ScryblStrings.tr('Minggu Ini', 'This Week'),
                              value: formatTotal(totalMinutes),
                              color: ScryblColors.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _InsightChip(
                              label: ScryblStrings.tr('Terbaik', 'Best Day'),
                              value: bestDay != null ? '${bestDay.label} • ${bestDay.minutes}m' : '-',
                              color: ScryblColors.indigo,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      // Gradient bar chart dengan label durasi real di atas bar
                      SizedBox(
                        height: 126,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: weekly.map((d) {
                            return Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    d.duration,
                                    style: ScryblTypography.body(
                                      9.5,
                                      weight: d.isPeak ? FontWeight.w800 : FontWeight.w500,
                                      color: d.isPeak ? ScryblColors.primary : ScryblColors.inkMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.bottomCenter,
                                      child: TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0.0, end: d.ratio),
                                        duration: const Duration(milliseconds: 700),
                                        curve: Curves.easeOutCubic,
                                        builder: (_, val, __) => FractionallySizedBox(
                                          heightFactor: val,
                                          child: Container(
                                            width: 22,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.bottomCenter,
                                                end: Alignment.topCenter,
                                                colors: d.isPeak
                                                    ? const [
                                                        ScryblColors.primary,
                                                        ScryblColors.indigo
                                                      ]
                                                    : d.isStrong
                                                        ? const [
                                                            Color(0xFF3B82F6),
                                                            Color(0xFF60A5FA)
                                                          ]
                                                        : const [
                                                            Color(0xFFDBEAFE),
                                                            Color(0xFFBFDBFE)
                                                          ],
                                              ),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: d.isPeak ? ScryblColors.primarySoft : Colors.transparent,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      d.label,
                                      style: ScryblTypography.body(
                                        10.5,
                                        weight: d.isPeak ? FontWeight.w800 : FontWeight.w500,
                                        color: d.isPeak
                                            ? ScryblColors.primary
                                            : ScryblColors.inkMuted,
                                      ),
                                    ),
                                  ),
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
                // Menu Card 1: Edit Profil placed at the very top (replacing Leaderboard slot)
                // Focus Mode & Study Buddy removed (already on Home)
                ScryblCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Column(
                    children: [
                      _MenuTile(
                        icon: Icons.person_outline_rounded,
                        title: ScryblStrings.t('Edit Profil'),
                        subtitle: ScryblStrings.t('Nama, foto, dan profesi / status'),
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.editProfile),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.emoji_events_outlined,
                        title: ScryblStrings.t('Leaderboard Liga Cobalt'),
                        subtitle: hasActivity ? 'Lihat peringkat minggu ini' : 'Belum ada peringkat',
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.leaderboard),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.history_edu_outlined,
                        title: ScryblStrings.t('Riwayat Ujian'),
                        subtitle: state.accuracyPercent > 0
                            ? 'Akurasi saat ini ${state.accuracyPercent}%'
                            : 'Belum ada ujian selesai',
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.examHistory),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.bookmark_border_rounded,
                        title: ScryblStrings.t('Materi & Rumus Tersimpan'),
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.bookmarks),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.notifications_none_rounded,
                        title: ScryblStrings.t('Notifikasi'),
                        subtitle: state.unreadNotifications > 0
                            ? '${state.unreadNotifications} belum dibaca'
                            : 'Semua sudah dibaca',
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.notifications),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.local_fire_department_outlined,
                        title: ScryblStrings.t('Status Streak & Recovery'),
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.streak),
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
                        icon: Icons.offline_pin_outlined,
                        title: ScryblStrings.t('Unduhan Offline (PDF)'),
                        subtitle: '${state.offlinePacks.length} paket tersimpan',
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.offlineDownloads),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.settings_outlined,
                        title: ScryblStrings.t('Pengaturan'),
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.settings),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.shield_outlined,
                        title: ScryblStrings.t('Keamanan & Privasi'),
                        subtitle: 'Skor keamanan ${state.securityScore}%',
                        onTap: () => Navigator.pushNamed(context, ScryblRoutes.securityPrivacy),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.language_rounded,
                        title: ScryblStrings.t('Bahasa Aplikasi'),
                        subtitle: state.selectedLanguage,
                        onTap: () =>
                            Navigator.pushNamed(context, ScryblRoutes.language, arguments: true),
                      ),
                      const Divider(height: 1, color: ScryblColors.border),
                      _MenuTile(
                        icon: Icons.help_outline_rounded,
                        title: ScryblStrings.t('Pusat Bantuan'),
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
                            Text(
                              'Aplikasi belajar mobile Scrybl dengan maskot pendamping materi teks Dazi.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: Material(
                    color: ScryblColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () async {
                        await state.logout();
                        if (!context.mounted) return;
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          ScryblRoutes.auth,
                          (_) => false,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Berhasil keluar dari akun.')),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: ScryblColors.border),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.logout_rounded, size: 19, color: ScryblColors.danger),
                            const SizedBox(width: 8),
                            Text(
                              'Log Out',
                              style: ScryblTypography.body(
                                14,
                                weight: FontWeight.w700,
                                color: ScryblColors.danger,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InsightChip extends StatelessWidget {
  const _InsightChip({
    required this.label,
    required this.value,
    required this.color,
    this.bgColor,
    this.borderColor,
    this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final Color? bgColor;
  final Color? borderColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: bgColor ?? const Color(0xFFF6F8FC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor ?? const Color(0xFFE6EBF3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 12, color: color),
                const SizedBox(width: 3),
              ],
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ScryblTypography.body(10, color: ScryblColors.inkMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ScryblTypography.body(12.5, weight: FontWeight.w800, color: color),
          ),
        ],
      ),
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
      title: Text(
        title,
        style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink),
      ),
      subtitle: subtitle != null
          ? Text(subtitle!, style: ScryblTypography.body(11, color: ScryblColors.inkMuted))
          : null,
      trailing: const Icon(Icons.chevron_right_rounded, color: ScryblColors.inkMuted),
      onTap: onTap,
    );
  }
}
