import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';

class WeeklyQuestsScreen extends StatelessWidget {
  const WeeklyQuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final completedCount = state.weeklyQuests.where((q) => q.isCompleted).length;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: const Text('Tantangan Mingguan')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              // Banner saldo XP
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFEA580C),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFEA580C).withValues(alpha: 0.24),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.20),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.flag_rounded, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Misi Minggu Ini',
                            style: ScryblTypography.display(16.5, color: Colors.white),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$completedCount/${state.weeklyQuests.length} misi selesai • Total ${state.totalXp} XP',
                            style: ScryblTypography.body(
                              12,
                              color: Colors.white.withValues(alpha: 0.90),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              for (final q in state.weeklyQuests) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: q.claimed
                          ? ScryblColors.successBorder
                          : q.isCompleted
                              ? const Color(0xFFFDBA74)
                              : const Color(0xFFE6EBF3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              q.title,
                              style: ScryblTypography.display(14.5, color: ScryblColors.ink),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '+${q.rewardXp} XP',
                              style: ScryblTypography.body(
                                11,
                                weight: FontWeight.w800,
                                color: const Color(0xFFEA580C),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        q.subtitle,
                        style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: (q.progress / q.target).clamp(0.0, 1.0),
                                minHeight: 8,
                                backgroundColor: const Color(0xFFE2E8F0),
                                valueColor: AlwaysStoppedAnimation(
                                  q.isCompleted ? ScryblColors.success : ScryblColors.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${q.progress}/${q.target}',
                            style: ScryblTypography.body(
                              12,
                              weight: FontWeight.w700,
                              color: ScryblColors.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: q.claimed
                            ? OutlinedButton.icon(
                                onPressed: null,
                                icon: const Icon(Icons.check_circle_rounded, size: 18),
                                label: const Text('Hadiah Sudah Diklaim'),
                              )
                            : q.isCompleted
                                ? FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFFEA580C),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      state.claimQuest(q.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Selamat! +${q.rewardXp} XP ditambahkan.'),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                                    label: Text('Klaim +${q.rewardXp} XP'),
                                  )
                                : OutlinedButton(
                                    onPressed: () {
                                      state.advanceQuest(q.id);
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: ScryblColors.primary,
                                      side: const BorderSide(color: ScryblColors.primaryBorder),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text('Simulasikan Progres (+1)'),
                                  ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
