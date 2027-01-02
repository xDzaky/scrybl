import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class StudyBuddyScreen extends StatefulWidget {
  const StudyBuddyScreen({super.key});

  @override
  State<StudyBuddyScreen> createState() => _StudyBuddyScreenState();
}

class _StudyBuddyScreenState extends State<StudyBuddyScreen> {
  RemoteChallengeItem? _latestChallenge;

  @override
  void initState() {
    super.initState();
    _loadChallenges();
  }

  Future<void> _loadChallenges() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final list = await RetentionRepository.instance.getStudyBuddyChallenges();
      if (!mounted || list.isEmpty) return;
      setState(() => _latestChallenge = list.first);
    } catch (_) {
      // Tetap tampilkan arena lokal saat offline.
    }
  }

  static const _rooms = [
    (
      title: 'Arena Duel • Persamaan Kuadrat',
      subtitle: '5 Soal cepat • Skor real-time',
      timer: '04:20',
      online: 3,
      tag: 'QUIZ BATTLE',
      color: ScryblColors.primary,
      avatars: ['KM', 'NA', 'DK'],
      isQuiz: true,
    ),
    (
      title: 'Tebak Cepat • Kosakata Inggris',
      subtitle: 'Ronde kilat 30 detik / soal',
      timer: '02:45',
      online: 4,
      tag: 'SPEED ROUND',
      color: ScryblColors.indigo,
      avatars: ['RF', 'SP', 'BW'],
      isQuiz: true,
    ),
    (
      title: 'Belajar Bareng Ujian',
      subtitle: 'Timer fokus bersama • tenang',
      timer: '18:40',
      online: 3,
      tag: 'FOCUS ROOM',
      color: Color(0xFF0F766E),
      avatars: ['KM', 'NA', 'DK'],
      isQuiz: false,
    ),
  ];

  void _openQuickMatch(BuildContext context, String title) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: ScryblColors.divider,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [ScryblColors.primary, ScryblColors.indigo]),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.bolt_rounded, size: 30, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: ScryblTypography.display(17)),
            const SizedBox(height: 6),
            Text(
              'Lawan sudah siap di ruang kuis. Jawab cepat dan akurat untuk bonus +40 XP!',
              textAlign: TextAlign.center,
              style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
            ),
            const SizedBox(height: 18),
            ScryblPrimaryButton(
              label: 'Mulai Pertandingan Sekarang →',
              onPressed: () {
                if (ScryblAppState.instance.isAuthenticated) {
                  RetentionRepository.instance
                      .createStudyBuddyChallenge(
                        opponentName: _latestChallenge?.opponentName ?? 'Rafi',
                        topic: title,
                      )
                      .catchError((_) => <String, dynamic>{});
                }
                Navigator.pop(ctx);
                Navigator.pushNamed(context, ScryblRoutes.guidedSolver);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Study Buddy & Arena Kuis'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              // Hero 1v1 Match Arena Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [ScryblColors.ink, Color(0xFF1E3A8A), ScryblColors.indigo],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: ScryblColors.primary.withValues(alpha: 0.28),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.sports_esports_rounded, size: 14, color: Color(0xFFFCD34D)),
                              const SizedBox(width: 4),
                              Text(
                                '1v1 Quick Quiz',
                                style: ScryblTypography.body(11, weight: FontWeight.w700, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _latestChallenge != null
                              ? '${_latestChallenge!.topic} • 5 Soal'
                              : (state.isAuthenticated ? 'Belum ada duel aktif' : 'Fungsi Kuadrat • 5 Soal'),
                          style: ScryblTypography.body(11.5, color: const Color(0xFFDBEAFE)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ArenaPlayer(
                          name: state.displayName,
                          initials: state.initials,
                          avatarBytes: state.avatarBytes,
                          score: _latestChallenge != null
                              ? '${_latestChallenge!.challengerScore} / 5'
                              : (state.isAuthenticated ? '0 / 5' : '4 / 5'),
                          accent: const Color(0xFF60A5FA),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFCD34D),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'VS',
                            style: ScryblTypography.display(16, color: const Color(0xFF78350F)),
                          ),
                        ),
                        _ArenaPlayer(
                          name: _latestChallenge?.opponentName ?? (state.isAuthenticated ? 'Teman' : 'Rafi'),
                          initials: (() {
                            final raw = (_latestChallenge?.opponentName ?? (state.isAuthenticated ? 'TM' : 'RF')).trim();
                            if (raw.isEmpty) return 'TM';
                            return (raw.length >= 2 ? raw.substring(0, 2) : raw).toUpperCase();
                          })(),
                          score: _latestChallenge != null
                              ? '${_latestChallenge!.opponentScore} / 5'
                              : (state.isAuthenticated ? '0 / 5' : '3 / 5'),
                          accent: const Color(0xFFA5B4FC),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Live score comparison bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: Row(
                        children: [
                          Expanded(
                            flex: _latestChallenge != null
                                ? (_latestChallenge!.challengerScore == 0 ? 1 : _latestChallenge!.challengerScore)
                                : (state.isAuthenticated ? 1 : 4),
                            child: const SizedBox(height: 7, child: ColoredBox(color: Color(0xFF38BDF8))),
                          ),
                          Expanded(
                            flex: _latestChallenge != null
                                ? (_latestChallenge!.opponentScore == 0 ? 1 : _latestChallenge!.opponentScore)
                                : (state.isAuthenticated ? 1 : 3),
                            child: const SizedBox(height: 7, child: ColoredBox(color: Color(0xFF818CF8))),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ScryblPrimaryButton(
                      label: state.isAuthenticated && _latestChallenge == null
                          ? 'Mulai Duel Pertama (+40 XP)'
                          : 'Tantang Ulang (+40 XP)',
                      background: Colors.white,
                      foreground: ScryblColors.primary,
                      onPressed: () => _openQuickMatch(
                        context,
                        _latestChallenge != null ? 'Duel Ulang vs ${_latestChallenge!.opponentName}' : 'Quick Quiz 1v1',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Room Kuis & Fokus Live', style: ScryblTypography.display(16)),
                  if (!state.isAuthenticated)
                    const ScryblPill(
                      label: '10 Online',
                      background: ScryblColors.successBg,
                      foreground: ScryblColors.successInk,
                    )
                  else
                    const ScryblPill(
                      label: 'Latihan Solo',
                      background: ScryblColors.primarySoft,
                      foreground: ScryblColors.primary,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              ..._rooms.map(
                (r) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE6EBF3)),
                      boxShadow: [
                        BoxShadow(
                          color: ScryblColors.ink.withValues(alpha: 0.04),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                              decoration: BoxDecoration(
                                color: r.color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                r.tag,
                                style: ScryblTypography.body(10, weight: FontWeight.w800, color: r.color),
                              ),
                            ),
                            if (!state.isAuthenticated) ...[
                              Row(
                                children: [
                                  Icon(Icons.timer_outlined, size: 14, color: r.color),
                                  const SizedBox(width: 4),
                                  Text(
                                    r.timer,
                                    style: ScryblTypography.body(12, weight: FontWeight.w700, color: r.color),
                                  ),
                                ],
                              ),
                            ] else ...[
                              Text(
                                'Siap mulai',
                                style: ScryblTypography.body(11.5, weight: FontWeight.w600, color: ScryblColors.inkMuted),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(r.title, style: ScryblTypography.display(15)),
                        const SizedBox(height: 2),
                        Text(r.subtitle, style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            if (!state.isAuthenticated) ...[
                              ...List.generate(r.avatars.length, (i) {
                                final init = r.avatars[i];
                                final isMe = init == 'KM';
                                return Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor: i == 0
                                        ? r.color
                                        : i == 1
                                            ? ScryblColors.indigo
                                            : const Color(0xFF0EA5E9),
                                    backgroundImage: isMe && state.avatarBytes != null
                                        ? MemoryImage(state.avatarBytes!)
                                        : null,
                                    child: !(isMe && state.avatarBytes != null)
                                        ? Text(
                                            isMe ? state.initials : init,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          )
                                        : null,
                                  ),
                                );
                              }),
                              const SizedBox(width: 4),
                              Text(
                                '+${r.online == 4 ? 0 : 1} slot tersisa',
                                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                              ),
                            ] else ...[
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: r.color,
                                backgroundImage: state.avatarBytes != null
                                    ? MemoryImage(state.avatarBytes!)
                                    : null,
                                child: state.avatarBytes == null
                                    ? Text(
                                        state.initials,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                r.isQuiz ? 'Mode latihan cepat' : 'Fokus mandiri',
                                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                              ),
                            ],
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {
                                if (r.isQuiz) {
                                  _openQuickMatch(context, r.title);
                                } else {
                                  Navigator.pushNamed(context, ScryblRoutes.focusMode);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: r.color,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              child: Text(r.isQuiz ? (state.isAuthenticated ? 'Mulai' : 'Gabung Duel') : 'Mulai Fokus'),
                            ),
                          ],
                        ),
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

class _ArenaPlayer extends StatelessWidget {
  const _ArenaPlayer({
    required this.name,
    required this.initials,
    required this.score,
    required this.accent,
    this.avatarBytes,
  });

  final String name;
  final String initials;
  final String score;
  final Color accent;
  final Uint8List? avatarBytes;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: accent, width: 2.2),
          ),
          child: CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withValues(alpha: 0.20),
            backgroundImage: avatarBytes != null ? MemoryImage(avatarBytes!) : null,
            child: avatarBytes == null
                ? Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16))
                : null,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: ScryblTypography.body(13, weight: FontWeight.w700, color: Colors.white),
        ),
        Text(
          score,
          style: ScryblTypography.body(12, weight: FontWeight.w600, color: const Color(0xFFDBEAFE)),
        ),
      ],
    );
  }
}
