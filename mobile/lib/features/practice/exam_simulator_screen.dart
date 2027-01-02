import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/practice_repository.dart';
import '../../core/data/scrybl_mock_data.dart';
import '../../core/models/learning_models.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Exam Simulator (Mode Ujian & Analisis Hasil):
/// ATURAN PRODUK: Saat ujian berlangsung, layar BERSIH TANPA maskot Dazi.
class ExamSimulatorScreen extends StatefulWidget {
  const ExamSimulatorScreen({super.key});

  @override
  State<ExamSimulatorScreen> createState() => _ExamSimulatorScreenState();
}

class _ExamSimulatorScreenState extends State<ExamSimulatorScreen> {
  List<ExamQuestion> _questions = List.of(ScryblMockData.examQuestions);
  String? _remoteExamId;
  String _examTitle = 'Tryout Matematika';
  int _initialSeconds = 45 * 60;
  int _currentIndex = 0;
  final Map<int, int> _answers = {};
  final Set<int> _doubtful = {};
  bool _submitted = false;
  bool _submitting = false;
  RemoteExamSubmitResult? _remoteResult;
  int _remainingSeconds = 45 * 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      if (_remainingSeconds <= 1) {
        _timer?.cancel();
        setState(() => _remainingSeconds = 0);
        _finishExam();
        return;
      }
      setState(() => _remainingSeconds--);
    });
    _loadRemoteExam();
  }

  Future<void> _loadRemoteExam() async {
    try {
      final exams = await PracticeRepository.instance.getExams();
      if (exams.isEmpty) return;
      final detail = await PracticeRepository.instance.getExamDetail(exams.first.id);
      if (!mounted || _submitted || _answers.isNotEmpty || detail.questions.isEmpty) return;
      setState(() {
        _remoteExamId = detail.id;
        _examTitle = detail.title;
        _initialSeconds = detail.durationMinutes * 60;
        _remainingSeconds = _initialSeconds;
        _currentIndex = 0;
        _questions = detail.questions
            .map(
              (q) => ExamQuestion(
                number: q.number,
                topic: q.topic,
                question: q.question,
                options: q.options,
                correctIndex: q.correctIndex,
              ),
            )
            .toList();
      });
    } catch (_) {
      // Fallback ke soal lokal ScryblMockData bila offline.
    }
  }

  Future<void> _finishExam() async {
    if (_submitting || _submitted) return;
    _timer?.cancel();
    setState(() => _submitting = true);
    final elapsed = (_initialSeconds - _remainingSeconds).clamp(1, _initialSeconds);
    if (ScryblAppState.instance.isAuthenticated && _remoteExamId != null) {
      try {
        final payload = <Map<String, int>>[];
        for (var i = 0; i < _questions.length; i++) {
          final sel = _answers[i];
          if (sel != null) {
            payload.add({'questionNumber': _questions[i].number, 'selectedIndex': sel});
          }
        }
        final res = await PracticeRepository.instance.submitExam(
          _remoteExamId!,
          answers: payload,
          durationSeconds: elapsed,
        );
        if (mounted) {
          _remoteResult = res;
          if (res.xpEarned > 0) ScryblAppState.instance.addXp(res.xpEarned);
        }
      } catch (_) {
        // Tetap tampilkan analisis lokal jika gagal kirim.
      }
    }
    ScryblAppState.instance.advanceQuest('q4');
    if (mounted) {
      setState(() {
        _submitting = false;
        _submitted = true;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int sec) {
    final safe = sec < 0 ? 0 : sec;
    final h = (safe ~/ 3600).toString().padLeft(2, '0');
    final m = ((safe % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (safe % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return _buildAnalysis();
    }

    final q = _questions[_currentIndex];
    final selected = _answers[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(_examTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: ScryblPill(
                label: _formatTime(_remainingSeconds),
                background: ScryblColors.dangerBg,
                foreground: ScryblColors.danger,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Navigasi Soal', style: ScryblTypography.body(12, weight: FontWeight.w700, color: ScryblColors.ink)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(_questions.length, (i) {
                    final isNow = i == _currentIndex;
                    final isDoubt = _doubtful.contains(i);
                    final isDone = _answers.containsKey(i);
                    final bg = isDoubt
                        ? ScryblColors.warningBg
                        : isDone
                            ? ScryblColors.primary
                            : isNow
                                ? ScryblColors.primarySoft
                                : ScryblColors.surface;
                    final fg = isDone
                        ? Colors.white
                        : isDoubt
                            ? ScryblColors.warningInk
                            : isNow
                                ? ScryblColors.primary
                                : ScryblColors.inkSecondary;

                    return InkWell(
                      onTap: () => setState(() => _currentIndex = i),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isNow
                                ? ScryblColors.primary
                                : isDoubt
                                    ? ScryblColors.warning
                                    : ScryblColors.border,
                            width: isNow ? 2 : 1,
                          ),
                        ),
                        child: Text('${i + 1}', style: ScryblTypography.body(12, weight: FontWeight.w700, color: fg)),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ScryblPill(label: 'Soal No. ${q.number}', background: const Color(0xFFF1F5F9), foreground: ScryblColors.inkSecondary),
                    Text('Tanpa bantuan AI', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(q.question, style: ScryblTypography.body(14, weight: FontWeight.w600, color: ScryblColors.ink)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(q.options.length, (optIdx) {
            final isSel = selected == optIdx;
            final letter = String.fromCharCode(65 + optIdx);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScryblCard(
                onTap: () => setState(() => _answers[_currentIndex] = optIdx),
                color: isSel ? ScryblColors.primarySoft : ScryblColors.surface,
                borderColor: isSel ? ScryblColors.primary : ScryblColors.border,
                child: Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSel ? ScryblColors.primary : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        letter,
                        style: ScryblTypography.body(12, weight: FontWeight.w700, color: isSel ? Colors.white : ScryblColors.ink),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        q.options[optIdx],
                        style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ScryblPrimaryButton(
                  label: _doubtful.contains(_currentIndex) ? 'Hapus Ragu' : 'Ragu-ragu',
                  outlined: true,
                  borderColor: ScryblColors.warningBorder,
                  onPressed: () => setState(() {
                    if (!_doubtful.add(_currentIndex)) _doubtful.remove(_currentIndex);
                  }),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ScryblPrimaryButton(
                  label: _submitting
                      ? 'Mengirim Jawaban...'
                      : (_currentIndex == _questions.length - 1
                          ? 'Selesai & Lihat Analisis'
                          : 'Selanjutnya →'),
                  onPressed: _submitting
                      ? null
                      : () {
                          if (_currentIndex == _questions.length - 1) {
                            _finishExam();
                          } else {
                            setState(() => _currentIndex++);
                          }
                        },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysis() {
    int correct = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) correct++;
    }
    final pct = _remoteResult?.score ??
        ((correct / (_questions.isEmpty ? 1 : _questions.length)) * 100).round();
    final shownCorrect = _remoteResult?.correctCount ?? correct;
    final shownTotal = _remoteResult?.totalQuestions ?? _questions.length;
    final weakTopic = (_remoteResult != null && _remoteResult!.weakTopic.isNotEmpty)
        ? _remoteResult!.weakTopic
        : 'Persamaan Kuadrat & Trigonometri';

    return Scaffold(
      appBar: AppBar(title: const Text('Analisis Hasil Tryout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text('$pct%', style: ScryblTypography.display(34, color: ScryblColors.primary)),
                const SizedBox(height: 4),
                Text(
                  '$shownCorrect Benar • ${shownTotal - shownCorrect} Salah',
                  style: ScryblTypography.body(14, weight: FontWeight.w600, color: ScryblColors.ink),
                ),
                if (_remoteResult != null && _remoteResult!.xpEarned > 0) ...[
                  const SizedBox(height: 6),
                  ScryblPill(
                    label: '+${_remoteResult!.xpEarned} XP Ujian',
                    background: ScryblColors.successBg,
                    foreground: ScryblColors.successInk,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          ScryblCard(
            color: ScryblColors.hintBg,
            borderColor: ScryblColors.hintBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScryblPill(label: 'Rekomendasi Mastery Path', background: Color(0xFFE0E7FF), foreground: ScryblColors.indigo),
                const SizedBox(height: 8),
                Text('Ulang Node: $weakTopic', style: ScryblTypography.display(15)),
                const SizedBox(height: 4),
                Text(
                  'Soal yang keliru otomatis masuk ke Bank Salah untuk dibedah bersama Dazi.',
                  style: ScryblTypography.body(12, color: ScryblColors.hintInk),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ScryblPrimaryButton(label: 'Kembali ke Beranda', onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}
