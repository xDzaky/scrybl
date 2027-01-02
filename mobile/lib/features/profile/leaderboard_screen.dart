import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  bool _weekly = true;
  bool _loading = false;
  List<({String name, String initials, int xp, int streak, bool isMe})>? _remoteWeekly;
  List<({String name, String initials, int xp, int streak, bool isMe})>? _remoteMonthly;

  static const _weeklyRanks = [
    (name: 'Rafi Pratama', initials: 'RP', xp: 1680, streak: 21, isMe: false),
    (name: 'Nadia Aulia', initials: 'NA', xp: 1510, streak: 18, isMe: false),
    (name: 'Dzaky (Kamu)', initials: 'DZ', xp: 1240, streak: 14, isMe: true),
    (name: 'Dika Kurnia', initials: 'DK', xp: 1120, streak: 11, isMe: false),
    (name: 'Salsa Putri', initials: 'SP', xp: 980, streak: 9, isMe: false),
    (name: 'Bima Wijaya', initials: 'BW', xp: 845, streak: 6, isMe: false),
  ];

  static const _monthlyRanks = [
    (name: 'Nadia Aulia', initials: 'NA', xp: 5420, streak: 18, isMe: false),
    (name: 'Dzaky (Kamu)', initials: 'DZ', xp: 4980, streak: 14, isMe: true),
    (name: 'Rafi Pratama', initials: 'RP', xp: 4710, streak: 21, isMe: false),
    (name: 'Dika Kurnia', initials: 'DK', xp: 4120, streak: 11, isMe: false),
    (name: 'Salsa Putri', initials: 'SP', xp: 3690, streak: 9, isMe: false),
    (name: 'Bima Wijaya', initials: 'BW', xp: 3250, streak: 6, isMe: false),
  ];

  @override
  void initState() {
    super.initState();
    if (ScryblAppState.instance.isAuthenticated) {
      _loading = true;
    }
    _loadLeaderboard(weekly: true);
    _loadLeaderboard(weekly: false);
  }

  Future<void> _loadLeaderboard({required bool weekly}) async {
    try {
      final res = await RetentionRepository.instance.getLeaderboard(
        period: weekly ? 'weekly' : 'monthly',
      );
      if (!mounted) return;
      final myId = ScryblAppState.instance.userId;
      final mapped = res.ranks
          .map(
            (r) => (
              name: r.name,
              initials: r.initials,
              xp: r.xp,
              streak: r.streak,
              isMe: myId != null && myId.isNotEmpty && r.userId == myId,
            ),
          )
          .toList();
      setState(() {
        _loading = false;
        if (weekly) {
          _remoteWeekly = mapped;
        } else {
          _remoteMonthly = mapped;
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final isAuth = state.isAuthenticated;
        final rawRemote = _weekly ? _remoteWeekly : _remoteMonthly;
        if (isAuth && _loading && rawRemote == null) {
          return Scaffold(
            backgroundColor: ScryblColors.surface,
            appBar: AppBar(
              title: Text(ScryblStrings.t('Liga Cobalt • Peringkat')),
            ),
            body: const ScryblShimmerList(itemCount: 6),
          );
        }

        final ranks = isAuth
            ? (rawRemote ?? const <({String name, String initials, int xp, int streak, bool isMe})>[])
            : (rawRemote != null && rawRemote.length >= 3
                ? rawRemote
                : (_weekly ? _weeklyRanks : _monthlyRanks));

        if (ranks.length < 3) {
          return Scaffold(
            backgroundColor: ScryblColors.surface,
            appBar: AppBar(title: Text(ScryblStrings.t('Liga Cobalt • Peringkat'))),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (ranks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(
                      child: Text(
                        'Belum ada data peringkat minggu ini.\nKumpulkan XP untuk masuk Liga Cobalt!',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ...List.generate(ranks.length, (i) {
                    final r = ranks[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: r.isMe ? ScryblColors.primary : ScryblColors.ink,
                        child: Text('#${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                      title: Text(r.isMe ? '${state.displayName} (Kamu)' : r.name),
                      subtitle: Text('${r.streak} hari streak'),
                      trailing: Text('${r.xp} XP', style: ScryblTypography.body(13, weight: FontWeight.w800, color: ScryblColors.primary)),
                    );
                  }),
              ],
            ),
          );
        }

        final top1 = ranks[0];
        final top2 = ranks[1];
        final top3 = ranks[2];
        final others = ranks.sublist(3);

        String displayFor(String fallback, bool isMe) {
          if (!isMe) return fallback;
          return state.showOnLeaderboard ? '${state.displayName} (Kamu)' : 'Peserta (Privat)';
        }

        String initialsFor(String fallback, bool isMe) {
          if (!isMe) return fallback;
          return state.showOnLeaderboard ? state.initials : 'PR';
        }

        Uint8List? avatarFor(bool isMe) => isMe && state.showOnLeaderboard ? state.avatarBytes : null;

        return Scaffold(
          backgroundColor: ScryblColors.primary,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            actionsIconTheme: const IconThemeData(color: Colors.white),
            elevation: 0,
            titleTextStyle: ScryblTypography.display(17, color: Colors.white),
            title: Text(
              ScryblStrings.t('Liga Cobalt • Peringkat'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [ScryblColors.primary, ScryblColors.indigo],
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 6),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            _PeriodTab(
                              label: 'Mingguan',
                              active: _weekly,
                              onTap: () => setState(() => _weekly = true),
                            ),
                            _PeriodTab(
                              label: 'Bulanan',
                              active: !_weekly,
                              onTap: () => setState(() => _weekly = false),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      state.showOnLeaderboard
                          ? 'Reset liga dalam 2 hari 14 jam'
                          : 'Mode privat aktif • Namamu disembunyikan',
                      style: ScryblTypography.body(11.5, color: const Color(0xFFDBEAFE)),
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: _PodiumColumn(
                              rank: 2,
                              name: displayFor(top2.name, top2.isMe),
                              initials: initialsFor(top2.initials, top2.isMe),
                              avatarBytes: avatarFor(top2.isMe),
                              xp: '${top2.xp} XP',
                              isMe: top2.isMe,
                              blockHeight: 74,
                              blockColor: const Color(0xFF60A5FA).withValues(alpha: 0.45),
                              avatarColor: const Color(0xFFCBD5E1),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _PodiumColumn(
                              rank: 1,
                              name: displayFor(top1.name, top1.isMe),
                              initials: initialsFor(top1.initials, top1.isMe),
                              avatarBytes: avatarFor(top1.isMe),
                              xp: '${top1.xp} XP',
                              isMe: top1.isMe,
                              blockHeight: 102,
                              blockColor: Colors.white.withValues(alpha: 0.28),
                              avatarColor: const Color(0xFFFCD34D),
                              showCrown: true,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _PodiumColumn(
                              rank: 3,
                              name: displayFor(top3.name, top3.isMe),
                              initials: initialsFor(top3.initials, top3.isMe),
                              avatarBytes: avatarFor(top3.isMe),
                              xp: '${top3.xp} XP',
                              isMe: top3.isMe,
                              blockHeight: 58,
                              blockColor: const Color(0xFF818CF8).withValues(alpha: 0.45),
                              avatarColor: const Color(0xFFFDBA74),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: ScryblColors.surface,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: RefreshIndicator(
                    onRefresh: () => _loadLeaderboard(weekly: _weekly),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                      children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Peringkat Lainnya', style: ScryblTypography.display(15)),
                          Text(
                            'Zona Promosi Top 3',
                            style: ScryblTypography.body(11.5, weight: FontWeight.w600, color: ScryblColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(others.length, (i) {
                        final r = others[i];
                        final rankNo = i + 4;
                        final photo = avatarFor(r.isMe);
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: r.isMe ? ScryblColors.primarySoft : ScryblColors.canvas,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: r.isMe ? ScryblColors.primary : ScryblColors.border,
                            ),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 28,
                                child: Text(
                                  '#$rankNo',
                                  style: ScryblTypography.body(13, weight: FontWeight.w800, color: ScryblColors.inkMuted),
                                ),
                              ),
                              const SizedBox(width: 6),
                              CircleAvatar(
                                radius: 19,
                                backgroundColor: r.isMe ? ScryblColors.primary : ScryblColors.ink,
                                backgroundImage: photo != null ? MemoryImage(photo) : null,
                                child: photo == null
                                    ? Text(
                                        initialsFor(r.initials, r.isMe),
                                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      displayFor(r.name, r.isMe),
                                      style: ScryblTypography.body(13.5, weight: FontWeight.w700, color: ScryblColors.ink),
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.local_fire_department_rounded,
                                          size: 13,
                                          color: Color(0xFFEA580C),
                                        ),
                                        const SizedBox(width: 3),
                                        Text(
                                          '${r.streak} hari streak',
                                          style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${r.xp} XP',
                                style: ScryblTypography.body(13, weight: FontWeight.w800, color: ScryblColors.primary),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  const _PodiumColumn({
    required this.rank,
    required this.name,
    required this.initials,
    required this.xp,
    required this.isMe,
    required this.blockHeight,
    required this.blockColor,
    required this.avatarColor,
    this.avatarBytes,
    this.showCrown = false,
  });

  final int rank;
  final String name;
  final String initials;
  final String xp;
  final bool isMe;
  final double blockHeight;
  final Color blockColor;
  final Color avatarColor;
  final Uint8List? avatarBytes;
  final bool showCrown;

  @override
  Widget build(BuildContext context) {
    final shortName = name.split(' ').first;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showCrown)
          const Padding(
            padding: EdgeInsets.only(bottom: 3),
            child: Icon(Icons.workspace_premium_rounded, size: 24, color: Color(0xFFFCD34D)),
          )
        else
          const SizedBox(height: 27),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: showCrown ? const Color(0xFFFCD34D) : Colors.white.withValues(alpha: 0.7),
              width: showCrown ? 2.5 : 1.8,
            ),
          ),
          child: CircleAvatar(
            radius: showCrown ? 26 : 21,
            backgroundColor: isMe ? Colors.white : avatarColor,
            backgroundImage: avatarBytes != null ? MemoryImage(avatarBytes!) : null,
            child: avatarBytes == null
                ? Text(
                    initials,
                    style: TextStyle(
                      color: isMe ? ScryblColors.primary : ScryblColors.ink,
                      fontSize: showCrown ? 15 : 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          shortName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: ScryblTypography.body(12.5, weight: FontWeight.w700, color: Colors.white),
        ),
        Text(
          xp,
          style: ScryblTypography.body(11, weight: FontWeight.w600, color: const Color(0xFFDBEAFE)),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          height: blockHeight,
          decoration: BoxDecoration(
            color: blockColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            '$rank',
            style: ScryblTypography.display(rank == 1 ? 28 : 22, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _PeriodTab extends StatelessWidget {
  const _PeriodTab({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: ScryblTypography.body(
              12.5,
              weight: FontWeight.w700,
              color: active ? ScryblColors.primary : Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ),
      ),
    );
  }
}
