import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Halaman Materi Teks:
/// - Menampilkan Aru di Slot 1 (Pembuka, menyesuaikan pose mapel), Slot 2 (Hint), dan Slot 3 (Penutup).
/// - Dilengkapi fitur Tap-to-Explain (bottom sheet analogi Aru) & Feynman Check.
class TextLessonScreen extends StatefulWidget {
  const TextLessonScreen({super.key});

  @override
  State<TextLessonScreen> createState() => _TextLessonScreenState();
}

class _TextLessonScreenState extends State<TextLessonScreen> {
  final _feynmanController = TextEditingController();
  bool _feynmanChecked = false;

  @override
  void dispose() {
    _feynmanController.dispose();
    super.dispose();
  }

  void _openTapToExplain() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ScryblColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const AruSpeechCard(pose: AruPose.hint, showBubble: false, avatarSize: 58),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ScryblPill(
                        label: 'Penjelasan Singkat Aru',
                        background: ScryblColors.hintBg,
                        foreground: ScryblColors.indigo,
                      ),
                      const SizedBox(height: 4),
                      Text('Analogi Sederhana', style: ScryblTypography.display(16)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ScryblCard(
              color: ScryblColors.hintBg,
              borderColor: ScryblColors.hintBorder,
              child: Text(
                'Bayangkan bola yang memantul tepat menyentuh lantai satu kali—itulah saat D = 0. Titik sentuhnya cuma satu, bukan dua!',
                style: ScryblTypography.body(13, color: ScryblColors.hintInk),
              ),
            ),
            const SizedBox(height: 14),
            ScryblPrimaryButton(label: 'Paham!', onPressed: () => Navigator.pop(ctx)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String subjectTitle = 'Persamaan Kuadrat';
    AruPose subjectPose = AruPose.math;
    if (args is Map<String, dynamic>) {
      if (args['title'] is String) subjectTitle = args['title'] as String;
      if (args['pose'] is AruPose) subjectPose = args['pose'] as AruPose;
    }

    return Scaffold(
      appBar: AppBar(title: Text('Lesson: $subjectTitle')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: ScryblPill(label: 'Materi Teks • Aru Aktif'),
          ),
          const SizedBox(height: 10),
          Text('Pengenalan $subjectTitle', style: ScryblTypography.display(22)),
          const SizedBox(height: 12),
          // Slot 1: Pembuka (sesuai mapel)
          ScryblCard(
            child: Row(
              children: [
                AruSpeechCard(
                  pose: subjectPose,
                  avatarSize: 64,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Baca ringkasan konsep ini pelan-pelan. Ketuk bagian yang di-highlight jika ingin penjelasan sederhana dari Aru.',
                    style: ScryblTypography.body(13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bentuk umum persamaan kuadrat dalam variabel x ditulis sebagai:',
                  style: ScryblTypography.body(13),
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
                  child: Text(
                    'ax² + bx + c = 0   (a ≠ 0)',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(16),
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: _openTapToExplain,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: ScryblColors.primarySoft,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ScryblColors.primaryBorder),
                    ),
                    child: Text(
                      'Tap di sini: "D = b² − 4ac bernilai nol" → Tanya Aru',
                      style: ScryblTypography.body(12, weight: FontWeight.w600, color: ScryblColors.primary),
                    ),
                  ),
                ),
              ],
            ),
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
          // Slot 3: Penutup + Feynman Check
          ScryblCard(
            child: Column(
              children: [
                const AruSpeechCard(
                  pose: AruPose.complete,
                  bubbleText: 'Mantap, siap cek pemahamanmu?',
                  avatarSize: 68,
                ),
                const SizedBox(height: 12),
                Text('Feynman Check ("Jelaskan Ulang")', style: ScryblTypography.display(15)),
                const SizedBox(height: 4),
                Text(
                  'Tulis 1–2 kalimat inti materi ini dengan bahasamu sendiri.',
                  textAlign: TextAlign.center,
                  style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _feynmanController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Contoh: Diskriminan menentukan jumlah akar real…',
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
                  onPressed: () => setState(() => _feynmanChecked = true),
                ),
                if (_feynmanChecked) ...[
                  const SizedBox(height: 10),
                  ScryblCard(
                    color: ScryblColors.successBg,
                    borderColor: ScryblColors.successBorder,
                    child: Text(
                      'Skor Pemahaman: 88% • Konsep intinya sudah tepat! Jangan lupa tambahkan syarat a ≠ 0 agar lengkap.',
                      style: ScryblTypography.body(12, weight: FontWeight.w500, color: ScryblColors.successInk),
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
  }
}
