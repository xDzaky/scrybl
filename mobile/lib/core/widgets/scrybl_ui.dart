import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import 'scrybl_animations.dart';

class ScryblCard extends StatelessWidget {
  const ScryblCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color = ScryblColors.surface,
    this.borderColor = ScryblColors.border,
    this.radius = 16,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: borderColor),
    );
    final card = Material(
      color: color,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? Padding(padding: padding, child: child)
          : InkWell(
              customBorder: shape,
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
    );
    if (onTap == null) return card;
    return ScryblPressScale(child: card);
  }
}

class ScryblPill extends StatelessWidget {
  const ScryblPill({
    super.key,
    required this.label,
    this.background = ScryblColors.primarySoft,
    this.foreground = ScryblColors.primary,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: ScryblTypography.body(11, weight: FontWeight.w600, color: foreground, height: 1.2),
      ),
    );
  }
}

class ScryblPrimaryButton extends StatelessWidget {
  const ScryblPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background = ScryblColors.primary,
    this.foreground = Colors.white,
    this.outlined = false,
    this.borderColor = ScryblColors.primaryBorder,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color background;
  final Color foreground;
  final bool outlined;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return ScryblPressScale(
      enabled: onPressed != null,
      child: SizedBox(
        width: double.infinity,
        child: Material(
          color: outlined ? ScryblColors.surface : background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: outlined ? BorderSide(color: borderColor, width: 1.5) : BorderSide.none,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: ScryblTypography.body(
                  14,
                  weight: FontWeight.w700,
                  color: outlined ? ScryblColors.primary : foreground,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
