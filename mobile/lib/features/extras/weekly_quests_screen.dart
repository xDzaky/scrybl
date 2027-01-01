import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';

class WeeklyQuestsScreen extends StatefulWidget {
  const WeeklyQuestsScreen({super.key});

  @override
  State<WeeklyQuestsScreen> createState() => _WeeklyQuestsScreenState();
}

class _WeeklyQuestsScreenState extends State<WeeklyQuestsScreen> {
  int _activeTab = 0; // 0 = Semua, 1 = Siap Klaim, 2 = Selesai

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final allQuests = state.weeklyQuests;
        final completedCount = allQuests.where((q) => q.isCompleted).length;
        final totalCount = allQuests.length;

        final filtered = allQuests.where((q) {
          if (_activeTab == 1) return q.isCompleted && !q.claimed;
          if (_activeTab == 2) return q.claimed;
          return true;
        }).toList();

        // Build 7-day strip anchored to today
        final days = state.last7DaysMinutes();
        final todayIdx = days.length - 1;
        final daysUntilReset = (DateTime.sunday - DateTime.now().weekday + 7) % 7;
        final resetLabel = daysUntilReset == 0 ? 'Reset hari ini' : 'Reset $daysUntilReset hari';

        // 8-segment dotted progress track
        final filledSegments = totalCount > 0
            ? ((completedCount / totalCount) * 8).round().clamp(0, 8)
            : 0;

        return Scaffold(
          backgroundColor: const Color(0xFFF8F8F5),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
              children: [
                // 1. Editorial Clean Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                'Tantangan',
                                style: ScryblTypography.display(24, color: const Color(0xFF0F172A)),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Misi',
                                style: ScryblTypography.display(24, color: const Color(0xFFCBD5E1)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$completedCount dari $totalCount misi selesai • Total ${state.totalXp} XP',
                            style: ScryblTypography.body(12, color: const Color(0xFF64748B)),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.chevron_left_rounded, color: Color(0xFF334155)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 2. Segmented 3-Tab Filter
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECECE6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      _TabPill(
                        label: 'Semua',
                        active: _activeTab == 0,
                        onTap: () => setState(() => _activeTab = 0),
                      ),
                      _TabPill(
                        label: 'Siap Klaim',
                        active: _activeTab == 1,
                        onTap: () => setState(() => _activeTab = 1),
                      ),
                      _TabPill(
                        label: 'Selesai',
                        active: _activeTab == 2,
                        onTap: () => setState(() => _activeTab = 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 3. 7-Day Weekly Streak Strip
                Row(
                  children: [
                    for (var i = 0; i < days.length; i++) ...[
                      Expanded(
                        child: Builder(
                          builder: (_) {
                            final d = days[i];
                            final isToday = i == todayIdx;
                            final isActive = d.minutes > 0 || (isToday && state.streakDays > 0);
                            final dateNum = DateTime.now()
                                .subtract(Duration(days: todayIdx - i))
                                .day;
                            return Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: isToday ? const Color(0xFF0F172A) : Colors.transparent,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    d.label,
                                    style: ScryblTypography.body(
                                      10.5,
                                      weight: FontWeight.w700,
                                      color: isToday
                                          ? const Color(0xFFCBD5E1)
                                          : const Color(0xFF94A3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '$dateNum',
                                    style: ScryblTypography.display(
                                      13.5,
                                      color: isToday ? Colors.white : const Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isToday
                                          ? const Color(0xFFFBBF24)
                                          : isActive
                                              ? const Color(0xFF2563EB)
                                              : const Color(0xFFE2E8F0),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),

                // 4. Bold Blue Gradient Adventure Progress Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1D4ED8), Color(0xFF2563EB), Color(0xFF4F46E5)],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2563EB).withValues(alpha: 0.30),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'PROGRES MINGGU INI',
                                  style: ScryblTypography.body(
                                    10.5,
                                    weight: FontWeight.w800,
                                    color: const Color(0xFFDBEAFE),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${state.totalXp} XP',
                                  style: ScryblTypography.display(20, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.schedule_rounded,
                                    size: 13, color: Color(0xFFFCD34D)),
                                const SizedBox(width: 4),
                                Text(
                                  resetLabel,
                                  style: ScryblTypography.body(
                                    11,
                                    weight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // 8-segment dotted progress track
                      Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFBBF24),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(Icons.bolt_rounded, size: 19, color: Color(0xFF78350F)),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Row(
                              children: [
                                for (var i = 0; i < 8; i++) ...[
                                  Expanded(
                                    child: Container(
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: i < filledSegments
                                            ? const Color(0xFFFBBF24)
                                            : Colors.white.withValues(alpha: 0.26),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                    ),
                                  ),
                                  if (i < 7) const SizedBox(width: 4),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withValues(alpha: 0.50), width: 1.5),
                            ),
                            child: const Icon(Icons.card_giftcard_rounded,
                                size: 17, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$completedCount/$totalCount misi tuntas',
                            style: ScryblTypography.body(
                              11.5,
                              weight: FontWeight.w700,
                              color: const Color(0xFFDBEAFE),
                            ),
                          ),
                          Text(
                            'Bonus +100 XP',
                            style: ScryblTypography.body(
                              11.5,
                              weight: FontWeight.w800,
                              color: const Color(0xFFFDE68A),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Daftar Misi',
                      style: ScryblTypography.display(15, color: const Color(0xFF0F172A)),
                    ),
                    Text(
                      '${filtered.length} misi',
                      style: ScryblTypography.body(12, color: const Color(0xFF64748B)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Center(
                      child: Text(
                        _activeTab == 1
                            ? 'Belum ada misi yang siap diklaim.'
                            : 'Belum ada misi yang sudah diklaim.',
                        style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
                      ),
                    ),
                  ),

                for (final q in filtered) ...[
                  _PastelQuestCard(
                    quest: q,
                    onClaim: () {
                      state.claimQuest(q.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selamat! +${q.rewardXp} XP ditambahkan.')),
                      );
                    },
                    onAdvance: () => state.advanceQuest(q.id),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: ScryblTypography.body(
              12.5,
              weight: FontWeight.w700,
              color: active ? const Color(0xFF0F172A) : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }
}

class _PastelQuestCard extends StatelessWidget {
  const _PastelQuestCard({
    required this.quest,
    required this.onClaim,
    required this.onAdvance,
  });

  final WeeklyQuestItem quest;
  final VoidCallback onClaim;
  final VoidCallback onAdvance;

  @override
  Widget build(BuildContext context) {
    final isReady = quest.isCompleted && !quest.claimed;
    final isDone = quest.claimed;

    final Color cardBg = isReady
        ? const Color(0xFFFEF3C7)
        : isDone
            ? const Color(0xFFEDE9FE)
            : const Color(0xFFE0F2FE);
    final Color cardBorder = isReady
        ? const Color(0xFFFCD34D)
        : isDone
            ? const Color(0xFFDDD6FE)
            : const Color(0xFFBAE6FD);
    final Color barColor = isReady
        ? const Color(0xFFD97706)
        : isDone
            ? const Color(0xFF7C3AED)
            : const Color(0xFF2563EB);
    final Color checkBg = isReady
        ? const Color(0xFFD97706)
        : isDone
            ? const Color(0xFF0F172A)
            : Colors.white;

    final ratio = (quest.progress / quest.target).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(9),
                onTap: isReady ? onClaim : (isDone ? null : onAdvance),
                child: Container(
                  width: 26,
                  height: 26,
                  margin: const EdgeInsets.only(top: 1),
                  decoration: BoxDecoration(
                    color: checkBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (isReady || isDone) ? Colors.transparent : const Color(0xFF93C5FD),
                      width: 1.5,
                    ),
                  ),
                  child: (isReady || isDone)
                      ? const Icon(Icons.check_rounded, size: 17, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quest.title,
                      style: ScryblTypography.display(14, color: const Color(0xFF0F172A)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      quest.subtitle,
                      style: ScryblTypography.body(11.5, color: const Color(0xFF475569)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '+${quest.rewardXp} XP',
                  style: ScryblTypography.body(10.5, weight: FontWeight.w800, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 6,
                    backgroundColor: Colors.white.withValues(alpha: 0.72),
                    valueColor: AlwaysStoppedAnimation(barColor),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${quest.progress}/${quest.target}',
                style: ScryblTypography.body(
                  11.5,
                  weight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (isDone)
            Row(
              children: [
                const Icon(Icons.check_circle_rounded, size: 16, color: Color(0xFF5B21B6)),
                const SizedBox(width: 6),
                Text(
                  'Hadiah sudah diklaim',
                  style: ScryblTypography.body(
                    12,
                    weight: FontWeight.w700,
                    color: const Color(0xFF5B21B6),
                  ),
                ),
              ],
            )
          else if (isReady)
            SizedBox(
              width: double.infinity,
              height: 42,
              child: FilledButton(
                onPressed: onClaim,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                ),
                child: Text(
                  'Klaim +${quest.rewardXp} XP Sekarang',
                  style: ScryblTypography.body(12.5, weight: FontWeight.w800, color: Colors.white),
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onAdvance,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0F172A),
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                      side: const BorderSide(color: Color(0xFF93C5FD)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      'Simulasikan (+1)',
                      style: ScryblTypography.body(12, weight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: onAdvance,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F172A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    'Lanjut →',
                    style: ScryblTypography.body(12, weight: FontWeight.w800, color: Colors.white),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
