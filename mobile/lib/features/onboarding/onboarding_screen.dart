import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/aru_speech_card.dart';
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
      bubble: 'Belajar jadi lebih rapi & terarah.',
      badge: 'Mastery Path',
      title: 'Pahami Tiap Bab Secara Bertahap',
      desc: 'Ikuti alur belajar terstruktur dari dasar hingga mahir, lengkap dengan penanda progres dan review otomatis.',
    ),
    (
      pose: AruPose.hint,
      bubble: 'Aku bantu di materi teks saja, ya!',
      badge: 'Aru • AI Mentor',
      title: 'Ditemani Aru di Materi Teks',
      desc: 'Aru hadir di pembuka, tips cepat, dan fitur Tap-to-Explain. Layar video dan ujian tetap bersih tanpa distraksi.',
    ),
    (
      pose: AruPose.complete,
      bubble: 'Siap jaga streak bareng?',
      badge: 'Retensi & Latihan',
      title: 'Bank Salah, Tryout & Daily Warmup',
      desc: 'Semua soal keliru otomatis tersimpan untuk dibedah ulang dengan jadwal spaced repetition agar tidak mudah lupa.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finish() {
    Navigator.pushReplacementNamed(context, ScryblRoutes.auth);
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _slides.length - 1;
    return Scaffold(
      backgroundColor: ScryblColors.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('scrybl', style: ScryblTypography.display(20, color: ScryblColors.primary)),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, ScryblRoutes.home),
                    child: Text('Lewati', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.inkMuted)),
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
                            Container(
                              width: 224,
                              height: 216,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ScryblColors.surface,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(color: ScryblColors.border),
                              ),
                              child: AruSpeechCard(
                                pose: s.pose,
                                bubbleText: s.bubble,
                                avatarSize: 120,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ScryblPill(label: s.badge),
                            const SizedBox(height: 10),
                            Text(
                              s.title,
                              textAlign: TextAlign.center,
                              style: ScryblTypography.display(22),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              s.desc,
                              textAlign: TextAlign.center,
                              style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) {
                  final active = i == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? ScryblColors.primary : ScryblColors.divider,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
              ScryblPrimaryButton(
                label: isLast ? 'Mulai Sekarang →' : 'Lanjut',
                onPressed: () {
                  if (isLast) {
                    _finish();
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOut,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
