import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../auth/auth_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../shell/main_shell.dart';

/// Splash Screen resmi Scrybl — logo scrybl menyatu mulus (tanpa kotak)
/// dengan animasi halo/ripple lembut dan progress bar cobalt-indigo.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introCtrl;
  late final AnimationController _pulseCtrl;
  late final AnimationController _progressCtrl;

  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;

  Timer? _navTimer;

  @override
  void initState() {
    super.initState();

    _introCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _logoFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.45, 1.0, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.45, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _introCtrl.forward();
    _progressCtrl.forward();

    _navTimer = Timer(const Duration(milliseconds: 3200), () async {
      if (!mounted) return;
      final state = ScryblAppState.instance;
      Widget target;
      if (state.isAuthenticated) {
        unawaited(state.syncFromBackend());
        target = const MainShell();
      } else {
        bool seenOnboarding = false;
        try {
          final prefs = await SharedPreferences.getInstance();
          seenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;
        } catch (_) {}
        target = seenOnboarding ? const AuthScreen() : const OnboardingScreen();
      }
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (_, __, ___) => target,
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
    _pulseCtrl.dispose();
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
            // Soft ambient top & bottom tint agar layar terasa hidup namun tetap bersih
            Positioned(
              top: -120,
              right: -90,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ScryblColors.primarySoft.withValues(alpha: 0.75),
                      Colors.white.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -140,
              left: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ScryblColors.hintBg.withValues(alpha: 0.65),
                      Colors.white.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            // Fokus tunggal di tengah: Logo Scrybl TANPA kotak putih
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: SizedBox(
                        width: 280,
                        height: 280,
                        child: AnimatedBuilder(
                          animation: _pulseCtrl,
                          builder: (_, __) {
                            final angle = _pulseCtrl.value * 2 * math.pi;
                            final breathe = (math.sin(angle) + 1) / 2;
                            final ring1Scale = 0.88 + (_pulseCtrl.value * 0.24);
                            final ring1Alpha = (1.0 - _pulseCtrl.value) * 0.22;
                            final ring2Phase = (_pulseCtrl.value + 0.5) % 1.0;
                            final ring2Scale = 0.88 + (ring2Phase * 0.24);
                            final ring2Alpha = (1.0 - ring2Phase) * 0.18;

                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                // Dual concentric expanding ripple rings
                                Transform.scale(
                                  scale: ring1Scale,
                                  child: Container(
                                    width: 215,
                                    height: 215,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ScryblColors.primary.withValues(alpha: ring1Alpha),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                                Transform.scale(
                                  scale: ring2Scale,
                                  child: Container(
                                    width: 215,
                                    height: 215,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ScryblColors.indigo.withValues(alpha: ring2Alpha),
                                        width: 1.2,
                                      ),
                                    ),
                                  ),
                                ),
                                // Glow radial lembut tanpa batas keras
                                Container(
                                  width: 210 + (breathe * 14),
                                  height: 210 + (breathe * 14),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        const Color(0xFFDBEAFE).withValues(alpha: 0.42),
                                        const Color(0xFFEEF2FF).withValues(alpha: 0.24),
                                        Colors.white.withValues(alpha: 0.0),
                                      ],
                                      stops: const [0.0, 0.55, 1.0],
                                    ),
                                  ),
                                ),
                                // Orbiting minimal glowing dots (halus & elegan)
                                ...List.generate(3, (i) {
                                  final a = angle + (i * 2 * math.pi / 3);
                                  const r = 104.0;
                                  return Transform.translate(
                                    offset: Offset(math.cos(a) * r, math.sin(a) * r),
                                    child: Container(
                                      width: i == 0 ? 7 : 5,
                                      height: i == 0 ? 7 : 5,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: const LinearGradient(
                                          colors: [ScryblColors.primary, ScryblColors.indigo],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: ScryblColors.primary.withValues(alpha: 0.35),
                                            blurRadius: 6,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                                // Logo Scrybl menyatu mulus tanpa kotak/border/shadow persegi
                                Transform.scale(
                                  scale: 0.98 + breathe * 0.04,
                                  child: ColorFiltered(
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.darken,
                                    ),
                                    child: ShaderMask(
                                      blendMode: BlendMode.dstIn,
                                      shaderCallback: (bounds) => const RadialGradient(
                                        radius: 0.62,
                                        colors: [Colors.white, Colors.white, Colors.transparent],
                                        stops: [0.0, 0.72, 1.0],
                                      ).createShader(bounds),
                                      child: Image.asset(
                                        'assets/images/logo_scrybl.jpeg',
                                        width: 186,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => Text(
                                          'scrybl',
                                          textAlign: TextAlign.center,
                                          style: ScryblTypography.display(
                                            38,
                                            weight: FontWeight.w800,
                                            color: ScryblColors.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  FadeTransition(
                    opacity: _taglineFade,
                    child: SlideTransition(
                      position: _taglineSlide,
                      child: Text(
                        ScryblStrings.t('Belajar lebih terarah bersama Dazi'),
                        textAlign: TextAlign.center,
                        style: ScryblTypography.body(
                          14,
                          weight: FontWeight.w500,
                          color: ScryblColors.inkMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Progress bar tipis gradient cobalt-indigo
            Positioned(
              left: 72,
              right: 72,
              bottom: 44,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _progressCtrl,
                    builder: (_, __) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          height: 4.5,
                          color: const Color(0xFFE2E8F0),
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: _progressCtrl.value.clamp(0.0, 1.0),
                            child: Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF0EA5E9), ScryblColors.primary, ScryblColors.indigo],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
