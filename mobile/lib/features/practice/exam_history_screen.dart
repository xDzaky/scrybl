import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/practice_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';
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

  String _avgText = '0 / 100';
  int _sessionCount = 0;
  bool _loading = false;
  List<({String title, String date, int score, String duration, String weakTopic})> _sessions = [];

  @override
  void initState() {
    super.initState();
    if (ScryblAppState.instance.isAuthenticated) {
      _loading = true;
      _loadHistory();
    } else {
      _avgText = '85,3 / 100';
      _sessionCount = _fallbackSessions.length;
      _sessions = List.of(_fallbackSessions);
    }
  }

  Future<void> _loadHistory() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final res = await PracticeRepository.instance.getExamHistory();
      if (!mounted) return;
      setState(() {
        _loading = false;
        _avgText = res.totalSessions == 0 ? '0 / 100' : '${res.averageScore} / 100';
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
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final localRecords = ScryblAppState.instance.localExamHistory
            .map(
              (r) => (
                title: r.title,
                date: r.date,
                score: r.score,
                duration: r.duration,
                weakTopic: r.weakTopic,
              ),
            )
            .toList();
        final combinedSessions = [...localRecords, ..._sessions];
        final displayCount = localRecords.isEmpty ? _sessionCount : combinedSessions.length;
        final displayAvg = localRecords.isEmpty
            ? _avgText
            : '${(combinedSessions.fold<int>(0, (s, e) => s + e.score) / combinedSessions.length).toStringAsFixed(1).replaceAll('.', ',')} / 100';

        return Scaffold(
          appBar: AppBar(title: Text(ScryblStrings.t('Riwayat Ujian'))),
          body: RefreshIndicator(
            onRefresh: _loadHistory,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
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
                          Text(displayAvg, style: ScryblTypography.display(22, color: ScryblColors.primary)),
                        ],
                      ),
                      ScryblPill(label: '$displayCount Sesi Selesai'),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (_loading)
                  const ScryblShimmerList(itemCount: 3, itemHeight: 102)
                else if (combinedSessions.isEmpty)
                  const ScryblEmptyState(
                    icon: Icons.history_edu_outlined,
                    title: 'Belum Ada Riwayat Ujian',
                    description: 'Mulai simulasi ujian pertamamu untuk memantau perkembangan skor.',
                  )
                else
                  ...combinedSessions.map((s) {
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
          ),
        );
      },
    );
  }
}
