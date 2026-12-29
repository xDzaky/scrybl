import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';

class ScryblNavItem {
  const ScryblNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Bottom Navigation Bar konsep #02 (Concave Notched Dock) versi putih bersih:
/// - Bar putih melayang dengan border tipis & bayangan halus.
/// - Cekungan melengkung (notch) meluncur halus mengikuti tab aktif.
/// - Bubble bulat cobalt ber-ring putih melompat tepat di dalam cekungan.
class ScryblNotchedNavBar extends StatefulWidget {
  const ScryblNotchedNavBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  final int currentIndex;
  final List<ScryblNavItem> items;
  final ValueChanged<int> onTap;

  @override
  State<ScryblNotchedNavBar> createState() => _ScryblNotchedNavBarState();
}

class _ScryblNotchedNavBarState extends State<ScryblNotchedNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late Animation<double> _position;
  late double _lastTarget;

  @override
  void initState() {
    super.initState();
    _lastTarget = widget.currentIndex.toDouble();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 340),
    );
    _position = AlwaysStoppedAnimation<double>(_lastTarget);
  }

  @override
  void didUpdateWidget(covariant ScryblNotchedNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      final begin = _position.value;
      _lastTarget = widget.currentIndex.toDouble();
      _position = Tween<double>(begin: begin, end: _lastTarget).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
      );
      _ctrl
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const barHeight = 64.0;
    const bubbleSize = 48.0;
    const bubbleLift = 20.0;
    const totalHeight = barHeight + bubbleLift;
    const horizontalMargin = 12.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(horizontalMargin, 0, horizontalMargin, 10),
        child: SizedBox(
          height: totalHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final count = widget.items.length;
              final slotWidth = width / count;

              return AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  final pos = _position.value;
                  final centerX = slotWidth * (pos + 0.5);
                  // Sedikit pantulan naik saat bubble berpindah di tengah perjalanan
                  final hop = _ctrl.isAnimating
                      ? (1 - (2 * _ctrl.value - 1).abs()) * 5.0
                      : 0.0;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Latar dock putih melayang + cekungan notch yang ikut meluncur
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: barHeight,
                        child: CustomPaint(
                          painter: _WhiteNotchDockPainter(
                            centerX: centerX,
                            fillColor: ScryblColors.surface,
                            borderColor: ScryblColors.border,
                            shadowColor: ScryblColors.ink.withValues(alpha: 0.08),
                          ),
                        ),
                      ),
                      // Bubble bulat cobalt aktif ber-ring putih
                      Positioned(
                        left: centerX - bubbleSize / 2,
                        top: 2 - hop,
                        child: Container(
                          width: bubbleSize,
                          height: bubbleSize,
                          decoration: BoxDecoration(
                            color: ScryblColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3.5),
                            boxShadow: [
                              BoxShadow(
                                color: ScryblColors.primary.withValues(alpha: 0.28),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            transitionBuilder: (child, anim) => ScaleTransition(
                              scale: Tween<double>(begin: 0.78, end: 1.0).animate(anim),
                              child: FadeTransition(opacity: anim, child: child),
                            ),
                            child: Icon(
                              widget.items[widget.currentIndex].activeIcon,
                              key: ValueKey(widget.currentIndex),
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                      // Area sentuh, ikon tidak aktif, dan label tab
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: barHeight,
                        child: Row(
                          children: List.generate(count, (i) {
                            final item = widget.items[i];
                            final active = i == widget.currentIndex;
                            return Expanded(
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                splashColor: ScryblColors.primarySoft,
                                highlightColor: Colors.transparent,
                                onTap: () => widget.onTap(i),
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 9, top: 8),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AnimatedOpacity(
                                        opacity: active ? 0.0 : 1.0,
                                        duration: const Duration(milliseconds: 160),
                                        child: Icon(
                                          item.icon,
                                          size: 22,
                                          color: ScryblColors.inkMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      AnimatedDefaultTextStyle(
                                        duration: const Duration(milliseconds: 180),
                                        style: ScryblTypography.body(
                                          11,
                                          weight: active ? FontWeight.w700 : FontWeight.w500,
                                          color: active ? ScryblColors.primary : ScryblColors.inkMuted,
                                          height: 1.1,
                                        ),
                                        child: Text(
                                          item.label,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WhiteNotchDockPainter extends CustomPainter {
  const _WhiteNotchDockPainter({
    required this.centerX,
    required this.fillColor,
    required this.borderColor,
    required this.shadowColor,
  });

  final double centerX;
  final Color fillColor;
  final Color borderColor;
  final Color shadowColor;

  @override
  void paint(Canvas canvas, Size size) {
    const cornerRadius = 24.0;
    const notchHalfW = 31.0;
    const notchDepth = 27.0;

    final leftStart = (centerX - notchHalfW).clamp(cornerRadius * 0.45, size.width - notchHalfW * 2);
    final rightEnd = (leftStart + notchHalfW * 2).clamp(notchHalfW * 2, size.width - cornerRadius * 0.45);
    final midX = (leftStart + rightEnd) / 2;

    final path = Path()
      ..moveTo(cornerRadius, 0)
      ..lineTo(leftStart, 0)
      ..cubicTo(
        leftStart + notchHalfW * 0.45,
        0,
        midX - notchHalfW * 0.60,
        notchDepth,
        midX,
        notchDepth,
      )
      ..cubicTo(
        midX + notchHalfW * 0.60,
        notchDepth,
        rightEnd - notchHalfW * 0.45,
        0,
        rightEnd,
        0,
      )
      ..lineTo(size.width - cornerRadius, 0)
      ..quadraticBezierTo(size.width, 0, size.width, cornerRadius)
      ..lineTo(size.width, size.height - cornerRadius)
      ..quadraticBezierTo(size.width, size.height, size.width - cornerRadius, size.height)
      ..lineTo(cornerRadius, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - cornerRadius)
      ..lineTo(0, cornerRadius)
      ..quadraticBezierTo(0, 0, cornerRadius, 0)
      ..close();

    canvas.drawShadow(path, shadowColor, 10, true);
    canvas.drawPath(path, Paint()..color = fillColor);
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..strokeWidth = 1.1
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _WhiteNotchDockPainter oldDelegate) =>
      oldDelegate.centerX != centerX ||
      oldDelegate.fillColor != fillColor ||
      oldDelegate.borderColor != borderColor;
}
