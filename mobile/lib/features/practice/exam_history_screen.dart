import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Riwayat & detail sesi ujian. Bersih tanpa Aru sesuai aturan mode ujian Scrybl.
class ExamHistoryScreen extends StatelessWidget {
  const ExamHistoryScreen({super.key});

  static const _sessions = [
    (
      title: 'Tryout Matematika — Bab Aljabar & Kuadrat',
      date: '27 Des 2026',
      score: 88,
      duration: '14 mnt',
      weakTopic: 'Diskriminan Persamaan Kuadrat',
    ),
    (
      title: 'Latihan Ujian Sains — Gaya & Gerak',
      date: '24 Des 2026',
      score: 76,
      duration: '18 mnt',
      weakTopic: 'Konversi Satuan Massa (g → kg)',
    ),
    (
      title: 'Simulasi Literasi Bahasa Indonesia',
      date: '20 Des 2026',
      score: 92,
      duration: '11 mnt',
      weakTopic: 'Kalimat Fakta vs Opini',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Ujian')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            color: ScryblColors.primarySoft,
            borderColor: ScryblColors.primaryBorder,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rata-rata Skor', style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                    Text('85,3 / 100', style: ScryblTypography.display(22, color: ScryblColors.primary)),
                  ],
                ),
                const ScryblPill(label: '3 Sesi Selesai'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._sessions.map((s) {
            final isHigh = s.score >= 85;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ScryblPill(
                          label: '${s.score} Poin',
                          background: isHigh ? ScryblColors.successBg : ScryblColors.warningBg,
                          foreground: isHigh ? ScryblColors.successInk : ScryblColors.warningInk,
                        ),
                        Text('${s.date} • ${s.duration}', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(s.title, style: ScryblTypography.display(14)),
                    const SizedBox(height: 4),
                    Text(
                      'Fokus ulang: ${s.weakTopic}',
                      style: ScryblTypography.body(12, color: ScryblColors.inkSecondary),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 6),
          ScryblPrimaryButton(
            label: 'Mulai Simulasi Ujian Baru',
            onPressed: () => Navigator.pushNamed(context, ScryblRoutes.examSimulator),
          ),
        ],
      ),
    );
  }
}
