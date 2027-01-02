import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

class GuidedSolverScreen extends StatefulWidget {
  const GuidedSolverScreen({super.key});

  @override
  State<GuidedSolverScreen> createState() => _GuidedSolverScreenState();
}

class _GuidedSolverScreenState extends State<GuidedSolverScreen> {
  final _step2Input = TextEditingController(text: '-32');
  bool _step2Fixed = false;

  @override
  void dispose() {
    _step2Input.dispose();
    super.dispose();
  }

  void _checkStep2() {
    final val = _step2Input.text.trim();
    setState(() => _step2Fixed = val == '64');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ScryblStrings.t('Latihan Terbimbing'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ScryblPill(label: 'Soal 2 dari 5'),
                    Text('Mode Langkah', style: TextStyle(fontSize: 12, color: ScryblColors.inkMuted)),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ScryblColors.divider),
                  ),
                  child: Text('2x² − 4x − 6 = 0', textAlign: TextAlign.center, style: ScryblTypography.display(17)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Step 1
          ScryblCard(
            color: ScryblColors.successBg,
            borderColor: ScryblColors.successBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Langkah 1 • Identifikasi', style: TextStyle(fontWeight: FontWeight.w700, color: ScryblColors.successInk)),
                    ScryblPill(label: 'Benar', background: Color(0xFFDCFCE7), foreground: ScryblColors.successInk),
                  ],
                ),
                const SizedBox(height: 6),
                Text('a = 2,   b = −4,   c = −6', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.successInk)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Step 2
          ScryblCard(
            color: _step2Fixed ? ScryblColors.successBg : ScryblColors.dangerBg,
            borderColor: _step2Fixed ? ScryblColors.successBorder : ScryblColors.dangerBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Langkah 2 • Diskriminan',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: _step2Fixed ? ScryblColors.successInk : ScryblColors.dangerInk,
                      ),
                    ),
                    ScryblPill(
                      label: _step2Fixed ? 'Benar' : 'Cek Tanda',
                      background: _step2Fixed ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                      foreground: _step2Fixed ? ScryblColors.successInk : ScryblColors.danger,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _step2Input,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'D = (−4)² − 4(2)(−6) =',
                    filled: true,
                    fillColor: ScryblColors.surface,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 10),
                if (!_step2Fixed)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: ScryblColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ScryblColors.dangerBorder),
                    ),
                    child: const Row(
                      children: [
                        AruSpeechCard(pose: AruPose.math, showBubble: false, avatarSize: 48),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Koreksi Dazi: Minus kali minus hasilnya plus! Jadi 16 + 48 = 64.',
                            style: TextStyle(fontSize: 12, color: ScryblColors.dangerInk, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Step 3
          Opacity(
            opacity: _step2Fixed ? 1 : 0.55,
            child: ScryblCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Langkah 3 • Akar x₁ dan x₂', style: ScryblTypography.display(14)),
                      Text(
                        _step2Fixed ? 'x₁ = 3, x₂ = −1' : 'Selesaikan Langkah 2 terlebih dahulu.',
                        style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                      ),
                    ],
                  ),
                  ScryblPill(
                    label: _step2Fixed ? 'Terbuka' : 'Terkunci',
                    background: _step2Fixed ? ScryblColors.successBg : const Color(0xFFF1F5F9),
                    foreground: _step2Fixed ? ScryblColors.successInk : ScryblColors.inkMuted,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScryblPrimaryButton(
            label: _step2Fixed ? 'Selesai & Lanjut →' : 'Periksa Langkah 2',
            onPressed: _step2Fixed ? () => Navigator.pop(context) : _checkStep2,
          ),
        ],
      ),
    );
  }
}
