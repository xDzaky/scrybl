import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class OfflineDownloadsScreen extends StatefulWidget {
  const OfflineDownloadsScreen({super.key});

  @override
  State<OfflineDownloadsScreen> createState() => _OfflineDownloadsScreenState();
}

class _OfflineDownloadsScreenState extends State<OfflineDownloadsScreen> {
  String? _exportingId;

  Future<void> _downloadAsPdf(OfflinePdfPack pack) async {
    setState(() => _exportingId = pack.id);
    try {
      final doc = pw.Document();
      doc.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          build: (context) => [
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('#1D4ED8'),
                borderRadius: pw.BorderRadius.circular(12),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'SCRYBL • MODUL OFFLINE PDF',
                    style: pw.TextStyle(
                      color: PdfColor.fromHex('#DBEAFE'),
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    pack.title,
                    style: const pw.TextStyle(
                      color: PdfColors.white,
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    '${pack.lessons} materi ringkasan • Disiapkan untuk belajar offline',
                    style: pw.TextStyle(color: PdfColor.fromHex('#E0E7FF'), fontSize: 11),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Text(
              'Ringkasan Materi Inti',
              style: const pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 10),
            ...pack.summaryPoints.asMap().entries.map(
                  (entry) => pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 10),
                    padding: const pw.EdgeInsets.all(12),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromHex('#CBD5E1')),
                      borderRadius: pw.BorderRadius.circular(8),
                    ),
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          '${entry.key + 1}. ',
                          style: const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
                        ),
                        pw.Expanded(
                          child: pw.Text(entry.value, style: const pw.TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                ),
            pw.SizedBox(height: 18),
            pw.Divider(color: PdfColor.fromHex('#CBD5E1')),
            pw.SizedBox(height: 8),
            pw.Text(
              'Dibuat oleh Scrybl • Belajar lebih terarah bersama Dazi',
              style: pw.TextStyle(fontSize: 10, color: PdfColor.fromHex('#64748B')),
            ),
          ],
        ),
      );

      final bytes = await doc.save();
      final fileName = '${pack.title.replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')}.pdf';
      await Printing.sharePdf(bytes: bytes, filename: fileName);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('File PDF "$fileName" siap disimpan atau dibagikan!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuat PDF: $e')),
      );
    } finally {
      if (mounted) setState(() => _exportingId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final packs = state.offlinePacks;
        final totalMb = packs.fold<double>(0, (sum, p) => sum + p.sizeMb);

        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Unduhan Offline (PDF)'))),
          body: packs.isEmpty
              ? ScryblEmptyState(
                  icon: Icons.picture_as_pdf_outlined,
                  title: 'Belum Ada Paket PDF Offline',
                  description: 'Semua paket PDF sudah dibersihkan. Muat ulang paket demo untuk mengunduh PDF.',
                  actionLabel: 'Muat Paket Demo',
                  onAction: state.restoreDemoPacks,
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                  children: [
                    // Hero storage banner
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [ScryblColors.primary, ScryblColors.indigo],
                        ),
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: ScryblColors.primary.withValues(alpha: 0.24),
                            blurRadius: 16,
                            offset: const Offset(0, 7),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Penyimpanan Offline',
                                    style: ScryblTypography.body(12, color: const Color(0xFFDBEAFE)),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${totalMb.toStringAsFixed(1)} MB',
                                    style: ScryblTypography.display(26, color: Colors.white),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.20),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  '${packs.length} Modul PDF',
                                  style: ScryblTypography.body(11.5, weight: FontWeight.w700, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: (totalMb / 50).clamp(0.05, 1.0),
                              minHeight: 6,
                              backgroundColor: Colors.white.withValues(alpha: 0.24),
                              valueColor: const AlwaysStoppedAnimation(Colors.white),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Semua unduhan otomatis diekspor ke format PDF siap cetak.',
                            style: ScryblTypography.body(11.5, color: Colors.white.withValues(alpha: 0.88)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...packs.map(
                      (pack) {
                        final isBusy = _exportingId == pack.id;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: const Color(0xFFE6EBF3)),
                              boxShadow: [
                                BoxShadow(
                                  color: ScryblColors.ink.withValues(alpha: 0.03),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 46,
                                      height: 46,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEF2F2),
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(color: const Color(0xFFFECACA)),
                                      ),
                                      child: const Icon(Icons.picture_as_pdf_rounded, color: ScryblColors.danger, size: 24),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            pack.title,
                                            style: ScryblTypography.body(13.5, weight: FontWeight.w700, color: ScryblColors.ink),
                                          ),
                                          const SizedBox(height: 3),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFFEF2F2),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                                child: const Text(
                                                  'PDF',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w800,
                                                    color: ScryblColors.danger,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                '${pack.lessons} materi • ${pack.sizeMb.toStringAsFixed(1)} MB',
                                                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Hapus paket',
                                      icon: const Icon(Icons.delete_outline_rounded, color: ScryblColors.inkMuted),
                                      onPressed: () {
                                        state.removeOfflinePack(pack.id);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('${pack.title} dihapus.')),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: isBusy ? null : () => _downloadAsPdf(pack),
                                    icon: isBusy
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                          )
                                        : const Icon(Icons.download_rounded, size: 18),
                                    label: Text(isBusy ? 'Menyiapkan PDF...' : 'Unduh Format PDF'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ScryblColors.primarySoft,
                                      foregroundColor: ScryblColors.primary,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(vertical: 11),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        side: const BorderSide(color: ScryblColors.primaryBorder),
                                      ),
                                      textStyle: ScryblTypography.body(13, weight: FontWeight.w700),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    ScryblPrimaryButton(
                      label: 'Hapus Semua Paket Offline',
                      outlined: true,
                      onPressed: state.clearOfflinePacks,
                    ),
                  ],
                ),
        );
      },
    );
  }
}
