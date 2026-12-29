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

class _CertTheme {
  const _CertTheme({
    required this.subject,
    required this.primary,
    required this.secondary,
    required this.bgTint,
    required this.emblem,
    required this.badgeLabel,
    required this.message,
    this.isEmoji = false,
  });

  final String subject;
  final Color primary;
  final Color secondary;
  final Color bgTint;
  final String emblem;
  final String badgeLabel;
  final String message;
  final bool isEmoji;
}

class CertificateScreen extends StatefulWidget {
  const CertificateScreen({super.key});

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  final _certKey = GlobalKey();
  int _selectedIdx = 2; // Default Bahasa Indonesia (sudah tuntas)
  bool _exporting = false;

  static const _themes = [
    _CertTheme(
      subject: 'Matematika',
      primary: Color(0xFF1D4ED8),
      secondary: Color(0xFF60A5FA),
      bgTint: Color(0xFFF0F6FF),
      emblem: '∑',
      badgeLabel: 'LOGIC & NUMERACY',
      message: 'Berhasil menaklukkan logika, aljabar, dan pemecahan masalah dengan ketelitian tinggi.',
    ),
    _CertTheme(
      subject: 'Sains (Fisika & Kimia)',
      primary: Color(0xFF0F766E),
      secondary: Color(0xFF2DD4BF),
      bgTint: Color(0xFFF0FDFA),
      emblem: '⚛',
      badgeLabel: 'SCIENCE EXPLORER',
      message: 'Telah menguasai hukum alam, analisis eksperimen, dan reaksi kimia dasar secara tuntas.',
    ),
    _CertTheme(
      subject: 'Bahasa Indonesia',
      primary: Color(0xFFB91C1C),
      secondary: Color(0xFFF87171),
      bgTint: Color(0xFFFFF5F5),
      emblem: 'ID',
      badgeLabel: 'LITERASI NUSANTARA',
      message: 'Menguasai pemahaman teks argumentasi, kalimat efektif, dan literasi berbahasa dengan baik.',
    ),
    _CertTheme(
      subject: 'Bahasa Inggris',
      primary: Color(0xFF4338CA),
      secondary: Color(0xFF818CF8),
      bgTint: Color(0xFFEEF2FF),
      emblem: 'EN',
      badgeLabel: 'GLOBAL COMMUNICATOR',
      message: 'Telah menyelesaikan jalur reading comprehension, grammar, dan percakapan aktif.',
    ),
    _CertTheme(
      subject: 'Bahasa Jepang',
      primary: Color(0xFFBE185D),
      secondary: Color(0xFFF472B6),
      bgTint: Color(0xFFFFF1F7),
      emblem: 'あ',
      badgeLabel: 'NIHONGO STARTER',
      message: 'Berhasil mempelajari Hiragana, Katakana, partikel dasar, dan dialog harian dengan tekun.',
    ),
    _CertTheme(
      subject: 'Bahasa Arab',
      primary: Color(0xFF047857),
      secondary: Color(0xFF34D399),
      bgTint: Color(0xFFECFDF5),
      emblem: 'ع',
      badgeLabel: 'ARABIC SCHOLAR',
      message: 'Telah menuntaskan kosakata harian serta kaidah dasar nahwu dan sharaf dengan membanggakan.',
    ),
    _CertTheme(
      subject: 'Bahasa Mandarin',
      primary: Color(0xFF991B1B),
      secondary: Color(0xFFF59E0B),
      bgTint: Color(0xFFFFF8F1),
      emblem: '汉',
      badgeLabel: 'MANDARIN PATHFINDER',
      message: 'Menguasai pinyin, empat nada dasar, dan karakter Hanzi fundamental secara konsisten.',
    ),
    _CertTheme(
      subject: 'Rekayasa Perangkat Lunak (RPL)',
      primary: Color(0xFF0369A1),
      secondary: Color(0xFF38BDF8),
      bgTint: Color(0xFFF0F9FF),
      emblem: '</>',
      badgeLabel: 'SOFTWARE BUILDER',
      message: 'Telah menuntaskan Git, database SQL, konsep OOP, dan prinsip dasar UI/UX modern.',
    ),
    _CertTheme(
      subject: 'Informatika',
      primary: Color(0xFF6D28D9),
      secondary: Color(0xFFA78BFA),
      bgTint: Color(0xFFF5F3FF),
      emblem: '01',
      badgeLabel: 'COMPUTATIONAL THINKER',
      message: 'Berhasil memahami algoritma, struktur data, dan logika komputasi secara menyeluruh.',
    ),
    _CertTheme(
      subject: 'Ekonomi & Statistika',
      primary: Color(0xFFB45309),
      secondary: Color(0xFFFBBF24),
      bgTint: Color(0xFFFFFBEB),
      emblem: '📊',
      badgeLabel: 'DATA & ECONOMY',
      message: 'Menguasai dasar permintaan, penawaran, serta analisis data statistika secara akurat.',
      isEmoji: true,
    ),
    _CertTheme(
      subject: 'Seni & Desain',
      primary: Color(0xFFA21CAF),
      secondary: Color(0xFFE879F9),
      bgTint: Color(0xFFFDF4FF),
      emblem: '✦',
      badgeLabel: 'CREATIVE MIND',
      message: 'Telah menuntaskan teori warna, komposisi, dan prinsip proporsi desain visual.',
    ),
    _CertTheme(
      subject: 'Sejarah & Budaya',
      primary: Color(0xFF78350F),
      secondary: Color(0xFFD97706),
      bgTint: Color(0xFFFDF8F3),
      emblem: '🏛',
      badgeLabel: 'HERITAGE KEEPER',
      message: 'Memahami linimasa peristiwa dunia, perubahan sosial, dan warisan budaya dengan baik.',
      isEmoji: true,
    ),
  ];

  Future<void> _downloadPng(ScryblAppState state, _CertTheme cert) async {
    setState(() => _exporting = true);
    try {
      final boundary =
          _certKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final Uint8List pngBytes = byteData.buffer.asUint8List();

      if (!mounted) return;
      final safeName = cert.subject.replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_').toLowerCase();
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Sertifikat PNG Siap!', style: ScryblTypography.display(17)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(pngBytes, fit: BoxFit.contain),
              ),
              const SizedBox(height: 10),
              Text(
                'Resolusi: ${image.width}×${image.height} px • ${(pngBytes.length / 1024).toStringAsFixed(0)} KB (PNG)',
                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
              ),
              const SizedBox(height: 4),
              Text(
                'Simpan langsung sebagai gambar PNG ke Galeri atau bagikan sebagai PDF.',
                textAlign: TextAlign.center,
                style: ScryblTypography.body(11.5, color: ScryblColors.inkSecondary),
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
                    pageFormat: PdfPageFormat.a4.landscape,
                    margin: pw.EdgeInsets.zero,
                    build: (_) => pw.Center(child: pw.Image(memImg)),
                  ),
                );
                await Printing.sharePdf(
                  bytes: await doc.save(),
                  filename: 'sertifikat_scrybl_$safeName.pdf',
                );
              },
              icon: const Icon(Icons.picture_as_pdf_outlined, size: 17),
              label: const Text('PDF'),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: cert.primary),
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
                          'Izinkan Scrybl menyimpan Sertifikat ${cert.subject} (PNG) ke Galeri perangkat Anda?',
                          style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(permCtx, false),
                            child: const Text('Tolak'),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: cert.primary),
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
                  await Gal.putImageBytes(
                    pngBytes,
                    name: 'sertifikat_scrybl_$safeName',
                  );
                  if (!context.mounted) return;
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sertifikat PNG tersimpan di Galeri!')),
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
        SnackBar(content: Text('Gagal mengekspor sertifikat: $e')),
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
        final cert = _themes[_selectedIdx];
        final isUnlocked = state.completedSubjects.contains(cert.subject);
        final certCode = 'SCB-2026-${(_selectedIdx + 1).toString().padLeft(2, '0')}${state.initials}';

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: const Text('Sertifikat Kelulusan')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 30),
            children: [
              // Pilihan 12 mapel (setiap mapel punya desain sertifikat unik)
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _themes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final t = _themes[i];
                    final selected = i == _selectedIdx;
                    final done = state.completedSubjects.contains(t.subject);
                    return ChoiceChip(
                      avatar: done
                          ? Icon(
                              Icons.verified_rounded,
                              size: 16,
                              color: selected ? Colors.white : t.primary,
                            )
                          : null,
                      label: Text(t.subject),
                      selected: selected,
                      selectedColor: t.primary,
                      labelStyle: ScryblTypography.body(
                        11.5,
                        weight: FontWeight.w700,
                        color: selected ? Colors.white : ScryblColors.inkSecondary,
                      ),
                      onSelected: (_) => setState(() => _selectedIdx = i),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Kartu Sertifikat Unik berstempel resmi logo Scrybl
              Opacity(
                opacity: isUnlocked ? 1.0 : 0.78,
                child: RepaintBoundary(
                  key: _certKey,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: cert.bgTint,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: cert.primary, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: cert.primary.withValues(alpha: 0.16),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: cert.secondary.withValues(alpha: 0.75),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Header badge & emblem khas mapel
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                decoration: BoxDecoration(
                                  color: cert.bgTint,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: cert.secondary),
                                ),
                                child: Text(
                                  cert.badgeLabel,
                                  style: ScryblTypography.body(
                                    9,
                                    weight: FontWeight.w800,
                                    color: cert.primary,
                                  ).copyWith(letterSpacing: 1.0),
                                ),
                              ),
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: cert.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  cert.emblem,
                                  style: TextStyle(
                                    fontSize: cert.isEmoji ? 18 : 16,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'SERTIFIKAT KELULUSAN',
                            style: ScryblTypography.display(17, color: cert.primary)
                                .copyWith(letterSpacing: 1.5),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Dengan bangga diberikan kepada:',
                            style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.displayName,
                            textAlign: TextAlign.center,
                            style: ScryblTypography.display(26, color: ScryblColors.ink),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 140,
                            height: 2,
                            color: cert.secondary,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Atas keberhasilannya menuntaskan seluruh materi',
                            textAlign: TextAlign.center,
                            style: ScryblTypography.body(11, color: ScryblColors.inkSecondary),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cert.subject,
                            textAlign: TextAlign.center,
                            style: ScryblTypography.display(15.5, color: cert.primary),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              '“Selamat! ${cert.message}”',
                              textAlign: TextAlign.center,
                              style: ScryblTypography.body(
                                11,
                                color: ScryblColors.inkSecondary,
                              ).copyWith(fontStyle: FontStyle.italic),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Footer: Tanggal + Stempel Resmi Logo Scrybl + Kode Sertifikat
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Diterbitkan',
                                      style: ScryblTypography.body(9.5, color: ScryblColors.inkMuted),
                                    ),
                                    Text(
                                      '30 Des 2026',
                                      style: ScryblTypography.body(
                                        11,
                                        weight: FontWeight.w700,
                                        color: ScryblColors.ink,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      certCode,
                                      style: ScryblTypography.body(9, color: ScryblColors.inkMuted),
                                    ),
                                  ],
                                ),
                              ),
                              // Stempel Resmi berlogo Scrybl
                              Container(
                                width: 66,
                                height: 66,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(color: cert.primary, width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: cert.primary.withValues(alpha: 0.18),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    ClipOval(
                                      child: Image.asset(
                                        'assets/images/logo_scrybl.jpeg',
                                        width: 44,
                                        height: 44,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.verified_rounded,
                                          color: cert.primary,
                                          size: 30,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 1,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 1,
                                        ),
                                        decoration: BoxDecoration(
                                          color: cert.primary,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: const Text(
                                          'RESMI',
                                          style: TextStyle(
                                            fontSize: 6.5,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                            letterSpacing: 0.6,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'Tim Scrybl',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: ScryblColors.ink,
                                      ),
                                    ),
                                    Text(
                                      'Platform Belajar',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        color: ScryblColors.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              if (!isUnlocked)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline_rounded, color: Color(0xFFD97706)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Selesaikan seluruh bab "${cert.subject}" untuk membuka sertifikat resmi.',
                          style: ScryblTypography.body(12, color: const Color(0xFF92400E)),
                        ),
                      ),
                    ],
                  ),
                ),

              // Tombol Unduh PNG (jika sudah terbuka)
              SizedBox(
                height: 48,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: cert.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: (!isUnlocked || _exporting)
                      ? null
                      : () => _downloadPng(state, cert),
                  icon: _exporting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.download_rounded),
                  label: Text(
                    _exporting
                        ? 'Memproses PNG...'
                        : (isUnlocked ? 'Unduh Sertifikat (PNG)' : 'Terkunci (Belum 100%)'),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Tombol simulasi untuk testing semua 12 desain sertifikat
              OutlinedButton.icon(
                onPressed: () {
                  state.toggleSubjectCompleted(cert.subject);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        state.completedSubjects.contains(cert.subject)
                            ? 'Sertifikat "${cert.subject}" dibuka untuk pratinjau/uji coba.'
                            : 'Status selesai "${cert.subject}" dikunci kembali.',
                      ),
                    ),
                  );
                },
                icon: Icon(
                  isUnlocked ? Icons.lock_reset_rounded : Icons.verified_outlined,
                  size: 18,
                ),
                label: Text(
                  isUnlocked
                      ? 'Kembalikan Status Belum Tuntas (Demo)'
                      : 'Simulasikan Tuntas 100% (Demo)',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
