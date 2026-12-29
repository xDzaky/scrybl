import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotifItem> _items = [
    _NotifItem(
      title: 'Streak 14 Hari Terancam!',
      body: 'Selesaikan 3 soal Daily Warmup malam ini agar streak tetap hidup.',
      time: '12 mnt lalu',
      icon: Icons.local_fire_department_rounded,
      color: ScryblColors.warning,
      unread: true,
    ),
    _NotifItem(
      title: '3 Soal di Bank Salah Siap Diulang',
      body: 'Persamaan Kuadrat dan Hukum Newton II sudah masuk jadwal review.',
      time: '2 jam lalu',
      icon: Icons.bookmark_rounded,
      color: ScryblColors.primary,
      unread: true,
    ),
    _NotifItem(
      title: 'Tantangan 1v1 dari Rafi',
      body: 'Rafi menantangmu di kuis cepat Fungsi Kuadrat (5 soal).',
      time: 'Kemarin',
      icon: Icons.groups_rounded,
      color: ScryblColors.indigo,
      unread: false,
    ),
    _NotifItem(
      title: 'Target Mingguan Tercapai',
      body: 'Kamu sudah menyelesaikan 18 pelajaran minggu ini. +50 XP bonus!',
      time: '2 hari lalu',
      icon: Icons.check_circle_rounded,
      color: ScryblColors.success,
      unread: false,
    ),
  ];

  void _syncUnread() {
    ScryblAppState.instance.setUnreadNotifications(_items.where((e) => e.unread).length);
  }

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.unread = false;
      }
    });
    _syncUnread();
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _items.where((e) => e.unread).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Tandai dibaca',
                style: ScryblTypography.body(12, weight: FontWeight.w600, color: ScryblColors.primary),
              ),
            ),
        ],
      ),
      body: _items.isEmpty
          ? const ScryblEmptyState(
              icon: Icons.notifications_off_outlined,
              title: 'Belum Ada Notifikasi',
              description: 'Pengingat streak, jadwal review, dan tantangan teman akan muncul di sini.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = _items[i];
                return ScryblCard(
                  onTap: () {
                    setState(() => item.unread = false);
                    _syncUnread();
                  },
                  color: item.unread ? ScryblColors.primarySoft : ScryblColors.surface,
                  borderColor: item.unread ? ScryblColors.primaryBorder : ScryblColors.border,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Icon(item.icon, size: 20, color: item.color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(item.title, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
                                ),
                                if (item.unread)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(color: ScryblColors.primary, shape: BoxShape.circle),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(item.body, style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                            const SizedBox(height: 6),
                            Text(item.time, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _NotifItem {
  _NotifItem({
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.color,
    required this.unread,
  });

  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color color;
  bool unread;
}
