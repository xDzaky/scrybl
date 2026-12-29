import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Halaman Materi Teks:
/// - Menampilkan Dazi di Slot 1 (Pembuka), Slot 2 (Hint), dan Slot 3 (Penutup).
/// - Dilengkapi Tap-to-Explain, Tanya Jawab Per Paragraf (Inline Comment),
///   Ringkasan Otomatis (TL;DR Card), Mind Map shortcut, dan Mode Feynman Interaktif.
class TextLessonScreen extends StatefulWidget {
  const TextLessonScreen({super.key});

  @override
  State<TextLessonScreen> createState() => _TextLessonScreenState();
}

class _TextLessonScreenState extends State<TextLessonScreen> {
  final _feynmanController = TextEditingController();
  bool _showTldr = false;
  int? _feynmanScore;
  String _feynmanFeedback = '';

  @override
  void dispose() {
    _feynmanController.dispose();
    super.dispose();
  }

  void _evaluateFeynman(ScryblAppState state) {
    final text = _feynmanController.text.trim().toLowerCase();
    if (text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tulis minimal 1 kalimat singkat pakai bahasamu sendiri ya.'),
        ),
      );
      return;
    }

    int score = 55;
    final missing = <String>[];
    if (text.contains('diskriminan') || text.contains('d =') || text.contains('b²') || text.contains('b^2')) {
      score += 18;
    } else {
      missing.add('sebutkan peran diskriminan (D = b² − 4ac)');
    }
    if (text.contains('akar') || text.contains('solusi') || text.contains('nilai x')) {
      score += 15;
    } else {
      missing.add('jelaskan jumlah akar real');
    }
    if (text.contains('a ≠ 0') || text.contains('a != 0') || text.contains('bukan nol') || text.contains('tidak boleh nol')) {
      score += 12;
    } else {
      missing.add('tambahkan syarat a ≠ 0');
    }

    final finalScore = score.clamp(50, 100);
    final feedback = missing.isEmpty
        ? 'Luar biasa! Penjelasanmu runtut, akurat, dan lengkap. (+25 XP)'
        : 'Pemahamanmu sudah bagus! Agar lebih sempurna, coba ${missing.join(' dan ')}. (+25 XP)';

    setState(() {
      _feynmanScore = finalScore;
      _feynmanFeedback = feedback;
    });
    state.addXp(25);
    state.advanceQuest('q2');
  }

  void _openInlineComment(ScryblAppState state, String paraKey, String paraText) {
    final noteCtrl = TextEditingController(text: state.paragraphNotes[paraKey] ?? '');
    String? daziReply;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ScryblColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            12,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const AruSpeechCard(pose: AruPose.hint, showBubble: false, avatarSize: 50),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ScryblPill(
                          label: 'Inline Comment & Tanya Dazi',
                          background: ScryblColors.hintBg,
                          foreground: ScryblColors.indigo,
                        ),
                        const SizedBox(height: 3),
                        Text('Catatan Paragraf', style: ScryblTypography.display(15.5)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F8FC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ScryblColors.border),
                ),
                child: Text(
                  '“$paraText”',
                  style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)
                      .copyWith(fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Tulis catatan pribadimu atau pertanyaan untuk Dazi...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: ScryblColors.border),
                  ),
                ),
              ),
              if (daziReply != null) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: ScryblColors.hintBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ScryblColors.hintBorder),
                  ),
                  child: Text(
                    'Dazi: $daziReply',
                    style: ScryblTypography.body(12, color: ScryblColors.hintInk),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setSheetState(() {
                          daziReply =
                              'Intinya bagian ini menjadi syarat utama supaya rumus tetap valid. Bayangkan seperti pondasi rumah—kalau a = 0, persamaannya berubah jadi garis lurus biasa!';
                        });
                      },
                      icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                      label: const Text('Tanya Dazi'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: ScryblColors.primary),
                      onPressed: () {
                        state.saveParagraphNote(paraKey, noteCtrl.text);
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Catatan paragraf disimpan.')),
                        );
                      },
                      child: const Text('Simpan Catatan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String subjectTitle = 'Persamaan Kuadrat';
    AruPose subjectPose = AruPose.math;
    if (args is Map) {
      if (args['title'] is String) subjectTitle = args['title'] as String;
      if (args['pose'] is AruPose) subjectPose = args['pose'] as AruPose;
    }

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final p1Key = '${subjectTitle}_p1';
        final hasNote = state.paragraphNotes.containsKey(p1Key);

        return Scaffold(
          appBar: AppBar(
            title: Text('Lesson: $subjectTitle'),
            actions: [
              IconButton(
                tooltip: 'Lihat Mind Map Bab',
                onPressed: () => Navigator.pushNamed(context, ScryblRoutes.mindMap),
                icon: const Icon(Icons.account_tree_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  const ScryblPill(label: 'Materi Teks • Dazi Aktif'),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.mindMap),
                    child: const ScryblPill(
                      label: 'Buka Mind Map',
                      background: ScryblColors.hintBg,
                      foreground: ScryblColors.indigo,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text('Pengenalan $subjectTitle', style: ScryblTypography.display(22)),
              const SizedBox(height: 12),
              // Slot 1: Pembuka (sesuai mapel)
              ScryblCard(
                child: Row(
                  children: [
                    AruSpeechCard(pose: subjectPose, avatarSize: 64),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Baca ringkasan konsep ini pelan-pelan. Ketuk paragraf mana pun untuk catatan pribadi atau tanya Dazi langsung.',
                        style: ScryblTypography.body(13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Kartu materi dengan Inline Comment per paragraf
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => _openInlineComment(
                        state,
                        p1Key,
                        'Bentuk umum persamaan kuadrat dalam variabel x ditulis sebagai ax² + bx + c = 0 dengan syarat a ≠ 0.',
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                'Bentuk umum persamaan kuadrat dalam variabel x ditulis sebagai:',
                                style: ScryblTypography.body(13),
                              ),
                            ),
                            Icon(
                              hasNote ? Icons.sticky_note_2_rounded : Icons.chat_bubble_outline_rounded,
                              size: 16,
                              color: hasNote ? ScryblColors.primary : ScryblColors.inkMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (hasNote) ...[
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFFDE68A)),
                        ),
                        child: Text(
                          'Catatanmu: ${state.paragraphNotes[p1Key]}',
                          style: ScryblTypography.body(11.5, color: const Color(0xFF92400E)),
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: ScryblColors.divider),
                      ),
                      child: Text(
                        'ax² + bx + c = 0   (a ≠ 0)',
                        textAlign: TextAlign.center,
                        style: ScryblTypography.display(16),
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _openInlineComment(
                        state,
                        '${subjectTitle}_p2',
                        'D = b² − 4ac bernilai nol artinya persamaan memiliki tepat satu akar kembar.',
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                        decoration: BoxDecoration(
                          color: ScryblColors.primarySoft,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: ScryblColors.primaryBorder),
                        ),
                        child: Text(
                          'Tap di sini: "D = b² − 4ac bernilai nol" → Catatan / Tanya Dazi',
                          style: ScryblTypography.body(
                            12,
                            weight: FontWeight.w600,
                            color: ScryblColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Tombol & Kartu Ringkasan Otomatis (TL;DR Card)
              OutlinedButton.icon(
                onPressed: () => setState(() => _showTldr = !_showTldr),
                icon: Icon(
                  _showTldr ? Icons.expand_less_rounded : Icons.summarize_outlined,
                  size: 18,
                ),
                label: Text(_showTldr ? 'Sembunyikan Ringkasan TL;DR' : 'Ringkasan Otomatis (TL;DR 5 Poin)'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ScryblColors.indigo,
                  side: const BorderSide(color: ScryblColors.hintBorder),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 240),
                crossFadeState: _showTldr ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                firstChild: Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ScryblColors.hintBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ScryblColors.hintBorder),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5 Poin Inti Materi (TL;DR)',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: ScryblColors.hintInk,
                        ),
                      ),
                      SizedBox(height: 8),
                      _BulletPoint('1. Bentuk umum selalu ax² + bx + c = 0 dengan syarat a ≠ 0.'),
                      _BulletPoint('2. Nilai diskriminan dihitung dengan rumus D = b² − 4ac.'),
                      _BulletPoint('3. D > 0 menghasilkan dua akar real berbeda; D = 0 akar kembar.'),
                      _BulletPoint('4. D < 0 berarti persamaan tidak memiliki akar real.'),
                      _BulletPoint('5. Gunakan tanda kurung saat mengkuadratkan bilangan negatif.'),
                    ],
                  ),
                ),
                secondChild: const SizedBox.shrink(),
              ),
              const SizedBox(height: 12),
              // Slot 2: Hint
              const ScryblCard(
                color: ScryblColors.hintBg,
                borderColor: ScryblColors.hintBorder,
                child: Row(
                  children: [
                    AruSpeechCard(
                      pose: AruPose.hint,
                      bubbleText: 'Awas tanda minus!',
                      avatarSize: 60,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Saat menghitung b² − 4ac, selalu kurung bilangan negatif agar tidak salah tanda.',
                        style: TextStyle(fontSize: 13, color: ScryblColors.hintInk, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Slot 3: Penutup + Mode Feynman Interaktif
              ScryblCard(
                child: Column(
                  children: [
                    const AruSpeechCard(
                      pose: AruPose.complete,
                      bubbleText: 'Mantap, siap cek pemahamanmu?',
                      avatarSize: 68,
                    ),
                    const SizedBox(height: 12),
                    Text('Mode Feynman Interaktif', style: ScryblTypography.display(15)),
                    const SizedBox(height: 4),
                    Text(
                      'Jelaskan inti materi ini dengan bahasamu sendiri, Dazi akan menilai dan memberi koreksi.',
                      textAlign: TextAlign.center,
                      style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _feynmanController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Contoh: Diskriminan D = b² − 4ac menentukan jumlah akar real dengan syarat a ≠ 0…',
                        hintStyle: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                        filled: true,
                        fillColor: ScryblColors.canvas,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: ScryblColors.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ScryblPrimaryButton(
                      label: 'Nilai Pemahamanku',
                      outlined: true,
                      onPressed: () => _evaluateFeynman(state),
                    ),
                    if (_feynmanScore != null) ...[
                      const SizedBox(height: 10),
                      ScryblCard(
                        color: _feynmanScore! >= 80
                            ? ScryblColors.successBg
                            : ScryblColors.warningBg,
                        borderColor: _feynmanScore! >= 80
                            ? ScryblColors.successBorder
                            : const Color(0xFFFDE68A),
                        child: Text(
                          'Skor Pemahaman: $_feynmanScore% • $_feynmanFeedback',
                          style: ScryblTypography.body(
                            12,
                            weight: FontWeight.w600,
                            color: _feynmanScore! >= 80
                                ? ScryblColors.successInk
                                : ScryblColors.warningInk,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblPrimaryButton(
                label: 'Start Practice →',
                onPressed: () => Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BulletPoint extends StatelessWidget {
  const _BulletPoint(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12.5, color: ScryblColors.hintInk, height: 1.38),
      ),
    );
  }
}
