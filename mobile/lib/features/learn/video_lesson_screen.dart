import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Halaman Video Lesson:
/// ATURAN PRODUK: Sengaja TANPA maskot Aru agar pemutar video bersih tanpa distraksi.
class VideoLessonScreen extends StatelessWidget {
  const VideoLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('20 / Video Lesson — Functions')),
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
                  child: Icon(Icons.play_arrow_rounded, size: 32, color: ScryblColors.primary),
                ),
                SizedBox(height: 10),
                Text('04:12 / 12:30', style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ScryblCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Memahami Grafik Fungsi', style: ScryblTypography.display(17)),
                const SizedBox(height: 6),
                Text(
                  'Halaman ini sengaja dibuat bersih tanpa maskot Dazi agar siswa fokus penuh pada penjelasan visual dan catatan waktu.',
                  style: ScryblTypography.body(13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ScryblPrimaryButton(label: 'Next Lesson →', onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}
