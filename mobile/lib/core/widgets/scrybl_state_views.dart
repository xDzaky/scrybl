import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import 'scrybl_ui.dart';

/// Komponen kosong/error/loading/offline yang reusable untuk seluruh halaman Scrybl.
class ScryblEmptyState extends StatelessWidget {
  const ScryblEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Icon(icon, size: 28, color: ScryblColors.primary),
            ),
            const SizedBox(height: 14),
            Text(title, textAlign: TextAlign.center, style: ScryblTypography.display(16)),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: 200,
                child: ScryblPrimaryButton(label: actionLabel!, onPressed: onAction),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ScryblErrorState extends StatelessWidget {
  const ScryblErrorState({
    super.key,
    this.title = 'Koneksi Terputus',
    this.description = 'Periksa jaringan internetmu lalu coba muat ulang halaman.',
    this.retryLabel = 'Coba Lagi',
    required this.onRetry,
  });

  final String title;
  final String description;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: ScryblColors.dangerBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ScryblColors.dangerBorder),
              ),
              child: const Icon(Icons.wifi_off_rounded, size: 28, color: ScryblColors.danger),
            ),
            const SizedBox(height: 14),
            Text(title, textAlign: TextAlign.center, style: ScryblTypography.display(16)),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 180,
              child: ScryblPrimaryButton(
                label: retryLabel,
                outlined: true,
                onPressed: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Banner tipis ketika sinkronisasi backend gagal / mode offline.
class ScryblOfflineBanner extends StatelessWidget {
  const ScryblOfflineBanner({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: ScryblColors.warningBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFCD34D)),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_rounded, size: 17, color: ScryblColors.warningInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: ScryblTypography.body(11.5, weight: FontWeight.w600, color: ScryblColors.warningInk),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onRetry,
            child: Text(
              'Coba Lagi',
              style: ScryblTypography.body(11.5, weight: FontWeight.w800, color: ScryblColors.warningInk),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shimmer loading skeleton card halus untuk daftar yang sedang memuat data.
class ScryblShimmerList extends StatefulWidget {
  const ScryblShimmerList({
    super.key,
    this.itemCount = 3,
    this.itemHeight = 92,
  });

  final int itemCount;
  final double itemHeight;

  @override
  State<ScryblShimmerList> createState() => _ScryblShimmerListState();
}

class _ScryblShimmerListState extends State<ScryblShimmerList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final alpha = 0.45 + (_ctrl.value * 0.45);
        return Column(
          children: List.generate(
            widget.itemCount,
            (i) => Container(
              height: widget.itemHeight,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE6EBF3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 72,
                        height: 16,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E8F0).withValues(alpha: alpha),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 56,
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E8F0).withValues(alpha: alpha),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 14,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0).withValues(alpha: alpha),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FractionallySizedBox(
                    widthFactor: 0.62,
                    child: Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE2E8F0).withValues(alpha: alpha),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
