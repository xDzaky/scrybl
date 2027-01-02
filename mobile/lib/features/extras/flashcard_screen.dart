import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/services/scrybl_native_service.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class _FlashcardItem {
  const _FlashcardItem({
    required this.id,
    required this.category,
    required this.subject,
    required this.front,
    required this.back,
    required this.tip,
    this.ttsText,
    this.ttsLocale,
  });

  final String id;
  final String category; // 'Rumus' | 'Bahasa' | 'Konsep'
  final String subject;
  final String front;
  final String back;
  final String tip;
  final String? ttsText;
  final String? ttsLocale;
}

const List<_FlashcardItem> _allFlashcards = [
  _FlashcardItem(
    id: 'fc_math_1',
    category: 'Rumus',
    subject: 'Matematika',
    front: 'Rumus Diskriminan Persamaan Kuadrat (ax² + bx + c = 0)?',
    back: 'D = b² − 4ac\n• D > 0: 2 akar real berbeda\n• D = 0: akar kembar\n• D < 0: tidak ada akar real',
    tip: 'Kurung bilangan negatif saat menghitung b².',
  ),
  _FlashcardItem(
    id: 'fc_math_2',
    category: 'Rumus',
    subject: 'Matematika',
    front: 'Rumus Teorema Pythagoras pada segitiga siku-siku?',
    back: 'c² = a² + b²\ndengan c adalah sisi miring (hipotenusa).',
    tip: 'Triple populer: 3-4-5, 5-12-13, 8-15-17.',
  ),
  _FlashcardItem(
    id: 'fc_sci_1',
    category: 'Rumus',
    subject: 'Sains (Fisika & Kimia)',
    front: 'Bunyi & rumus Hukum Newton II?',
    back: 'ΣF = m × a\nSatuan: Newton (1 N = 1 kg·m/s²)',
    tip: 'Pastikan massa (m) selalu dikonversi ke kilogram (kg).',
  ),
  _FlashcardItem(
    id: 'fc_sci_2',
    category: 'Rumus',
    subject: 'Sains (Fisika & Kimia)',
    front: 'Rumus Energi Kinetik (Ek) benda bergerak?',
    back: 'Ek = ½ × m × v²\nSatuan: Joule (J)',
    tip: 'Jika kecepatan v menjadi 2× lipat, Ek naik 4× lipat.',
  ),
  _FlashcardItem(
    id: 'fc_eco_1',
    category: 'Rumus',
    subject: 'Ekonomi',
    front: 'Rumus Laba / Rugi (Profit) sederhana?',
    back: 'π = TR − TC\nTR = Harga × Jumlah (P × Q)\nTC = Biaya Tetap + Biaya Variabel',
    tip: 'Titik impas (BEP) tercapai saat TR = TC.',
  ),
  _FlashcardItem(
    id: 'fc_rpl_1',
    category: 'Konsep',
    subject: 'Rekayasa Perangkat Lunak (RPL)',
    front: 'Sebutkan 4 pilar utama OOP (Object-Oriented Programming)!',
    back: '1. Encapsulation\n2. Inheritance\n3. Polymorphism\n4. Abstraction',
    tip: 'Gunakan Encapsulation untuk melindungi state internal class.',
  ),
  _FlashcardItem(
    id: 'fc_inf_1',
    category: 'Konsep',
    subject: 'Informatika',
    front: 'Perbedaan struktur data Stack dan Queue?',
    back: 'Stack = LIFO (Last In, First Out)\nQueue = FIFO (First In, First Out)',
    tip: 'Stack seperti tumpukan piring; Queue seperti antrean kasir.',
  ),
  _FlashcardItem(
    id: 'fc_id_1',
    category: 'Bahasa',
    subject: 'Bahasa Indonesia',
    front: 'Perbedaan paragraf Deduktif dan Induktif?',
    back: 'Deduktif: kalimat utama di awal paragraf.\nInduktif: kalimat utama/simpulan di akhir paragraf.',
    tip: 'Cek kalimat pertama dan terakhir terlebih dahulu saat membaca cepat.',
    ttsText: 'Paragraf deduktif meletakkan kalimat utama di awal, sedangkan induktif di akhir.',
    ttsLocale: 'id-ID',
  ),
  _FlashcardItem(
    id: 'fc_en_1',
    category: 'Bahasa',
    subject: 'Bahasa Inggris',
    front: 'Kapan kata kerja Simple Present ditambah akhiran -s/-es?',
    back: 'Saat kalimat positif dengan subjek He, She, atau It.\nContoh: He plays football every day.',
    tip: 'Setelah does / doesn’t, verb kembali ke bentuk dasar (V1).',
    ttsText: 'He plays football every day. She does not play on Sunday.',
    ttsLocale: 'en-US',
  ),
  _FlashcardItem(
    id: 'fc_jp_1',
    category: 'Bahasa',
    subject: 'Bahasa Jepang',
    front: 'Apa arti dan cara baca kalimat: 私は学生です?',
    back: 'Watashi wa gakusei desu\nArti: Saya adalah seorang pelajar.',
    tip: 'Partikel topik は selalu dibaca "wa", bukan "ha".',
    ttsText: 'わたしはがくせいです',
    ttsLocale: 'ja-JP',
  ),
  _FlashcardItem(
    id: 'fc_ar_1',
    category: 'Bahasa',
    subject: 'Bahasa Arab',
    front: 'Tiga jenis kata (kalimah) dalam ilmu Nahwu dasar?',
    back: 'اِسْمٌ (Isim = kata benda)\nفِعْلٌ (Fi\'il = kata kerja)\nحَرْفٌ (Harf = kata tugas)',
    tip: 'Kata yang diawali ال atau berharakat tanwin termasuk Isim.',
    ttsText: 'اِسْمٌ، فِعْلٌ، حَرْفٌ',
    ttsLocale: 'ar-SA',
  ),
  _FlashcardItem(
    id: 'fc_zh_1',
    category: 'Bahasa',
    subject: 'Bahasa Mandarin',
    front: 'Apa arti 4 nada dari suku kata: mā, má, mǎ, mà?',
    back: 'mā (妈) = ibu • má (麻) = rami\nmǎ (马) = kuda • mà (骂) = marah',
    tip: 'Nada 1 datar tinggi, Nada 2 naik, Nada 3 turun-naik, Nada 4 turun tegas.',
    ttsText: '妈，麻，马，骂',
    ttsLocale: 'zh-CN',
  ),
];

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  static const List<String> _categories = ['Semua', 'Rumus', 'Bahasa', 'Konsep'];

  String _selectedCategory = 'Semua';
  late List<_FlashcardItem> _queue;
  bool _isFlipped = false;
  int _masteredCount = 0;
  int _xpEarned = 0;

  @override
  void initState() {
    super.initState();
    _resetDeck('Semua');
  }

  @override
  void dispose() {
    ScryblNativeService.stopTts();
    super.dispose();
  }

  void _resetDeck(String category) {
    final filtered = category == 'Semua'
        ? List<_FlashcardItem>.of(_allFlashcards)
        : _allFlashcards.where((c) => c.category == category).toList();
    setState(() {
      _selectedCategory = category;
      _queue = filtered;
      _isFlipped = false;
      _masteredCount = 0;
      _xpEarned = 0;
    });
  }

  void _markRepeat() {
    if (_queue.isEmpty) return;
    ScryblNativeService.stopTts();
    setState(() {
      final current = _queue.removeAt(0);
      _queue.add(current);
      _isFlipped = false;
    });
  }

  void _markMastered() {
    if (_queue.isEmpty) return;
    ScryblNativeService.stopTts();
    unawaited(ScryblNativeService.playSound('correct'));
    ScryblAppState.instance.addXp(5);
    setState(() {
      _queue.removeAt(0);
      _masteredCount += 1;
      _xpEarned += 5;
      _isFlipped = false;
    });
  }

  Future<void> _speakCard(_FlashcardItem card) async {
    if (card.ttsText == null || card.ttsLocale == null) return;
    final ok = await ScryblNativeService.speak(
      card.ttsText!,
      locale: card.ttsLocale!,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ScryblStrings.tr(
              'Audio pengucapan hanya aktif di perangkat Android.',
              'Pronunciation audio is available on Android devices.',
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final total = _masteredCount + _queue.length;
        final progress = total == 0 ? 1.0 : _masteredCount / total;
        final current = _queue.isNotEmpty ? _queue.first : null;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(
            title: Text(ScryblStrings.t('Mode Flashcard')),
            actions: [
              IconButton(
                tooltip: ScryblStrings.tr('Acak ulang kartu', 'Reshuffle deck'),
                onPressed: () => _resetDeck(_selectedCategory),
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              // Filter kategori
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final cat = _categories[i];
                    final selected = _selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      selectedColor: state.accentColor.withValues(alpha: 0.14),
                      labelStyle: ScryblTypography.body(
                        12.5,
                        weight: FontWeight.w700,
                        color: selected ? state.accentColor : ScryblColors.inkSecondary,
                      ),
                      side: BorderSide(
                        color: selected ? state.accentColor : const Color(0xFFDCE3EF),
                      ),
                      onSelected: (_) => _resetDeck(cat),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),

              // Progres hafalan
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          ScryblStrings.tr(
                            'Hafalan Sesi Ini: $_masteredCount / $total kartu',
                            'Session Progress: $_masteredCount / $total cards',
                          ),
                          style: ScryblTypography.body(12.5, weight: FontWeight.w700),
                        ),
                        const Spacer(),
                        ScryblPill(
                          label: '+$_xpEarned XP',
                          background: const Color(0xFFECFDF5),
                          foreground: const Color(0xFF047857),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: const Color(0xFFE5EAF3),
                        valueColor: AlwaysStoppedAnimation<Color>(state.accentColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              if (current == null)
                ScryblCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: Color(0xFFECFDF5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified_rounded,
                          size: 36,
                          color: Color(0xFF059669),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        ScryblStrings.tr(
                          'Semua Flashcard Selesai!',
                          'All Flashcards Mastered!',
                        ),
                        style: ScryblTypography.display(18),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ScryblStrings.tr(
                          'Kamu berhasil menghafal $total kartu dan meraih +$_xpEarned XP.',
                          'You mastered $total cards and earned +$_xpEarned XP.',
                        ),
                        textAlign: TextAlign.center,
                        style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => _resetDeck(_selectedCategory),
                          icon: const Icon(Icons.replay_rounded),
                          label: Text(
                            ScryblStrings.tr('Ulangi Deck Ini', 'Restart This Deck'),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                // Kartu 3D Flip interaktif
                GestureDetector(
                  onTap: () => setState(() => _isFlipped = !_isFlipped),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: _isFlipped ? 1 : 0),
                    duration: const Duration(milliseconds: 320),
                    curve: Curves.easeInOut,
                    builder: (context, value, _) {
                      final angle = value * math.pi;
                      final showBack = value > 0.5;
                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0012)
                          ..rotateY(angle),
                        child: showBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(math.pi),
                                child: _buildCardFace(
                                  card: current,
                                  isBack: true,
                                  accent: state.accentColor,
                                ),
                              )
                            : _buildCardFace(
                                card: current,
                                isBack: false,
                                accent: state.accentColor,
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    _isFlipped
                        ? ScryblStrings.tr(
                            'Ketuk kartu untuk balik ke pertanyaan',
                            'Tap card to flip back to question',
                          )
                        : ScryblStrings.tr(
                            'Ketuk kartu untuk lihat jawaban & tips',
                            'Tap card to reveal answer & tip',
                          ),
                    style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _markRepeat,
                        icon: const Icon(Icons.replay_rounded, size: 18),
                        label: Text(ScryblStrings.tr('Ulang Lagi', 'Review Again')),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _markMastered,
                        icon: const Icon(Icons.check_circle_rounded, size: 18),
                        label: Text(ScryblStrings.tr('Sudah Hafal (+5 XP)', 'Got It (+5 XP)')),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF059669),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildCardFace({
    required _FlashcardItem card,
    required bool isBack,
    required Color accent,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 260),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isBack ? const Color(0xFFF8FAFF) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isBack ? accent.withValues(alpha: 0.45) : const Color(0xFFE2E8F0),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: ScryblColors.ink.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ScryblPill(
                label: card.subject,
                background: accent.withValues(alpha: 0.12),
                foreground: accent,
              ),
              const Spacer(),
              if (card.ttsText != null)
                IconButton(
                  tooltip: ScryblStrings.tr('Dengarkan pengucapan', 'Listen pronunciation'),
                  onPressed: () => _speakCard(card),
                  icon: Icon(Icons.volume_up_rounded, color: accent),
                ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: isBack ? const Color(0xFFECFDF5) : const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isBack
                      ? ScryblStrings.tr('JAWABAN', 'ANSWER')
                      : ScryblStrings.tr('PERTANYAAN', 'QUESTION'),
                  style: ScryblTypography.body(
                    10.5,
                    weight: FontWeight.w800,
                    color: isBack ? const Color(0xFF047857) : ScryblColors.indigo,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            isBack ? card.back : card.front,
            style: isBack
                ? ScryblTypography.body(15.5, weight: FontWeight.w700, height: 1.5)
                : ScryblTypography.display(18.5).copyWith(height: 1.35),
          ),
          const SizedBox(height: 18),
          if (isBack)
            Container(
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
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 17,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      card.tip,
                      style: ScryblTypography.body(
                        12,
                        color: const Color(0xFF92400E),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Row(
              children: [
                Icon(Icons.touch_app_rounded, size: 16, color: accent),
                const SizedBox(width: 6),
                Text(
                  ScryblStrings.tr('Ketuk untuk balik kartu', 'Tap to flip'),
                  style: ScryblTypography.body(12, weight: FontWeight.w600, color: accent),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
