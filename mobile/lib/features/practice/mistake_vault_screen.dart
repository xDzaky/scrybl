import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/scrybl_mock_data.dart';
import '../../core/models/aru_pose.dart';
import '../../core/models/learning_models.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

class MistakeVaultScreen extends StatefulWidget {
  const MistakeVaultScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<MistakeVaultScreen> createState() => _MistakeVaultScreenState();
}

class _MistakeVaultScreenState extends State<MistakeVaultScreen> {
  int _filterIndex = 0;

  void _explainWithAru(MistakeItem item) {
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
              child: Text(item.aruExplanation, style: ScryblTypography.body(13, color: ScryblColors.hintInk)),
            ),
            const SizedBox(height: 14),
            ScryblPrimaryButton(label: 'Mengerti, Jadwalkan Ulang', onPressed: () => Navigator.pop(ctx)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final all = ScryblMockData.mistakes;
    final items = _filterIndex == 1 ? all.where((m) => m.isDueToday).toList() : all;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: const Text('Bank Salah Otomatis'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScryblCard(
            color: ScryblColors.hintBg,
            borderColor: ScryblColors.hintBorder,
            child: Row(
              children: [
                AruSpeechCard(pose: AruPose.defaultPose, showBubble: false, avatarSize: 54),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('3 Soal Siap Dibedah', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: ScryblColors.hintInk)),
                      SizedBox(height: 2),
                      Text(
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
