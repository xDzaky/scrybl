import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class OfflineDownloadsScreen extends StatefulWidget {
  const OfflineDownloadsScreen({super.key});

  @override
  State<OfflineDownloadsScreen> createState() => _OfflineDownloadsScreenState();
}

class _OfflineDownloadsScreenState extends State<OfflineDownloadsScreen> {
  final List<_DownloadPack> _packs = [
    _DownloadPack(title: 'Matematika • Persamaan Kuadrat', sizeMb: 4.8, lessons: 6),
    _DownloadPack(title: 'Sains • Hukum Newton II', sizeMb: 3.6, lessons: 4),
    _DownloadPack(title: 'Bahasa • Teks Argumentasi', sizeMb: 4.0, lessons: 5),
  ];

  double get _totalMb => _packs.fold(0, (sum, p) => sum + p.sizeMb);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unduhan Offline')),
      body: _packs.isEmpty
          ? ScryblEmptyState(
              icon: Icons.cloud_download_outlined,
              title: 'Belum Ada Paket Offline',
              description: 'Semua paket materi offline sudah dibersihkan. Unduh lagi saat terhubung Wi-Fi.',
              actionLabel: 'Muat Paket Demo',
              onAction: () => setState(() {
                _packs.addAll([
                  _DownloadPack(title: 'Matematika • Persamaan Kuadrat', sizeMb: 4.8, lessons: 6),
                  _DownloadPack(title: 'Sains • Hukum Newton II', sizeMb: 3.6, lessons: 4),
                ]);
              }),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ScryblCard(
                  color: ScryblColors.primarySoft,
                  borderColor: ScryblColors.primaryBorder,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Penyimpanan Terpakai', style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                          Text(
                            '${_totalMb.toStringAsFixed(1)} MB',
                            style: ScryblTypography.display(20, color: ScryblColors.primary),
                          ),
                        ],
                      ),
                      ScryblPill(label: '${_packs.length} Paket'),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                ..._packs.map(
                  (pack) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ScryblCard(
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: ScryblColors.primarySoft,
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: const Icon(Icons.offline_pin_rounded, color: ScryblColors.primary, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(pack.title, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
                                Text(
                                  '${pack.lessons} materi • ${pack.sizeMb.toStringAsFixed(1)} MB',
                                  style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Hapus paket',
                            icon: const Icon(Icons.delete_outline_rounded, color: ScryblColors.danger),
                            onPressed: () {
                              setState(() => _packs.remove(pack));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${pack.title} dihapus.')),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ScryblPrimaryButton(
                  label: 'Hapus Semua Paket Offline',
                  outlined: true,
                  onPressed: () => setState(() => _packs.clear()),
                ),
              ],
            ),
    );
  }
}

class _DownloadPack {
  _DownloadPack({required this.title, required this.sizeMb, required this.lessons});

  final String title;
  final double sizeMb;
  final int lessons;
}
