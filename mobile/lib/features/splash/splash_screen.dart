import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../onboarding/onboarding_screen.dart';

/// Splash Screen resmi Scrybl — konsep "Aru Float + Orbit Mapel":
/// Aru melayang lembut di atas logo_scrybl, dikelilingi 4 ikon mata pelajaran
/// yang mengorbit lambat dan tipis, dengan durasi nyaman (~3,2 detik)
/// dan transisi fade-out mulus menuju Onboarding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introCtrl;
  late final AnimationController _orbitCtrl;
  late final AnimationController _progressCtrl;

  late final Animation<double> _heroFade;
  late final Animation<double> _heroScale;
  late final Animation<double> _logoFade;
  late final Animation<Offset> _logoSlide;
  late final Animation<double> _taglineFade;

  Timer? _navTimer;

  static const _orbitIcons = [
    (icon: Icons.calculate_outlined, color: ScryblColors.primary),
    (icon: Icons.science_outlined, color: ScryblColors.indigo),
    (icon: Icons.menu_book_outlined, color: Color(0xFF0284C7)),
    (icon: Icons.code_rounded, color: Color(0xFF6D28D9)),
  ];

  @override
  void initState() {
    super.initState();

    _introCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _orbitCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _heroFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _heroScale = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.32, 0.8, curve: Curves.easeOut),
    );
    _logoSlide = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.32, 0.82, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );

    _introCtrl.forward();
    _progressCtrl.forward();

    _navTimer = Timer(const Duration(milliseconds: 3200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (_, __, ___) => const OnboardingScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _introCtrl.dispose();
    _orbitCtrl.dispose();
    _progressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FadeTransition(
                    opacity: _heroFade,
                    child: ScaleTransition(
                      scale: _heroScale,
                      child: SizedBox(
                        width: 210,
                        height: 210,
                        child: AnimatedBuilder(
                          animation: _orbitCtrl,
                          builder: (_, __) {
                            final angle = _orbitCtrl.value * 2 * math.pi;
                            final floatY = math.sin(angle * 2) * 5.0;
                            const radius = 82.0;

                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                // Lingkaran lintasan orbit tipis & halus
                                Container(
                                  width: radius * 2,
                                  height: radius * 2,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: ScryblColors.primary.withValues(alpha: 0.14),
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: radius * 1.45,
                                  height: radius * 1.45,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ScryblColors.primarySoft.withValues(alpha: 0.55),
                                  ),
                                ),
                                // Aru melayang pelan di pusat orbit
                                Transform.translate(
                                  offset: Offset(0, floatY),
                                  child: Container(
                                    width: 96,
                                    height: 96,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ScryblColors.primaryBorder,
                                        width: 1.8,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: ScryblColors.primary.withValues(alpha: 0.12),
                                          blurRadius: 20,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: Image.asset(
                                        'assets/images/aru1.jpeg',
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => const Icon(
                                          Icons.school_rounded,
                                          size: 42,
                                          color: ScryblColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // 4 ikon mata pelajaran mengorbit lambat (tetap tegak)
                                ...List.generate(_orbitIcons.length, (i) {
                                  final item = _orbitIcons[i];
                                  final a = angle + (i * math.pi / 2);
                                  final x = math.cos(a) * radius;
                                  final y = math.sin(a) * radius;
                                  return Transform.translate(
                                    offset: Offset(x, y),
                                    child: Container(
                                      width: 34,
                                      height: 34,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: item.color.withValues(alpha: 0.25),
                                          width: 1.1,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: ScryblColors.ink.withValues(alpha: 0.06),
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Icon(item.icon, size: 17, color: item.color),
                                    ),
                                  );
                                }),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FadeTransition(
                    opacity: _logoFade,
                    child: SlideTransition(
                      position: _logoSlide,
                      child: Image.asset(
                        'assets/images/logo_scrybl.jpeg',
                        width: 192,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Text(
                          'scrybl',
                          style: ScryblTypography.display(
                            34,
                            weight: FontWeight.w800,
                            color: ScryblColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  FadeTransition(
                    opacity: _taglineFade,
                    child: Text(
                      'Belajar lebih terarah bersama Aru',
                      style: ScryblTypography.body(
                        13,
                        weight: FontWeight.w500,
                        color: ScryblColors.inkMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Progress bar tipis biru-ungu seperti pita pembatas buku
            Positioned(
              left: 64,
              right: 64,
              bottom: 42,
              child: AnimatedBuilder(
                animation: _progressCtrl,
                builder: (_, __) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      height: 4,
                      color: ScryblColors.divider,
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: _progressCtrl.value.clamp(0.0, 1.0),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [ScryblColors.primary, ScryblColors.indigo],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
