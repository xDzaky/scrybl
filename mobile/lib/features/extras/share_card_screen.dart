import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';

class ShareCardScreen extends StatefulWidget {
  const ShareCardScreen({super.key});

  @override
  State<ShareCardScreen> createState() => _ShareCardScreenState();
}

class _ShareCardScreenState extends State<ShareCardScreen> {
  final _cardKey = GlobalKey();
  int _selectedIndex = 0;
  bool _exporting = false;

  Future<void> _exportPng(ScryblAppState state) async {
    setState(() => _exporting = true);
    try {
      final boundary =
          _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final Uint8List pngBytes = byteData.buffer.asUint8List();

      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Kartu Siap Dibagikan!', style: ScryblTypography.display(17)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.memory(pngBytes, height: 220, fit: BoxFit.contain),
              ),
              const SizedBox(height: 10),
              Text(
                'Format PNG • ${image.width}×${image.height} px • ${(pngBytes.length / 1024).toStringAsFixed(0)} KB',
                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
            TextButton.icon(
              onPressed: () async {
                final doc = pw.Document();
                final memImg = pw.MemoryImage(pngBytes);
                doc.addPage(
                  pw.Page(
                    pageFormat: PdfPageFormat.a5,
                    build: (_) => pw.Center(child: pw.Image(memImg)),
                  ),
                );
                await Printing.sharePdf(
                  bytes: await doc.save(),
                  filename: 'scrybl_share_${state.displayName.toLowerCase()}.pdf',
                );
              },
              icon: const Icon(Icons.share_rounded, size: 17),
              label: const Text('PDF'),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: state.accentColor),
              onPressed: () async {
                try {
                  final hasAccess = await Gal.hasAccess(toAlbum: false);
                  if (!hasAccess) {
                    if (!context.mounted) return;
                    final allowed = await showDialog<bool>(
                      context: context,
                      builder: (permCtx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        title: Text('Izin Akses Galeri', style: ScryblTypography.display(16.5)),
                        content: Text(
                          'Izinkan Scrybl menyimpan Kartu Pencapaian (PNG) ke Galeri perangkat Anda?',
                          style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(permCtx, false),
                            child: const Text('Tolak'),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: state.accentColor),
                            onPressed: () => Navigator.pop(permCtx, true),
                            child: const Text('Izinkan'),
                          ),
                        ],
                      ),
                    );
                    if (allowed != true) return;
                    final granted = await Gal.requestAccess(toAlbum: false);
                    if (!granted) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Izin galeri ditolak. Aktifkan di Pengaturan HP.')),
                      );
                      return;
                    }
                  }
                  final safeUser = state.displayName
                      .toLowerCase()
                      .replaceAll(RegExp(r'[^a-z0-9]+'), '_');
                  await Gal.putImageBytes(
                    pngBytes,
                    name: 'scrybl_share_$safeUser',
                  );
                  if (!context.mounted) return;
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kartu PNG tersimpan di Galeri!')),
                  );
                } on GalException catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Izin galeri diperlukan: ${e.type.message}')),
                  );
                }
              },
              icon: const Icon(Icons.save_alt_rounded, size: 17),
              label: const Text('Simpan ke Galeri'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuat kartu: $e')),
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;

        final templates = [
          (
            label: 'Streak',
            bgTop: const Color(0xFFEA580C),
            bgBottom: const Color(0xFFC2410C),
            tag: 'CONSISTENCY STREAK',
            bigStat: '${state.streakDays} Hari',
            caption: 'Belajar tanpa bolong bersama Dazi di Scrybl!',
            icon: Icons.local_fire_department_rounded,
          ),
          (
            label: 'Skor Ujian',
            bgTop: const Color(0xFF1D4ED8),
            bgBottom: const Color(0xFF312E81),
            tag: 'EXAM SIMULATOR',
            bigStat: '92 / 100',
            caption: 'Top 5% Liga Cobalt • Akurasi 86%!',
            icon: Icons.emoji_events_rounded,
          ),
          (
            label: 'Total XP',
            bgTop: const Color(0xFF059669),
            bgBottom: const Color(0xFF047857),
            tag: 'LEARNING MILESTONE',
            bigStat: '${state.totalXp} XP',
            caption: '${state.completedSubjects.length} mapel tuntas • Terus gas!',
            icon: Icons.bolt_rounded,
          ),
        ];

        final tpl = templates[_selectedIndex];

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: const Text('Share Card Pencapaian')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              Row(
                children: [
                  for (var i = 0; i < templates.length; i++)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: i < templates.length - 1 ? 8 : 0),
                        child: ChoiceChip(
                          label: Center(child: Text(templates[i].label)),
                          selected: _selectedIndex == i,
                          selectedColor: templates[i].bgTop,
                          labelStyle: ScryblTypography.body(
                            12,
                            weight: FontWeight.w700,
                            color: _selectedIndex == i
                                ? Colors.white
                                : ScryblColors.inkSecondary,
                          ),
                          onSelected: (_) => setState(() => _selectedIndex = i),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              // Area tangkapan PNG untuk IG Story / WhatsApp
              Center(
                child: RepaintBoundary(
                  key: _cardKey,
                  child: Container(
                    width: 280,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [tpl.bgTop, tpl.bgBottom],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: tpl.bgTop.withValues(alpha: 0.30),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Image.asset(
                                'assets/images/logo_scrybl.jpeg',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.auto_stories_rounded,
                                  size: 16,
                                  color: ScryblColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'SCRYBL',
                              style: ScryblTypography.display(14, color: Colors.white)
                                  .copyWith(letterSpacing: 2),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Container(
                          width: 78,
                          height: 78,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(tpl.icon, size: 42, color: Colors.white),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          tpl.tag,
                          style: ScryblTypography.body(
                            11,
                            weight: FontWeight.w800,
                            color: Colors.white.withValues(alpha: 0.85),
                          ).copyWith(letterSpacing: 1.4),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tpl.bigStat,
                          style: ScryblTypography.display(34, color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          tpl.caption,
                          textAlign: TextAlign.center,
                          style: ScryblTypography.body(
                            13,
                            color: Colors.white.withValues(alpha: 0.90),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${state.displayName} • ${state.school}',
                            style: ScryblTypography.body(
                              11.5,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 50,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: tpl.bgTop,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _exporting ? null : () => _exportPng(state),
                  icon: _exporting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.image_outlined),
                  label: Text(_exporting ? 'Membuat PNG...' : 'Buat & Bagikan Kartu (PNG)'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
