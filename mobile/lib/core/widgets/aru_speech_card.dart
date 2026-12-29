import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../models/aru_pose.dart';
import 'scrybl_animations.dart';

/// Komponen maskot chibi Dazi + speech bubble modern.
/// ATURAN PRODUK: Hanya gunakan di materi penjelasan berbasis TEKS,
/// Bank Salah, Latihan Terbimbing, Onboarding, dan AI Mentor —
/// JANGAN di layar Video, Splash, atau saat Exam Simulator berlangsung.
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
    final bubbleBorder = isHint ? ScryblColors.hintBorder : const Color(0xFFE2E8F0);
    final textColor = isHint ? ScryblColors.hintInk : ScryblColors.ink;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showBubble) ...[
          ScryblFadeSlide(
            duration: const Duration(milliseconds: 280),
            offsetY: 8,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 260),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: bubbleBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: bubbleBorder, width: 1.1),
                  boxShadow: [
                    BoxShadow(
                      color: ScryblColors.primary.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  bubbleText ?? pose.defaultBubbleText,
                  textAlign: TextAlign.center,
                  style: ScryblTypography.body(
                    12.5,
                    weight: FontWeight.w600,
                    color: textColor,
                    height: 1.35,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        ScryblFloat(
          amplitude: 3.0,
          child: Container(
            width: avatarSize,
            height: avatarSize,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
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
      decoration: BoxDecoration(
        color: ScryblColors.primarySoft,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.school_rounded,
        size: size * 0.48,
        color: ScryblColors.primary,
      ),
    );
  }
}
