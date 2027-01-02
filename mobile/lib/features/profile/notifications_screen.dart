import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const String _localReadKey = 'scrybl_read_notification_ids';

  static List<_NotifItem> _buildDemoItems(Set<String> readIds) => [
        _NotifItem(
          id: 'demo-1',
          group: 'Hari Ini',
          title: 'Streak 14 Hari Terancam!',
          body: 'Selesaikan 3 soal Daily Warmup malam ini agar streak tetap hidup.',
          time: '12 mnt lalu',
          icon: Icons.local_fire_department_rounded,
          color: const Color(0xFFEA580C),
          unread: !readIds.contains('demo-1'),
        ),
        _NotifItem(
          id: 'demo-2',
          group: 'Hari Ini',
          title: '3 Soal di Bank Salah Siap Diulang',
          body: 'Persamaan Kuadrat dan Hukum Newton II sudah masuk jadwal review.',
          time: '2 jam lalu',
          icon: Icons.bookmark_rounded,
          color: ScryblColors.primary,
          unread: !readIds.contains('demo-2'),
        ),
        _NotifItem(
          id: 'demo-3',
          group: 'Minggu Ini',
          title: 'Tantangan 1v1 dari Rafi',
          body: 'Rafi menantangmu di kuis cepat Fungsi Kuadrat (5 soal).',
          time: 'Kemarin',
          icon: Icons.groups_rounded,
          color: ScryblColors.indigo,
          unread: false,
        ),
        _NotifItem(
          id: 'demo-4',
          group: 'Minggu Ini',
          title: 'Target Mingguan Tercapai',
          body: 'Kamu sudah menyelesaikan 18 pelajaran minggu ini. +50 XP bonus!',
          time: '2 hari lalu',
          icon: Icons.check_circle_rounded,
          color: ScryblColors.success,
          unread: false,
        ),
      ];

  final List<_NotifItem> _items = [];
  final Set<String> _localReadIds = <String>{};
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loading = true;
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_localReadKey);
      if (saved != null) _localReadIds.addAll(saved);
    } catch (_) {}

    if (ScryblAppState.instance.isAuthenticated) {
      await _loadRemoteNotifications();
    } else {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _items
          ..clear()
          ..addAll(_buildDemoItems(_localReadIds));
      });
      _syncUnread();
    }
  }

  Future<void> _persistLocalReadIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_localReadKey, _localReadIds.toList());
    } catch (_) {}
  }

  Future<void> _loadRemoteNotifications() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final remote = await RetentionRepository.instance.getNotifications();
      if (!mounted) return;
      final loaded = remote.map((n) {
        final isStreak = n.type == 'streak';
        final isChallenge = n.type == 'challenge';
        final isSuccess = n.type == 'reward' || n.type == 'success';
        return _NotifItem(
          id: n.id,
          group: 'Hari Ini',
          title: n.title,
          body: n.body,
          time: n.createdAt.length >= 10 ? n.createdAt.substring(0, 10) : 'Baru saja',
          icon: isStreak
              ? Icons.local_fire_department_rounded
              : isChallenge
                  ? Icons.groups_rounded
                  : isSuccess
                      ? Icons.check_circle_rounded
                      : Icons.notifications_rounded,
          color: isStreak
              ? const Color(0xFFEA580C)
              : isChallenge
                  ? ScryblColors.indigo
                  : isSuccess
                      ? ScryblColors.success
                      : ScryblColors.primary,
          unread: !n.isRead && !_localReadIds.contains(n.id),
        );
      }).toList();
      setState(() {
        _loading = false;
        _items
          ..clear()
          ..addAll(loaded);
      });
      _syncUnread();
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  void _syncUnread() {
    ScryblAppState.instance.setUnreadNotifications(_items.where((e) => e.unread).length);
  }

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.unread = false;
        _localReadIds.add(item.id);
      }
    });
    _syncUnread();
    _persistLocalReadIds();
    if (ScryblAppState.instance.isAuthenticated) {
      RetentionRepository.instance.markAllNotificationsRead().catchError((_) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _items.where((e) => e.unread).length;
    final todayItems = _items.where((e) => e.group == 'Hari Ini').toList();
    final weekItems = _items.where((e) => e.group == 'Minggu Ini').toList();

    return Scaffold(
      backgroundColor: ScryblColors.surface,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(ScryblStrings.t('Notifikasi')),
            if (unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: ScryblColors.primary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$unreadCount',
                  style: ScryblTypography.body(11, weight: FontWeight.w700, color: Colors.white),
                ),
              ),
            ],
          ],
        ),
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
      body: _loading
          ? const ScryblShimmerList(itemCount: 5)
          : RefreshIndicator(
              onRefresh: () async {
                if (ScryblAppState.instance.isAuthenticated) {
                  await _loadRemoteNotifications();
                }
              },
              child: _items.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 80),
                        ScryblEmptyState(
                          icon: Icons.notifications_off_outlined,
                          title: 'Belum Ada Notifikasi',
                          description: 'Pengingat streak, jadwal review, dan tantangan teman akan muncul di sini.',
                        ),
                      ],
                    )
                  : ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        if (todayItems.isNotEmpty) ...[
                          const _SectionHeader(label: 'Hari Ini'),
                          ..._buildGroup(todayItems),
                        ],
                        if (weekItems.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          const _SectionHeader(label: 'Minggu Ini'),
                          ..._buildGroup(weekItems),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
            ),
    );
  }

  List<Widget> _buildGroup(List<_NotifItem> group) {
    final widgets = <Widget>[];
    for (var i = 0; i < group.length; i++) {
      final item = group[i];
      widgets.add(
        Material(
          color: item.unread
              ? ScryblColors.primarySoft.withValues(alpha: 0.65)
              : ScryblColors.surface,
          child: InkWell(
            onTap: () {
              if (!item.unread) return;
              setState(() => item.unread = false);
              _localReadIds.add(item.id);
              _syncUnread();
              _persistLocalReadIds();
              if (ScryblAppState.instance.isAuthenticated) {
                RetentionRepository.instance.markNotificationRead(item.id).catchError((_) {});
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, size: 20, color: item.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: ScryblTypography.body(
                            13.5,
                            weight: item.unread ? FontWeight.w700 : FontWeight.w600,
                            color: ScryblColors.ink,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.body,
                          style: ScryblTypography.body(12.5, color: ScryblColors.inkSecondary),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.time,
                          style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: item.unread ? ScryblColors.primary : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      if (i != group.length - 1) {
        widgets.add(
          const Divider(height: 1, thickness: 1, indent: 68, color: ScryblColors.border),
        );
      }
    }
    widgets.add(const Divider(height: 1, thickness: 1, color: ScryblColors.border));
    return widgets;
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      color: ScryblColors.canvas,
      child: Text(
        label,
        style: ScryblTypography.body(12, weight: FontWeight.w700, color: ScryblColors.inkMuted),
      ),
    );
  }
}

class _NotifItem {
  _NotifItem({
    required this.id,
    required this.group,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.color,
    required this.unread,
  });

  final String id;
  final String group;
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color color;
  bool unread;
}
