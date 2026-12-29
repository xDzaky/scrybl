import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Halaman Video Lesson:
/// ATURAN PRODUK: Sengaja TANPA maskot Dazi agar pemutar video bersih tanpa distraksi.
class VideoLessonScreen extends StatelessWidget {
  const VideoLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String lessonTitle = 'Video Pembelajaran';
    String subjectName = 'Matematika';
    int? nodeIndex;
    if (args is Map) {
      if (args['title'] is String) lessonTitle = args['title'] as String;
      if (args['subject'] is String) subjectName = args['subject'] as String;
      if (args['nodeIndex'] is int) nodeIndex = args['nodeIndex'] as int;
    }

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final isAlreadyMastered =
            nodeIndex != null && state.isNodeMastered(subjectName, nodeIndex);

        return Scaffold(
          appBar: AppBar(title: Text('Video: $lessonTitle')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: ScryblPill(
                  label: 'Materi Video • Fokus Penuh',
                  background: ScryblColors.dangerBg,
                  foreground: ScryblColors.danger,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 210,
                decoration: BoxDecoration(
                  color: ScryblColors.ink,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.play_arrow_rounded,
                        size: 32,
                        color: ScryblColors.primary,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '04:12 / 12:30',
                      style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lessonTitle, style: ScryblTypography.display(17)),
                    const SizedBox(height: 6),
                    Text(
                      'Materi $subjectName ini sengaja dibuat bersih tanpa maskot agar siswa fokus penuh pada penjelasan visual dan catatan waktu.',
                      style: ScryblTypography.body(13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              ScryblPrimaryButton(
                label: nodeIndex == null
                    ? 'Selesai Menonton →'
                    : (isAlreadyMastered
                        ? 'Video Sudah Tuntas ✓'
                        : 'Selesaikan Video (+50 XP)'),
                onPressed: () {
                  if (nodeIndex != null && !isAlreadyMastered) {
                    final unlockedCert =
                        state.completeLessonNode(subjectName, nodeIndex);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          unlockedCert
                              ? 'Selamat! 5/5 bab $subjectName tuntas — Sertifikat Kelulusan terbuka!'
                              : 'Video "$lessonTitle" selesai! (+50 XP) Bab berikutnya terbuka.',
                        ),
                        action: unlockedCert
                            ? SnackBarAction(
                                label: 'Lihat Sertifikat',
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  ScryblRoutes.certificates,
                                ),
                              )
                            : null,
                      ),
                    );
                  }
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
