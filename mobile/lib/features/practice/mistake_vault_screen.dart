import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/practice_repository.dart';
import '../../core/data/scrybl_mock_data.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/models/learning_models.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class MistakeVaultScreen extends StatefulWidget {
  const MistakeVaultScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<MistakeVaultScreen> createState() => _MistakeVaultScreenState();
}

class _MistakeVaultScreenState extends State<MistakeVaultScreen> {
  int _filterIndex = 0;
  late List<MistakeItem> _items;
  bool _loading = false;
  final Map<String, String> _remoteIdsByQuestion = {};

  @override
  void initState() {
    super.initState();
    if (ScryblAppState.instance.isAuthenticated) {
      _items = [];
      _loading = true;
      _loadRemoteMistakes();
    } else {
      _items = List.of(ScryblMockData.mistakes);
    }
  }

  Future<void> _loadRemoteMistakes() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final remote = await PracticeRepository.instance.getMistakes();
      if (!mounted) return;
      setState(() {
        _loading = false;
        _remoteIdsByQuestion.clear();
        _items = remote.map((m) {
          _remoteIdsByQuestion[m.questionPreview] = m.id;
          return MistakeItem(
            id: m.id,
            subject: m.subject,
            chapter: m.chapter,
            questionPreview: m.questionPreview,
            userAnswer: m.userAnswer,
            reviewLabel: m.reviewLabel,
            isDueToday: m.isDueToday,
            aruExplanation: m.aruExplanation,
          );
        }).toList();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<void> _explainWithAru(MistakeItem item) async {
    String explanation = item.aruExplanation;
    final remoteId = _remoteIdsByQuestion[item.questionPreview];
    if (ScryblAppState.instance.isAuthenticated && remoteId != null) {
      try {
        final aiText = await PracticeRepository.instance.explainMistake(remoteId);
        if (aiText.isNotEmpty) explanation = aiText;
      } catch (_) {}
    }
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ScryblColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const AruSpeechCard(pose: AruPose.hint, showBubble: false, avatarSize: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ScryblPill(
                        label: 'Bedah Bareng Dazi',
                        background: ScryblColors.hintBg,
                        foreground: ScryblColors.indigo,
                      ),
                      const SizedBox(height: 4),
                      Text(item.chapter, style: ScryblTypography.display(16)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ScryblCard(
              color: ScryblColors.hintBg,
              borderColor: ScryblColors.hintBorder,
              child: Text(explanation, style: ScryblTypography.body(13, color: ScryblColors.hintInk)),
            ),
            const SizedBox(height: 14),
            ScryblPrimaryButton(
              label: 'Mengerti, Jadwalkan Ulang',
              onPressed: () {
                if (ScryblAppState.instance.isAuthenticated && remoteId != null) {
                  PracticeRepository.instance.reviewMistake(remoteId).catchError((_) {});
                }
                Navigator.pop(ctx);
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
        final localFromExam = ScryblAppState.instance.localMistakes
            .map(
              (m) => MistakeItem(
                id: m.id,
                subject: m.subject,
                chapter: m.chapter,
                questionPreview: m.questionPreview,
                userAnswer: m.userAnswer,
                reviewLabel: m.reviewLabel,
                isDueToday: true,
                aruExplanation: m.aruExplanation,
              ),
            )
            .toList();
        final seen = <String>{};
        final all = <MistakeItem>[];
        for (final m in [...localFromExam, ..._items]) {
          if (seen.add(m.questionPreview)) {
            all.add(m);
          }
        }
        final items = _filterIndex == 1 ? all.where((m) => m.isDueToday).toList() : all;

        return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: Text(ScryblStrings.t('Bank Kesalahan')),
      ),
      body: RefreshIndicator(
        onRefresh: _loadRemoteMistakes,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            ScryblCard(
              color: ScryblColors.hintBg,
              borderColor: ScryblColors.hintBorder,
              child: Row(
                children: [
                  const AruSpeechCard(pose: AruPose.defaultPose, showBubble: false, avatarSize: 54),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          all.isEmpty ? 'Belum Ada Soal Salah' : '${all.length} Soal Siap Dibedah',
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: ScryblColors.hintInk),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Jadwal spaced repetition aktif agar kesalahan tidak terulang.',
                          style: TextStyle(fontSize: 12, color: ScryblColors.indigo),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _FilterChipButton(label: 'Semua (${all.length})', selected: _filterIndex == 0, onTap: () => setState(() => _filterIndex = 0)),
                const SizedBox(width: 8),
                _FilterChipButton(label: 'Review Hari Ini', selected: _filterIndex == 1, onTap: () => setState(() => _filterIndex = 1)),
              ],
            ),
            const SizedBox(height: 12),
            if (_loading)
              const ScryblShimmerList(itemCount: 3, itemHeight: 118)
            else if (items.isEmpty)
              const ScryblEmptyState(
                icon: Icons.check_circle_outline_rounded,
                title: 'Bank Salah Masih Kosong',
                description: 'Selesaikan latihan atau simulasi ujian untuk melihat soal yang perlu diulas.',
              )
          else
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ScryblCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ScryblPill(
                            label: item.reviewLabel,
                            background: item.isDueToday ? ScryblColors.dangerBg : ScryblColors.warningBg,
                            foreground: item.isDueToday ? ScryblColors.danger : ScryblColors.warningInk,
                          ),
                          Text(item.subject, style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(item.chapter, style: ScryblTypography.display(15)),
                      const SizedBox(height: 6),
                      Text(item.questionPreview, style: ScryblTypography.body(13)),
                      const SizedBox(height: 6),
                      Text('Jawabanmu sebelumnya: ${item.userAnswer}', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                      const SizedBox(height: 10),
                      ScryblPrimaryButton(
                        label: 'Bedah Bareng Dazi →',
                        onPressed: () => _explainWithAru(item),
                      ),
                    ],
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

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: ScryblColors.primarySoft,
      labelStyle: ScryblTypography.body(
        12,
        weight: FontWeight.w600,
        color: selected ? ScryblColors.primary : ScryblColors.inkSecondary,
      ),
      side: BorderSide(color: selected ? ScryblColors.primaryBorder : ScryblColors.border),
    );
  }
}
