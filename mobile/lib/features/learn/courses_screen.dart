import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class _CourseItem {
  const _CourseItem({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.pose,
    required this.iconColor,
    required this.bgTop,
    required this.bgBottom,
    this.icon,
    this.emblemText,
  });

  final String title;
  final String subtitle;
  final double progress;
  final AruPose pose;
  final Color iconColor;
  final Color bgTop;
  final Color bgBottom;
  final IconData? icon;
  final String? emblemText;
}

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  static const _courses = [
    _CourseItem(
      title: 'Matematika',
      subtitle: 'Persamaan Kuadrat & Fungsi',
      progress: 0.72,
      pose: AruPose.math,
      icon: Icons.calculate_rounded,
      iconColor: Color(0xFF1D4ED8),
      bgTop: Color(0xFFEFF6FF),
      bgBottom: Color(0xFFDBEAFE),
    ),
    _CourseItem(
      title: 'Sains (Fisika & Kimia)',
      subtitle: 'Hukum Newton & Reaksi Dasar',
      progress: 0.54,
      pose: AruPose.science,
      icon: Icons.science_rounded,
      iconColor: Color(0xFF0F766E),
      bgTop: Color(0xFFF0FDFA),
      bgBottom: Color(0xFFCCFBF1),
    ),
    _CourseItem(
      title: 'Bahasa Indonesia',
      subtitle: 'Teks Argumentasi & Ide Pokok',
      progress: 0.80,
      pose: AruPose.language,
      icon: Icons.menu_book_rounded,
      iconColor: Color(0xFFDC2626),
      bgTop: Color(0xFFFEF2F2),
      bgBottom: Color(0xFFFEE2E2),
    ),
    _CourseItem(
      title: 'Bahasa Inggris',
      subtitle: 'Reading, Grammar & Conversation',
      progress: 0.65,
      pose: AruPose.language,
      icon: Icons.translate_rounded,
      iconColor: Color(0xFF4F46E5),
      bgTop: Color(0xFFEEF2FF),
      bgBottom: Color(0xFFE0E7FF),
    ),
    _CourseItem(
      title: 'Bahasa Jepang',
      subtitle: 'Hiragana, Katakana & Percakapan',
      progress: 0.30,
      pose: AruPose.language,
      emblemText: 'あ',
      iconColor: Color(0xFFDB2777),
      bgTop: Color(0xFFFDF2F8),
      bgBottom: Color(0xFFFCE7F3),
    ),
    _CourseItem(
      title: 'Bahasa Arab',
      subtitle: 'Kosakata & Nahwu/Sharaf Dasar',
      progress: 0.28,
      pose: AruPose.language,
      emblemText: 'ع',
      iconColor: Color(0xFF059669),
      bgTop: Color(0xFFECFDF5),
      bgBottom: Color(0xFFD1FAE5),
    ),
    _CourseItem(
      title: 'Bahasa Mandarin',
      subtitle: 'Pinyin, Nada & Hanzi Dasar (汉字)',
      progress: 0.22,
      pose: AruPose.language,
      emblemText: '汉',
      iconColor: Color(0xFFB91C1C),
      bgTop: Color(0xFFFEF2F2),
      bgBottom: Color(0xFFFECACA),
    ),
    _CourseItem(
      title: 'Rekayasa Perangkat Lunak (RPL)',
      subtitle: 'Git, Database SQL, OOP & UI/UX',
      progress: 0.68,
      pose: AruPose.cs,
      icon: Icons.terminal_rounded,
      iconColor: Color(0xFF0284C7),
      bgTop: Color(0xFFF0F9FF),
      bgBottom: Color(0xFFE0F2FE),
    ),
    _CourseItem(
      title: 'Informatika',
      subtitle: 'Algoritma & Struktur Data',
      progress: 0.41,
      pose: AruPose.cs,
      icon: Icons.code_rounded,
      iconColor: Color(0xFF7C3AED),
      bgTop: Color(0xFFF5F3FF),
      bgBottom: Color(0xFFEDE9FE),
    ),
    _CourseItem(
      title: 'Ekonomi & Statistika',
      subtitle: 'Permintaan, Penawaran & Data',
      progress: 0.35,
      pose: AruPose.economics,
      icon: Icons.bar_chart_rounded,
      iconColor: Color(0xFFD97706),
      bgTop: Color(0xFFFFFBEB),
      bgBottom: Color(0xFFFEF3C7),
    ),
    _CourseItem(
      title: 'Seni & Desain',
      subtitle: 'Proporsi & Teori Warna',
      progress: 0.62,
      pose: AruPose.art,
      icon: Icons.palette_rounded,
      iconColor: Color(0xFFC026D3),
      bgTop: Color(0xFFFDF4FF),
      bgBottom: Color(0xFFFAE8FF),
    ),
    _CourseItem(
      title: 'Sejarah & Budaya',
      subtitle: 'Peristiwa Dunia & Linimasa',
      progress: 0.48,
      pose: AruPose.history,
      icon: Icons.account_balance_rounded,
      iconColor: Color(0xFF9A3412),
      bgTop: Color(0xFFFFF7ED),
      bgBottom: Color(0xFFFFEDD5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          appBar: AppBar(title: Text(ScryblStrings.tr('Daftar Mata Pelajaran', 'Subjects'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
            children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ScryblColors.primary, ScryblColors.indigo],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: ScryblColors.primary.withValues(alpha: 0.22),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.auto_stories_rounded, size: 26, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_courses.length} Mata Pelajaran',
                        style: ScryblTypography.display(16, color: Colors.white),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Pilih mapel untuk membuka peta level belajarmu.',
                        style: ScryblTypography.body(12.5, color: const Color(0xFFDBEAFE)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._courses.map((c) {
            final progress = state.subjectProgress(c.title);
            final pct = (progress * 100).round();
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ScryblCard(
                padding: const EdgeInsets.all(14),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ScryblRoutes.masteryPath,
                    arguments: {
                      'title': c.title,
                      'pose': c.pose,
                      'progress': progress,
                      'accent': c.iconColor,
                    },
                  );
                },
                child: Row(
                  children: [
                    // Ikon logo mapel khusus dengan palet warna masing-masing
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [c.bgTop, c.bgBottom],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: c.iconColor.withValues(alpha: 0.18)),
                      ),
                      alignment: Alignment.center,
                      child: c.emblemText != null
                          ? Text(
                              c.emblemText!,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: c.iconColor,
                              ),
                            )
                          : Icon(c.icon, size: 26, color: c.iconColor),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  c.title,
                                  style: ScryblTypography.display(14.5),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              ScryblPill(
                                label: '$pct%',
                                background: c.bgTop,
                                foreground: c.iconColor,
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            c.subtitle,
                            style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 9),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 7,
                              backgroundColor: const Color(0xFFEFF2F7),
                              valueColor: AlwaysStoppedAnimation(c.iconColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.chevron_right_rounded, size: 20, color: ScryblColors.inkMuted),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
        );
      },
    );
  }
}
