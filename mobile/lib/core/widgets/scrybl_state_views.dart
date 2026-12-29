import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import 'scrybl_ui.dart';

/// Komponen kosong/error yang reusable untuk seluruh halaman Scrybl.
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
