import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/practice_repository.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Riwayat & detail sesi ujian. Bersih tanpa Dazi sesuai aturan mode ujian Scrybl.
class ExamHistoryScreen extends StatefulWidget {
  const ExamHistoryScreen({super.key});

  @override
  State<ExamHistoryScreen> createState() => _ExamHistoryScreenState();
}

class _ExamHistoryScreenState extends State<ExamHistoryScreen> {
  static const _fallbackSessions = [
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

  String _avgText = '85,3 / 100';
  int _sessionCount = 3;
  List<({String title, String date, int score, String duration, String weakTopic})> _sessions =
      List.of(_fallbackSessions);

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final res = await PracticeRepository.instance.getExamHistory();
      if (!mounted || res.sessions.isEmpty) return;
      setState(() {
        _avgText = '${res.averageScore} / 100';
        _sessionCount = res.totalSessions;
        _sessions = res.sessions
            .map(
              (s) => (
                title: s.title,
                date: s.createdAt.length >= 10 ? s.createdAt.substring(0, 10) : s.createdAt,
                score: s.score,
                duration: '${(s.durationSeconds / 60).ceil()} mnt',
                weakTopic: s.weakTopic.isEmpty ? 'Tidak ada topik lemah' : s.weakTopic,
              ),
            )
            .toList();
      });
    } catch (_) {
      // Tetap tampilkan riwayat lokal saat offline.
    }
  }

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
                    Text(_avgText, style: ScryblTypography.display(22, color: ScryblColors.primary)),
                  ],
                ),
                ScryblPill(label: '$_sessionCount Sesi Selesai'),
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
