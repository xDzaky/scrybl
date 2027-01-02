import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';

/// Menghapus karakter markdown mentah agar teks plain (hint, snippet, catatan) bersih.
String stripMarkdownSyntax(String raw) {
  return raw
      .replaceAll(RegExp(r'!\[[^\]]*\]\([^)]+\)'), '')
      .replaceAll(RegExp(r'^\s*#{1,6}\s+', multiLine: true), '')
      .replaceAll(RegExp(r'^\s*>\s*', multiLine: true), '')
      .replaceAll(RegExp(r'^\s*[-*]\s+', multiLine: true), '')
      .replaceAll(RegExp(r'\*\*Tips (Dazi|Cepat):\*\*\s*', caseSensitive: false), '')
      .replaceAll(RegExp(r'Tips (Dazi|Cepat):\s*', caseSensitive: false), '')
      .replaceAll('**', '')
      .replaceAll('`', '')
      .replaceAll(RegExp(r'\*(?=[^*\s])|\*(?<=[^*\s])'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

/// Mengecek apakah sebuah teks cocok dirender sebagai rumus LaTeX (bukan kalimat biasa / aksara bahasa).
bool isLikelyMathFormula(String raw) {
  final s = stripMarkdownSyntax(raw);
  if (s.isEmpty || s.length > 140) return false;
  // Jangan paksa teks aksara non-Latin (Arab, Jepang, Mandarin) masuk LaTeX.
  if (RegExp(r'[\u0600-\u06FF\u3040-\u30FF\u4E00-\u9FFF]').hasMatch(s)) {
    return false;
  }
  // Jangan paksa kalimat panjang (> 10 kata) kecuali punya simbol matematika eksplisit.
  final words = s.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  final hasMathOperator = RegExp(
    r'[=≠≤≥±×÷·√²³⁴⁵⁶⁷⁸⁹⁰¹½⅓⅔¼¾⊂∈∞πθΔΣ^_]|\\frac|\\sqrt|\\times',
  ).hasMatch(s);
  if (!hasMathOperator) return false;
  if (words > 12 && !s.contains('=') && !s.contains('⊂')) return false;
  return true;
}

/// Mengonversi notasi matematika Unicode/ASCII dari markdown menjadi LaTeX valid untuk flutter_math_fork.
String toLatexExpression(String raw) {
  var s = stripMarkdownSyntax(raw);
  if (s.isEmpty) return s;

  // Pisahkan bagian keterangan dalam tanda kurung seperti (a ≠ 0) tetap rapi.
  // 1. Pecahan Unicode
  const fracMap = {
    '½': r'\frac{1}{2}',
    '⅓': r'\frac{1}{3}',
    '⅔': r'\frac{2}{3}',
    '¼': r'\frac{1}{4}',
    '¾': r'\frac{3}{4}',
    '⅕': r'\frac{1}{5}',
    '⅖': r'\frac{2}{5}',
    '⅗': r'\frac{3}{5}',
    '⅘': r'\frac{4}{5}',
    '⅙': r'\frac{1}{6}',
    '⅛': r'\frac{1}{8}',
  };
  fracMap.forEach((k, v) => s = s.replaceAll(k, ' $v '));

  // 2. Akar kuadrat: √(...) -> \sqrt{...}, √x -> \sqrt{x}
  s = _convertSqrt(s);

  // 3. Superscript & Subscript Unicode
  const supDigits = {
    '⁰': '0',
    '¹': '1',
    '²': '2',
    '³': '3',
    '⁴': '4',
    '⁵': '5',
    '⁶': '6',
    '⁷': '7',
    '⁸': '8',
    '⁹': '9',
    'ⁿ': 'n',
    '⁻': '-',
    '⁺': '+',
  };
  s = s.replaceAllMapped(RegExp(r'[⁰¹²³⁴⁵⁶⁷⁸⁹ⁿ⁻⁺]+'), (m) {
    final mapped = m.group(0)!.split('').map((c) => supDigits[c] ?? c).join();
    return '^{$mapped}';
  });

  const subDigits = {
    '₀': '0',
    '₁': '1',
    '₂': '2',
    '₃': '3',
    '₄': '4',
    '₅': '5',
    '₆': '6',
    '₇': '7',
    '₈': '8',
    '₉': '9',
    'ₙ': 'n',
    'ₓ': 'x',
  };
  s = s.replaceAllMapped(RegExp(r'[₀₁₂₃₄₅₆₇₈₉ₙₓ]+'), (m) {
    final mapped = m.group(0)!.split('').map((c) => subDigits[c] ?? c).join();
    return '_{$mapped}';
  });

  // 4. Simbol & Operator Matematika
  const symMap = {
    '×': r' \times ',
    '÷': r' \div ',
    '·': r' \cdot ',
    '≠': r' \neq ',
    '≤': r' \leq ',
    '≥': r' \geq ',
    '±': r' \pm ',
    '≈': r' \approx ',
    '⇒': r' \Rightarrow ',
    '→': r' \rightarrow ',
    '∞': r' \infty ',
    'π': r'\pi ',
    'θ': r'\theta ',
    'α': r'\alpha ',
    'β': r'\beta ',
    'γ': r'\gamma ',
    'Δ': r'\Delta ',
    'Σ': r'\Sigma ',
    '⊂': r' \subset ',
    '⊆': r' \subseteq ',
    '∈': r' \in ',
    '∉': r' \notin ',
    '∪': r' \cup ',
    '∩': r' \cap ',
    '°': r'^{\circ}',
    '−': ' - ',
    '–': ' - ',
    '|': r' \;\Big|\; ',
    '•': r' \;\bullet\; ',
  };
  symMap.forEach((k, v) => s = s.replaceAll(k, v));

  // 5. Bungkus kata-kata biasa (>= 2 huruf yang bukan fungsi LaTeX) dengan \text{...}
  const mathFuncs = {
    'sin', 'cos', 'tan', 'csc', 'sec', 'cot', 'log', 'ln', 'lim', 'max', 'min',
    'mod', 'det', 'exp', 'frac', 'sqrt', 'times', 'div', 'cdot', 'neq', 'leq',
    'geq', 'pm', 'approx', 'Rightarrow', 'rightarrow', 'infty', 'pi', 'theta',
    'alpha', 'beta', 'gamma', 'Delta', 'Sigma', 'subset', 'subseteq', 'in',
    'notin', 'cup', 'cap', 'circ', 'Big', 'bullet', 'text', 'quad',
  };
  s = s.replaceAllMapped(RegExp(r'(?<!\\)\b([A-Za-z]{2,})\b'), (m) {
    final word = m.group(1)!;
    if (mathFuncs.contains(word)) {
      if (const {'sin', 'cos', 'tan', 'log', 'ln', 'lim', 'max', 'min'}.contains(word)) {
        return '\\$word ';
      }
      return word;
    }
    return '\\text{$word}';
  });

  // Gabungkan \text{Kata1} \text{Kata2} yang bersebelahan agar spasi natural.
  s = s.replaceAllMapped(RegExp(r'\\text\{([^}]+)\}\s+\\text\{([^}]+)\}'), (m) {
    return '\\text{${m.group(1)} ${m.group(2)}}';
  });
  // Ulang sekali lagi untuk 3 kata berturut-turut.
  s = s.replaceAllMapped(RegExp(r'\\text\{([^}]+)\}\s+\\text\{([^}]+)\}'), (m) {
    return '\\text{${m.group(1)} ${m.group(2)}}';
  });

  // Escape karakter % agar tidak dianggap komentar LaTeX.
  s = s.replaceAll('%', r'\%');
  return s.replaceAll(RegExp(r'\s+'), ' ').trim();
}

String _convertSqrt(String input) {
  var result = input;
  var guard = 0;
  while (result.contains('√') && guard < 12) {
    guard++;
    final idx = result.indexOf('√');
    final after = idx + 1;
    if (after < result.length && result[after] == '(') {
      int depth = 0;
      int end = -1;
      for (var i = after; i < result.length; i++) {
        if (result[i] == '(') depth++;
        if (result[i] == ')') {
          depth--;
          if (depth == 0) {
            end = i;
            break;
          }
        }
      }
      if (end != -1) {
        final inner = result.substring(after + 1, end);
        result = '${result.substring(0, idx)}\\sqrt{$inner}${result.substring(end + 1)}';
        continue;
      }
    }
    // √D atau √2 atau √(token pendek)
    final match = RegExp(r'^([A-Za-z0-9]+)').firstMatch(result.substring(after));
    if (match != null) {
      final token = match.group(1)!;
      result = '${result.substring(0, idx)}\\sqrt{$token}${result.substring(after + token.length)}';
    } else {
      result = '${result.substring(0, idx)}\\sqrt{}${result.substring(after)}';
    }
  }
  return result;
}

/// Widget kotak rumus bergaya buku teks modern menggunakan LaTeX (`flutter_math_fork`).
class ScryblFormulaBox extends StatelessWidget {
  const ScryblFormulaBox({
    super.key,
    required this.formula,
    this.accentColor = ScryblColors.primary,
    this.label = 'RUMUS KUNCI',
    this.compact = false,
  });

  final String formula;
  final Color accentColor;
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cleaned = stripMarkdownSyntax(formula);
    if (cleaned.isEmpty) return const SizedBox.shrink();
    final useLatex = isLikelyMathFormula(cleaned);
    final latex = useLatex ? toLatexExpression(cleaned) : '';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 16,
        vertical: compact ? 10 : 14,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accentColor.withValues(alpha: 0.06),
            const Color(0xFFF8FAFC),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (!compact && label.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.functions_rounded, size: 13, color: accentColor),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: ScryblTypography.body(
                    10,
                    weight: FontWeight.w800,
                    color: accentColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: useLatex
                ? Math.tex(
                    latex,
                    textStyle: TextStyle(
                      fontSize: compact ? 15.5 : 18.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0F172A),
                    ),
                    onErrorFallback: (_) => Text(
                      cleaned,
                      textAlign: TextAlign.center,
                      style: ScryblTypography.display(
                        compact ? 14.5 : 16,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                  )
                : Text(
                    cleaned,
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      compact ? 14.5 : 16,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Kartu ilustrasi materi yang lebar penuh dan bisa diketuk untuk Zoom Fullscreen (pinch + double tap).
class ScryblZoomableImageCard extends StatelessWidget {
  const ScryblZoomableImageCard({
    super.key,
    required this.imageUrl,
    required this.title,
    this.accentColor = ScryblColors.primary,
  });

  final String imageUrl;
  final String title;
  final Color accentColor;

  void _openFullscreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.black.withValues(alpha: 0.92),
        pageBuilder: (_, __, ___) => _FullscreenImageViewer(
          imageUrl: imageUrl,
          title: title,
        ),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openFullscreen(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: ScryblColors.divider),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'lesson_img_$imageUrl',
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                    filterQuality: FilterQuality.high,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return SizedBox(
                        height: 220,
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: accentColor,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.zoom_in_rounded, size: 15, color: Colors.white),
                        SizedBox(width: 5),
                        Text(
                          'Ketuk untuk Perbesar',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FullscreenImageViewer extends StatefulWidget {
  const _FullscreenImageViewer({
    required this.imageUrl,
    required this.title,
  });

  final String imageUrl;
  final String title;

  @override
  State<_FullscreenImageViewer> createState() => _FullscreenImageViewerState();
}

class _FullscreenImageViewerState extends State<_FullscreenImageViewer> {
  final TransformationController _controller = TransformationController();
  bool _isZoomed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleDoubleTapZoom(TapDownDetails details) {
    if (_isZoomed) {
      _controller.value = Matrix4.identity();
      setState(() => _isZoomed = false);
      return;
    }
    final pos = details.localPosition;
    const scale = 2.6;
    final matrix = Matrix4.identity()
      ..translateByDouble(-pos.dx * (scale - 1), -pos.dy * (scale - 1), 0.0, 1.0)
      ..scaleByDouble(scale, scale, 1.0, 1.0);
    _controller.value = matrix;
    setState(() => _isZoomed = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.94),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: GestureDetector(
                onDoubleTapDown: _toggleDoubleTapZoom,
                onDoubleTap: () {},
                child: InteractiveViewer(
                  transformationController: _controller,
                  minScale: 1.0,
                  maxScale: 5.5,
                  panEnabled: true,
                  onInteractionEnd: (_) {
                    final scale = _controller.value.getMaxScaleOnAxis();
                    if (_isZoomed != (scale > 1.15)) {
                      setState(() => _isZoomed = scale > 1.15);
                    }
                  },
                  child: Hero(
                    tag: 'lesson_img_${widget.imageUrl}',
                    child: Image.network(
                      widget.imageUrl,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (_isZoomed) ...[
                    IconButton.filled(
                      onPressed: () {
                        _controller.value = Matrix4.identity();
                        setState(() => _isZoomed = false);
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.16),
                      ),
                      icon: const Icon(Icons.zoom_out_map_rounded, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 6),
                  ],
                  IconButton.filled(
                    onPressed: () => Navigator.pop(context),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.16),
                    ),
                    icon: const Icon(Icons.close_rounded, color: Colors.white, size: 22),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 18,
              left: 24,
              right: 24,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Cubit 2 jari atau ketuk 2× untuk memperbesar detail gambar',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Renderer Markdown Materi Scrybl yang mengubah .md menjadi kartu terstruktur,
/// tipografi rapi, bullet/nomor modern, callout Tips, dan rumus LaTeX interaktif.
class ScryblMarkdownLessonView extends StatelessWidget {
  const ScryblMarkdownLessonView({
    super.key,
    required this.markdown,
    required this.accentColor,
    this.onTapParagraph,
  });

  final String markdown;
  final Color accentColor;
  final VoidCallback? onTapParagraph;

  @override
  Widget build(BuildContext context) {
    final sections = _parseSections(markdown);
    if (sections.isEmpty) {
      return Text(
        stripMarkdownSyntax(markdown),
        style: ScryblTypography.body(14, height: 1.55),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sections.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _buildSectionCard(sections[i]),
        ],
      ],
    );
  }

  Widget _buildSectionCard(_LessonSection sec) {
    final lower = sec.heading.toLowerCase();
    final isExample = lower.contains('contoh') || lower.contains('pembahasan');
    final isFormulaSec = lower.contains('rumus') || lower.contains('aturan');
    final isTipOnly = sec.heading.isEmpty && sec.blocks.every((b) => b.type == _BlockType.callout);

    if (isTipOnly) {
      return Column(
        children: [
          for (final b in sec.blocks) _buildCallout(b.text),
        ],
      );
    }

    final Color bg = isExample
        ? const Color(0xFFF0FDF4)
        : isFormulaSec
            ? accentColor.withValues(alpha: 0.05)
            : Colors.white;
    final Color border = isExample
        ? const Color(0xFFBBF7D0)
        : isFormulaSec
            ? accentColor.withValues(alpha: 0.22)
            : ScryblColors.divider;
    final Color badgeColor = isExample
        ? const Color(0xFF059669)
        : isFormulaSec
            ? accentColor
            : accentColor;
    final IconData icon = isExample
        ? Icons.edit_note_rounded
        : isFormulaSec
            ? Icons.functions_rounded
            : Icons.auto_stories_rounded;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (sec.heading.isNotEmpty) ...[
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 16, color: badgeColor),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    sec.heading,
                    style: ScryblTypography.display(15, color: const Color(0xFF0F172A)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          for (var j = 0; j < sec.blocks.length; j++) ...[
            if (j > 0) const SizedBox(height: 8),
            _buildBlock(sec.blocks[j], isFormulaSection: isFormulaSec, accent: badgeColor),
          ],
        ],
      ),
    );
  }

  Widget _buildBlock(
    _MdBlock block, {
    required bool isFormulaSection,
    required Color accent,
  }) {
    switch (block.type) {
      case _BlockType.callout:
        return _buildCallout(block.text);
      case _BlockType.formula:
        return ScryblFormulaBox(
          formula: block.text,
          accentColor: accent,
          label: isFormulaSection ? '' : 'RUMUS',
          compact: true,
        );
      case _BlockType.bullet:
        // Cek apakah isi bullet ini murni rumus (mis. "Rumus volume: **`V = ...`**")
        final formulaSplit = _extractLabeledFormula(block.text);
        if (formulaSplit != null) {
          return Padding(
            padding: EdgeInsets.only(left: block.indent ? 16 : 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        width: block.indent ? 5 : 6,
                        height: block.indent ? 5 : 6,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: block.indent ? 0.55 : 0.9),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(child: _buildRichText(formulaSplit.$1, accent)),
                  ],
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: ScryblFormulaBox(
                    formula: formulaSplit.$2,
                    accentColor: accent,
                    label: '',
                    compact: true,
                  ),
                ),
              ],
            ),
          );
        }
        return Padding(
          padding: EdgeInsets.only(left: block.indent ? 16 : 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Container(
                  width: block.indent ? 5 : 6,
                  height: block.indent ? 5 : 6,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: block.indent ? 0.55 : 0.9),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(child: _buildRichText(block.text, accent)),
            ],
          ),
        );
      case _BlockType.numbered:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                block.numberLabel,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(child: _buildRichText(block.text, accent)),
          ],
        );
      case _BlockType.paragraph:
        if (isFormulaSection && isLikelyMathFormula(block.text)) {
          return ScryblFormulaBox(
            formula: block.text,
            accentColor: accent,
            label: '',
            compact: true,
          );
        }
        final widget = _buildRichText(block.text, accent);
        if (onTapParagraph != null) {
          return InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTapParagraph,
            child: widget,
          );
        }
        return widget;
    }
  }

  Widget _buildCallout(String raw) {
    final cleaned = raw.replaceFirst(RegExp(r'^\*\*Tips (Dazi|Cepat):\*\*\s*', caseSensitive: false), '').trim();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(Icons.tips_and_updates_rounded, size: 18, color: Color(0xFFD97706)),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tips Cepat',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFB45309),
                  ),
                ),
                const SizedBox(height: 2),
                _buildRichText(cleaned, const Color(0xFFB45309), baseColor: const Color(0xFF78350F)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Jika baris berbentuk "Rumus volume: **`V = ⅓ × Luas Alas × t`**", pisahkan label & rumus LaTeX.
  (String, String)? _extractLabeledFormula(String text) {
    final m = RegExp(r'^([^:`]+:)\s*\*\*`([^`]+)`\*\*\s*$').firstMatch(text.trim()) ??
        RegExp(r'^([^:`]+:)\s*`([^`]+)`\s*$').firstMatch(text.trim());
    if (m == null) return null;
    final label = m.group(1)!.trim();
    final expr = m.group(2)!.trim();
    if (!isLikelyMathFormula(expr)) return null;
    return (label, expr);
  }

  Widget _buildRichText(
    String text,
    Color accent, {
    Color baseColor = const Color(0xFF1E293B),
  }) {
    final spans = <InlineSpan>[];
    final tokenRegex = RegExp(r'\*\*`([^`]+)`\*\*|\*\*([^*]+)\*\*|`([^`]+)`|\*([^*]+)\*');
    int lastEnd = 0;

    for (final m in tokenRegex.allMatches(text)) {
      if (m.start > lastEnd) {
        spans.add(TextSpan(text: text.substring(lastEnd, m.start)));
      }
      final boldCode = m.group(1);
      final boldText = m.group(2);
      final inlineCode = m.group(3);
      final italicText = m.group(4);

      if (boldCode != null || inlineCode != null) {
        final code = (boldCode ?? inlineCode)!.trim();
        final canTex = isLikelyMathFormula(code);
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: accent.withValues(alpha: 0.22)),
              ),
              child: canTex
                  ? Math.tex(
                      toLatexExpression(code),
                      textStyle: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                      onErrorFallback: (_) => Text(
                        code,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    )
                  : Text(
                      code,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
            ),
          ),
        );
      } else if (boldText != null) {
        spans.add(
          TextSpan(
            text: boldText,
            style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
        );
      } else if (italicText != null) {
        spans.add(
          TextSpan(
            text: italicText,
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: Color(0xFF475569),
            ),
          ),
        );
      }
      lastEnd = m.end;
    }

    if (lastEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastEnd)));
    }

    return Text.rich(
      TextSpan(
        style: ScryblTypography.body(13.8, height: 1.55, color: baseColor),
        children: spans,
      ),
    );
  }
}

enum _BlockType { paragraph, bullet, numbered, callout, formula }

class _MdBlock {
  const _MdBlock({
    required this.type,
    required this.text,
    this.indent = false,
    this.numberLabel = '',
  });

  final _BlockType type;
  final String text;
  final bool indent;
  final String numberLabel;
}

class _LessonSection {
  _LessonSection({required this.heading});
  final String heading;
  final List<_MdBlock> blocks = [];
}

List<_LessonSection> _parseSections(String raw) {
  final lines = raw.replaceAll('\r\n', '\n').split('\n');
  final sections = <_LessonSection>[];
  _LessonSection? current;

  _LessonSection ensureSection([String heading = '']) {
    if (current == null) {
      current = _LessonSection(heading: heading);
      sections.add(current!);
    }
    return current!;
  }

  for (final rawLine in lines) {
    final trimmed = rawLine.trim();
    if (trimmed.isEmpty) continue;
    // Abaikan # Title utama & markdown image (sudah dirender di hero header & zoom card)
    if (trimmed.startsWith('# ')) continue;
    if (RegExp(r'^!\[[^\]]*\]\([^)]+\)$').hasMatch(trimmed)) continue;

    if (trimmed.startsWith('## ')) {
      current = _LessonSection(heading: trimmed.substring(3).trim());
      sections.add(current!);
      continue;
    }

    if (trimmed.startsWith('>')) {
      final tip = trimmed.replaceFirst(RegExp(r'^>\s*'), '').trim();
      if (tip.isNotEmpty) {
        ensureSection().blocks.add(_MdBlock(type: _BlockType.callout, text: tip));
      }
      continue;
    }

    // Standalone formula line wrapped in **`...`** or `...`
    final standaloneFormula = RegExp(r'^\*\*`([^`]+)`\*\*$').firstMatch(trimmed) ??
        RegExp(r'^`([^`]+)`$').firstMatch(trimmed);
    if (standaloneFormula != null && isLikelyMathFormula(standaloneFormula.group(1)!)) {
      ensureSection().blocks.add(
        _MdBlock(type: _BlockType.formula, text: standaloneFormula.group(1)!.trim()),
      );
      continue;
    }

    // Bullet item (termasuk nested indent)
    final bulletMatch = RegExp(r'^(\s*)[-*]\s+(.+)$').firstMatch(rawLine);
    if (bulletMatch != null) {
      final isIndented = (bulletMatch.group(1)?.length ?? 0) >= 2;
      final content = bulletMatch.group(2)!.trim();
      // Jika bullet murni berisi `rumus = ...`
      final pureFormula = RegExp(r'^`([^`]+)`\.?$').firstMatch(content);
      if (pureFormula != null && isLikelyMathFormula(pureFormula.group(1)!)) {
        ensureSection().blocks.add(
          _MdBlock(type: _BlockType.formula, text: pureFormula.group(1)!.trim()),
        );
      } else {
        ensureSection().blocks.add(
          _MdBlock(type: _BlockType.bullet, text: content, indent: isIndented),
        );
      }
      continue;
    }

    // Numbered list item
    final numMatch = RegExp(r'^(\d+)\.\s+(.+)$').firstMatch(trimmed);
    if (numMatch != null) {
      ensureSection().blocks.add(
        _MdBlock(
          type: _BlockType.numbered,
          numberLabel: numMatch.group(1)!,
          text: numMatch.group(2)!.trim(),
        ),
      );
      continue;
    }

    ensureSection().blocks.add(_MdBlock(type: _BlockType.paragraph, text: trimmed));
  }

  return sections.where((s) => s.blocks.isNotEmpty).toList();
}
