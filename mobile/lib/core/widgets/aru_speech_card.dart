import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../models/aru_pose.dart';
import 'scrybl_animations.dart';

/// Komponen maskot chibi Aru + speech bubble di atas kepala.
/// ATURAN PRODUK: Hanya gunakan di materi penjelasan berbasis TEKS,
/// Bank Salah, Latihan Terbimbing, Onboarding, Splash, dan AI Mentor —
/// JANGAN di layar Video atau saat Exam Simulator berlangsung.
class AruSpeechCard extends StatelessWidget {
  const AruSpeechCard({
    super.key,
    required this.pose,
    this.bubbleText,
    this.avatarSize = 68,
    this.showBubble = true,
  });

  final AruPose pose;
  final String? bubbleText;
  final double avatarSize;
  final bool showBubble;

  @override
  Widget build(BuildContext context) {
    final isHint = pose.isHint;
    final bubbleBg = isHint ? ScryblColors.hintBg : ScryblColors.surface;
    final bubbleBorder = isHint ? ScryblColors.hintBorder : ScryblColors.border;
    final textColor = isHint ? ScryblColors.hintInk : ScryblColors.ink;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showBubble) ...[
          ScryblFadeSlide(
            duration: const Duration(milliseconds: 280),
            offsetY: 8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 220),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: bubbleBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: bubbleBorder),
                      boxShadow: [
                        BoxShadow(
                          color: ScryblColors.ink.withValues(alpha: 0.06),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      bubbleText ?? pose.defaultBubbleText,
                      textAlign: TextAlign.center,
                      style: ScryblTypography.body(
                        12,
                        weight: FontWeight.w500,
                        color: textColor,
                        height: 1.33,
                      ),
                    ),
                  ),
                ),
                CustomPaint(
                  size: const Size(12, 6),
                  painter: _TailPainter(fillColor: bubbleBg, strokeColor: bubbleBorder),
                ),
              ],
            ),
          ),
        ],
        ScryblFloat(
          amplitude: 3.0,
          child: Container(
            width: avatarSize,
            height: avatarSize,
            decoration: BoxDecoration(
              color: ScryblColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              pose.assetPath,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _AruFallbackAvatar(size: avatarSize),
            ),
          ),
        ),
      ],
    );
  }
}

class _AruFallbackAvatar extends StatelessWidget {
  const _AruFallbackAvatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ScryblColors.primarySoft,
      alignment: Alignment.center,
      child: Icon(
        Icons.school_rounded,
        size: size * 0.48,
        color: ScryblColors.primary,
      ),
    );
  }
}

class _TailPainter extends CustomPainter {
  const _TailPainter({required this.fillColor, required this.strokeColor});

  final Color fillColor;
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final fillPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(fillPath, Paint()..color = fillColor);

    final strokePath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0);
    canvas.drawPath(
      strokePath,
      Paint()
        ..color = strokeColor
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _TailPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor || oldDelegate.strokeColor != strokeColor;
}
