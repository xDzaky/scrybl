import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  static const _courses = [
    (
      title: 'Matematika',
      subtitle: 'Persamaan Kuadrat & Fungsi',
      progress: 0.72,
      pose: AruPose.math,
      openPath: true,
    ),
    (
      title: 'Sains (Fisika & Kimia)',
      subtitle: 'Hukum Newton & Reaksi Dasar',
      progress: 0.54,
      pose: AruPose.science,
      openPath: false,
    ),
    (
      title: 'Bahasa & Literasi',
      subtitle: 'Teks Argumentasi & Ide Pokok',
      progress: 0.80,
      pose: AruPose.language,
      openPath: false,
    ),
    (
      title: 'Informatika',
      subtitle: 'Algoritma & Struktur Data',
      progress: 0.41,
      pose: AruPose.cs,
      openPath: false,
    ),
    (
      title: 'Ekonomi & Statistika',
      subtitle: 'Permintaan, Penawaran & Data',
      progress: 0.35,
      pose: AruPose.economics,
      openPath: false,
    ),
    (
      title: 'Seni & Desain',
      subtitle: 'Proporsi & Teori Warna',
      progress: 0.62,
      pose: AruPose.art,
      openPath: false,
    ),
    (
      title: 'Sejarah & Budaya',
      subtitle: 'Peristiwa Dunia & Linimasa',
      progress: 0.48,
      pose: AruPose.history,
      openPath: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Mata Pelajaran')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            color: ScryblColors.primarySoft,
            borderColor: ScryblColors.primaryBorder,
            child: Row(
              children: [
                const AruSpeechCard(pose: AruPose.defaultPose, showBubble: false, avatarSize: 52),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('7 Mapel Tersedia', style: ScryblTypography.display(15, color: ScryblColors.primary)),
                      Text(
                        'Setiap materi teks ditemani pose Aru sesuai mata pelajarannya.',
                        style: ScryblTypography.body(12, color: ScryblColors.inkSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._courses.map((c) {
            final pct = (c.progress * 100).round();
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ScryblCard(
                onTap: () {
                  if (c.openPath) {
                    Navigator.pushNamed(context, ScryblRoutes.masteryPath);
                  } else {
                    Navigator.pushNamed(
                      context,
                      ScryblRoutes.textLesson,
                      arguments: {'title': c.title, 'pose': c.pose},
                    );
                  }
                },
                child: Row(
                  children: [
                    AruSpeechCard(pose: c.pose, showBubble: false, avatarSize: 56),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  c.title,
                                  style: ScryblTypography.display(14),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              ScryblPill(label: '$pct%'),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(c.subtitle, style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: c.progress,
                              minHeight: 7,
                              backgroundColor: ScryblColors.divider,
                              valueColor: const AlwaysStoppedAnimation(ScryblColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
