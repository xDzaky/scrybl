import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/scrybl_animations.dart';
import '../../core/widgets/scrybl_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _index = 0;

  static const _slides = [
    (
      pose: AruPose.defaultPose,
      caption: 'Belajar lebih rapi & terarah',
      captionIcon: Icons.route_rounded,
      badge: 'Mastery Path',
      title: 'Pahami Tiap Bab\nSecara Bertahap',
      desc: 'Ikuti alur belajar terstruktur dari dasar hingga mahir, lengkap dengan penanda progres dan review otomatis.',
      accent: ScryblColors.primary,
      stageTop: Color(0xFFEFF6FF),
      stageBottom: Color(0xFFDBEAFE),
    ),
    (
      pose: AruPose.hint,
      caption: 'Aktif khusus di materi teks',
      captionIcon: Icons.lightbulb_outline_rounded,
      badge: 'Dazi • AI Mentor',
      title: 'Ditemani Dazi\ndi Materi Teks',
      desc: 'Dazi hadir di pembuka, tips cepat, dan fitur Tap-to-Explain. Layar video dan ujian tetap bersih tanpa distraksi.',
      accent: ScryblColors.indigo,
      stageTop: Color(0xFFEEF2FF),
      stageBottom: Color(0xFFE0E7FF),
    ),
    (
      pose: AruPose.complete,
      caption: 'Jaga streak harianmu bareng Dazi',
      captionIcon: Icons.local_fire_department_rounded,
      badge: 'Retensi & Latihan',
      title: 'Bank Salah, Tryout\n& Daily Warmup',
      desc: 'Semua soal keliru otomatis tersimpan untuk dibedah ulang dengan jadwal spaced repetition agar tidak mudah lupa.',
      accent: Color(0xFF0284C7),
      stageTop: Color(0xFFF0F9FF),
      stageBottom: Color(0xFFE0F2FE),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasSeenOnboarding', true);
    } catch (_) {}
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, ScryblRoutes.auth);
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _slides.length - 1;
    final current = _slides[_index];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'scrybl',
                    style: ScryblTypography.display(22, weight: FontWeight.w800, color: ScryblColors.primary),
                  ),
                  TextButton(
                    onPressed: _finish,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    ),
                    child: Text(
                      'Lewati',
                      style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.inkMuted),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) {
                    final s = _slides[i];
                    return Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Panggung bulat lembut tanpa kotak kaku
                            SizedBox(
                              width: 248,
                              height: 236,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 214,
                                    height: 214,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [s.stageTop, s.stageBottom.withValues(alpha: 0.65)],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 236,
                                    height: 236,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: s.accent.withValues(alpha: 0.14),
                                        width: 1.4,
                                      ),
                                    ),
                                  ),
                                  // Dekorasi titik minimal
                                  Positioned(
                                    top: 26,
                                    right: 28,
                                    child: Container(
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: s.accent.withValues(alpha: 0.35),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 34,
                                    left: 22,
                                    child: Container(
                                      width: 7,
                                      height: 7,
                                      decoration: BoxDecoration(
                                        color: s.accent.withValues(alpha: 0.25),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  // Karakter Dazi menyatu mulus
                                  ScryblFloat(
                                    amplitude: 4.5,
                                    child: ColorFiltered(
                                      colorFilter: const ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.darken,
                                      ),
                                      child: Image.asset(
                                        s.pose.assetPath,
                                        width: 164,
                                        height: 164,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.school_rounded,
                                          size: 84,
                                          color: s.accent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            // Floating editorial caption pill (bukan speech bubble kaku!)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: ScryblColors.canvas,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: s.accent.withValues(alpha: 0.20)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(s.captionIcon, size: 15, color: s.accent),
                                  const SizedBox(width: 6),
                                  Text(
                                    s.caption,
                                    style: ScryblTypography.body(
                                      12.5,
                                      weight: FontWeight.w600,
                                      color: s.accent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            ScryblPill(
                              label: s.badge,
                              background: s.stageTop,
                              foreground: s.accent,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              s.title,
                              textAlign: TextAlign.center,
                              style: ScryblTypography.display(25).copyWith(height: 1.2),
                            ),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                s.desc,
                                textAlign: TextAlign.center,
                                style: ScryblTypography.body(
                                  13.5,
                                  color: ScryblColors.inkSecondary,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) {
                  final active = i == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 26 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? current.accent : ScryblColors.divider,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [ScryblColors.primary, ScryblColors.indigo],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: ScryblColors.primary.withValues(alpha: 0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (isLast) {
                      _finish();
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    textStyle: ScryblTypography.body(15, weight: FontWeight.w700),
                  ),
                  child: Text(isLast ? 'Mulai Sekarang →' : 'Lanjut'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
