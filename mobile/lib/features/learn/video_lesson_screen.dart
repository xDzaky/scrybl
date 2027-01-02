import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

enum _VideoLessonId {
  mathQuadrat,
  scienceWorkEnergy,
  indonesianDiscourse,
  englishReading,
  japaneseGreeting,
  arabicNahwu,
  mandarinGreeting,
  rplOop,
  informaticsDataStructures,
  economyCentralTendency,
  artTypography,
  historyNationalMovement,
}

class _VideoAssetConfig {
  const _VideoAssetConfig({
    required this.id,
    required this.assetPath,
    required this.description,
  });

  final _VideoLessonId id;
  final String assetPath;
  final String description;
}

const _kMathQuadratConfig = _VideoAssetConfig(
  id: _VideoLessonId.mathQuadrat,
  assetPath: 'assets/video/Vidio_Matematika.mp4',
  description:
      'Penjelasan visual fungsi kuadrat, syarat a ≠ 0, rumus diskriminan D = b² − 4ac, tiga kondisi grafik, contoh soal, dan tips tanda kurung.',
);

const _kScienceWorkEnergyConfig = _VideoAssetConfig(
  id: _VideoLessonId.scienceWorkEnergy,
  assetPath: 'assets/video/Vidio_Sains.mp4',
  description:
      'Penjelasan visual konsep Usaha (W = F × s), Energi Kinetik (Ek = ½mv²), Energi Potensial (Ep = mgh), dan Hukum Kekekalan Energi Mekanik (Em = Ep + Ek = tetap).',
);

const _kIndonesianDiscourseConfig = _VideoAssetConfig(
  id: _VideoLessonId.indonesianDiscourse,
  assetPath: 'assets/video/Vidio_Bahasa_Indonesia.mp4',
  description:
      'Penjelasan visual Analisis Wacana: membedakan kohesi (kepaduan bentuk/kata penghubung) dan koherensi (kepaduan makna/logika antarparagraf) agar bacaan utuh dan mudah dipahami.',
);

const _kEnglishReadingConfig = _VideoAssetConfig(
  id: _VideoLessonId.englishReading,
  assetPath: 'assets/video/Vidio_Bahasa_Inggris.mp4',
  description:
      'Penjelasan visual strategi Reading Comprehension: Skimming untuk menangkap Main Idea, Scanning untuk memburu detail spesifik, Context Clues untuk menebak kosakata asing, dan tips membaca soal lebih dulu.',
);

const _kJapaneseGreetingConfig = _VideoAssetConfig(
  id: _VideoLessonId.japaneseGreeting,
  assetPath: 'assets/video/Vidio_Bahasa_Jepang.mp4',
  description:
      'Penjelasan visual salam berdasarkan waktu (Ohayou gozaimasu, Konnichiwa, Konbanwa), perkenalan diri 3 langkah (Jikoshoukai), ungkapan sopan harian, dan etika Ojigi.',
);

const _kArabicNahwuConfig = _VideoAssetConfig(
  id: _VideoLessonId.arabicNahwu,
  assetPath: 'assets/video/Vidio_Bahasa_Arab.mp4',
  description:
      "Penjelasan visual 3 pilar kata dalam ilmu Nahwu: Isim (kata benda tanpa waktu), Fi'il (kata kerja terikat waktu: Madhi, Mudhari, Amr), Huruf (kata penghubung), dan bedah kalimat utuh.",
);

const _kMandarinGreetingConfig = _VideoAssetConfig(
  id: _VideoLessonId.mandarinGreeting,
  assetPath: 'assets/video/Vidio_Bahasa_Mandarin.mp4',
  description:
      'Penjelasan visual sapaan bahasa Mandarin (Nǐ hǎo, Nín hǎo, Zǎoshang hǎo), pola perkenalan Wǒ jiào, ungkapan sopan harian (Xièxie, Bú kèqi, Zàijiàn), dan tips nada.',
);

const _kRplOopConfig = _VideoAssetConfig(
  id: _VideoLessonId.rplOop,
  assetPath: 'assets/video/Vidio_RPL.mp4',
  description:
      'Penjelasan visual konsep Object-Oriented Programming: perbedaan Class (blueprint) vs Object (hasil nyata), atribut & method, serta 4 pilar OOP (Encapsulation, Inheritance, Polymorphism, Abstraction).',
);

const _kInformaticsDataConfig = _VideoAssetConfig(
  id: _VideoLessonId.informaticsDataStructures,
  assetPath: 'assets/video/Vidio_Informatika.mp4',
  description:
      'Penjelasan visual 4 struktur data dasar: Array (loker berindeks nol), Stack (tumpukan LIFO), Queue (antrean FIFO), dan Map/Dictionary (pasangan Key-Value).',
);

const _kEconomyCentralTendencyConfig = _VideoAssetConfig(
  id: _VideoLessonId.economyCentralTendency,
  assetPath: 'assets/video/Vidio_Ekonomi.mp4',
  description:
      'Penjelasan visual 3 ukuran pemusatan data: Mean (rata-rata hitung), Median (nilai tengah tahan outlier), Modus (nilai paling sering muncul), serta penerapannya pada data berkelompok.',
);

const _kArtTypographyConfig = _VideoAssetConfig(
  id: _VideoLessonId.artTypography,
  assetPath: 'assets/video/Vidio_Seni_Desain.mp4',
  description:
      'Penjelasan visual Tipografi & Hierarki: 3 keluarga font (Serif, Sans-Serif, Display), 3 tingkat hierarki visual (Headline, Subjudul, Body), peran whitespace, dan aturan maksimal 2 font.',
);

const _kHistoryNationalMovementConfig = _VideoAssetConfig(
  id: _VideoLessonId.historyNationalMovement,
  assetPath: 'assets/video/Vidio_Sejarah_Budaya.mp4',
  description:
      'Penjelasan visual Era Pergerakan Nasional: pergeseran strategi dari kedaerahan ke organisasi modern, Budi Utomo (1908), Sarekat Islam, Indische Partij (1912), dan Sumpah Pemuda (1928).',
);

_VideoAssetConfig? _resolveVideoConfig(String subject, String title) {
  final normalizedSubject = subject.toLowerCase();
  final normalizedTitle = title.toLowerCase();
  if (normalizedSubject.contains('matematika') ||
      normalizedTitle.contains('fungsi kuadrat')) {
    return _kMathQuadratConfig;
  }
  if (normalizedSubject.contains('sains') ||
      normalizedSubject.contains('fisika') ||
      normalizedTitle.contains('usaha') ||
      normalizedTitle.contains('energi')) {
    return _kScienceWorkEnergyConfig;
  }
  if (normalizedSubject.contains('bahasa indonesia') ||
      normalizedTitle.contains('analisis wacana') ||
      normalizedTitle.contains('kohesi')) {
    return _kIndonesianDiscourseConfig;
  }
  if (normalizedSubject.contains('bahasa inggris') ||
      normalizedSubject.contains('english') ||
      normalizedTitle.contains('reading comprehension') ||
      normalizedTitle.contains('skimming')) {
    return _kEnglishReadingConfig;
  }
  if (normalizedSubject.contains('bahasa mandarin') ||
      normalizedSubject.contains('mandarin') ||
      normalizedTitle.contains('你好')) {
    return _kMandarinGreetingConfig;
  }
  if (normalizedSubject.contains('bahasa jepang') ||
      normalizedSubject.contains('jepang') ||
      (normalizedTitle.contains('salam') && !normalizedTitle.contains('你好'))) {
    return _kJapaneseGreetingConfig;
  }
  if (normalizedSubject.contains('bahasa arab') ||
      normalizedSubject.contains('arab') ||
      normalizedTitle.contains('nahwu') ||
      normalizedTitle.contains('isim')) {
    return _kArabicNahwuConfig;
  }
  if (normalizedSubject.contains('rpl') ||
      normalizedSubject.contains('rekayasa perangkat lunak') ||
      normalizedTitle.contains('oop') ||
      normalizedTitle.contains('class')) {
    return _kRplOopConfig;
  }
  if (normalizedSubject.contains('informatika') ||
      normalizedTitle.contains('struktur data')) {
    return _kInformaticsDataConfig;
  }
  if (normalizedSubject.contains('ekonomi') ||
      normalizedSubject.contains('statistika') ||
      normalizedTitle.contains('mean') ||
      normalizedTitle.contains('median') ||
      normalizedTitle.contains('modus')) {
    return _kEconomyCentralTendencyConfig;
  }
  if (normalizedSubject.contains('seni') ||
      normalizedSubject.contains('desain') ||
      normalizedTitle.contains('tipografi') ||
      normalizedTitle.contains('hierarki')) {
    return _kArtTypographyConfig;
  }
  if (normalizedSubject.contains('sejarah') ||
      normalizedSubject.contains('budaya') ||
      normalizedTitle.contains('pergerakan nasional') ||
      normalizedTitle.contains('kebangkitan')) {
    return _kHistoryNationalMovementConfig;
  }
  return null;
}

String _formatDuration(Duration d) {
  final totalSeconds = d.inSeconds < 0 ? 0 : d.inSeconds;
  final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
  final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

/// Halaman Video Lesson:
/// ATURAN PRODUK: Sengaja TANPA maskot Dazi di UI Flutter agar pemutar video bersih tanpa distraksi.
class VideoLessonScreen extends StatefulWidget {
  const VideoLessonScreen({super.key});

  @override
  State<VideoLessonScreen> createState() => _VideoLessonScreenState();
}

class _VideoLessonScreenState extends State<VideoLessonScreen>
    with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  _VideoAssetConfig? _videoConfig;

  bool _argsParsed = false;
  String _lessonTitle = 'Video Pembelajaran';
  String _subjectName = 'Matematika';
  int? _nodeIndex;
  String? _lessonId;

  bool _isInitializing = false;
  bool _hasError = false;
  String? _errorMessage;

  static const List<double> _speedOptions = [0.75, 1.0, 1.25, 1.5];

  bool _showControls = true;
  bool _isMuted = false;
  double _playbackSpeed = 1.0;
  bool _isDragging = false;
  double _dragValueMs = 0;
  Timer? _hideControlsTimer;
  String? _skipIndicator;
  Timer? _skipIndicatorTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_argsParsed) return;
    _argsParsed = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      if (args['title'] is String) _lessonTitle = args['title'] as String;
      if (args['subject'] is String) _subjectName = args['subject'] as String;
      if (args['nodeIndex'] is int) _nodeIndex = args['nodeIndex'] as int;
      if (args['lessonId'] is String) _lessonId = args['lessonId'] as String;
    }

    _videoConfig = _resolveVideoConfig(_subjectName, _lessonTitle);
    if (_videoConfig != null) {
      _initPlayer(_videoConfig!.assetPath);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (c.value.isPlaying) {
        c.pause();
      }
    }
  }

  Future<void> _initPlayer(String assetPath) async {
    _hideControlsTimer?.cancel();
    final oldController = _controller;
    _controller = null;
    if (oldController != null) {
      oldController.removeListener(_onVideoTick);
      await oldController.dispose();
    }

    if (!mounted) return;
    setState(() {
      _isInitializing = true;
      _hasError = false;
      _errorMessage = null;
    });

    final options = VideoPlayerOptions(
      mixWithOthers: false,
      allowBackgroundPlayback: false,
    );
    final isNetworkUrl = assetPath.startsWith('http://') || assetPath.startsWith('https://');
    final controller = isNetworkUrl
        ? VideoPlayerController.networkUrl(Uri.parse(assetPath), videoPlayerOptions: options)
        : VideoPlayerController.asset(assetPath, videoPlayerOptions: options);
    try {
      await controller.initialize();
      await controller.setLooping(false);
      await controller.setVolume(_isMuted ? 0.0 : 1.0);
      await controller.setPlaybackSpeed(_playbackSpeed);
      controller.addListener(_onVideoTick);

      if (!mounted) {
        controller.removeListener(_onVideoTick);
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _isInitializing = false;
        _showControls = true;
      });
    } catch (_) {
      controller.dispose();
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _hasError = true;
        _errorMessage =
            'Video gagal dimuat. Pastikan asset tersedia lalu coba lagi.';
      });
    }
  }

  void _onVideoTick() {
    if (!mounted) return;
    final c = _controller;
    if (c == null) return;

    if (c.value.hasError && !_hasError) {
      setState(() {
        _hasError = true;
        _errorMessage = c.value.errorDescription ??
            'Terjadi kendala saat memutar video.';
      });
      return;
    }

    final duration = c.value.duration;
    final position = c.value.position;
    if (duration > Duration.zero && position >= duration && !_showControls) {
      _hideControlsTimer?.cancel();
      setState(() => _showControls = true);
      return;
    }

    if (!_isDragging) {
      setState(() {});
    }
  }

  void _scheduleHideControls() {
    _hideControlsTimer?.cancel();
    final c = _controller;
    if (c == null || !c.value.isPlaying) return;
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted || _isDragging) return;
      final active = _controller;
      if (active != null && active.value.isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) {
      _scheduleHideControls();
    } else {
      _hideControlsTimer?.cancel();
    }
  }

  Future<void> _togglePlayPause() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;

    if (c.value.isPlaying) {
      await c.pause();
      _hideControlsTimer?.cancel();
      if (mounted) setState(() => _showControls = true);
    } else {
      if (c.value.duration > Duration.zero &&
          c.value.position >= c.value.duration) {
        await c.seekTo(Duration.zero);
      }
      // Pastikan volume & audio focus aktif setiap kali mulai putar.
      await c.setVolume(_isMuted ? 0.0 : 1.0);
      await c.play();
      if (mounted) setState(() => _showControls = true);
      _scheduleHideControls();
    }
  }

  Future<void> _seekBy(Duration delta) async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    final maxMs = c.value.duration.inMilliseconds;
    final targetMs = (c.value.position + delta).inMilliseconds.clamp(0, maxMs);
    await c.seekTo(Duration(milliseconds: targetMs));
    _showSkipFeedback(delta.inSeconds < 0 ? '${delta.inSeconds} dtk' : '+${delta.inSeconds} dtk');
    _scheduleHideControls();
  }

  void _showSkipFeedback(String label) {
    _skipIndicatorTimer?.cancel();
    if (mounted) setState(() => _skipIndicator = label);
    _skipIndicatorTimer = Timer(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _skipIndicator = null);
    });
  }

  Future<void> _cyclePlaybackSpeed() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    final idx = _speedOptions.indexOf(_playbackSpeed);
    final nextSpeed = _speedOptions[(idx + 1) % _speedOptions.length];
    _playbackSpeed = nextSpeed;
    await c.setPlaybackSpeed(_playbackSpeed);
    if (mounted) setState(() {});
    _scheduleHideControls();
  }

  String _formatSpeed(double speed) {
    if (speed == 1.0) return '1x';
    if (speed == 1.5) return '1.5x';
    return '${speed}x';
  }

  Future<void> _toggleMute() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    _isMuted = !_isMuted;
    await c.setVolume(_isMuted ? 0.0 : 1.0);
    if (mounted) setState(() {});
    _scheduleHideControls();
  }

  Future<void> _openFullscreen() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    _hideControlsTimer?.cancel();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => _FullscreenVideoPage(
          controller: c,
          isMuted: _isMuted,
          playbackSpeed: _playbackSpeed,
          onMuteChanged: (muted) => _isMuted = muted,
          onSpeedChanged: (speed) => _playbackSpeed = speed,
        ),
      ),
    );
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    if (mounted) {
      setState(() => _showControls = true);
      _scheduleHideControls();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _hideControlsTimer?.cancel();
    _skipIndicatorTimer?.cancel();
    final c = _controller;
    _controller = null;
    if (c != null) {
      c.removeListener(_onVideoTick);
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final isAlreadyMastered = _nodeIndex != null &&
            state.isNodeMastered(_subjectName, _nodeIndex!);
        final config = _videoConfig;
        final c = _controller;

        return Scaffold(
          appBar: AppBar(title: Text('Video: $_lessonTitle')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: ScryblPill(
                  label: config != null
                      ? 'Video Tersedia • Offline Ready'
                      : 'Materi Video • Fokus Penuh',
                  background: config != null
                      ? ScryblColors.successBg
                      : ScryblColors.dangerBg,
                  foreground: config != null
                      ? ScryblColors.successInk
                      : ScryblColors.danger,
                ),
              ),
              const SizedBox(height: 12),
              _buildPlayerSurface(config, c),
              const SizedBox(height: 14),
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_lessonTitle, style: ScryblTypography.display(17)),
                    const SizedBox(height: 6),
                    Text(
                      config?.description ??
                          'Materi $_subjectName ini sengaja dibuat bersih tanpa maskot agar siswa fokus penuh pada penjelasan visual dan catatan waktu.',
                      style: ScryblTypography.body(13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _buildSummaryNotesCard(config),
              const SizedBox(height: 18),
              ScryblPrimaryButton(
                label: _nodeIndex == null
                    ? ScryblStrings.t('Selesai Menonton →')
                    : (isAlreadyMastered
                        ? ScryblStrings.t('Video Sudah Tuntas ✓')
                        : ScryblStrings.t('Selesaikan Video (+50 XP)')),
                onPressed: () {
                  _controller?.pause();
                  if (_nodeIndex != null && !isAlreadyMastered) {
                    final unlockedCert = state.completeLessonNode(
                      _subjectName,
                      _nodeIndex!,
                      remoteLessonId: _lessonId,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          unlockedCert
                              ? 'Selamat! 5/5 bab $_subjectName tuntas — Sertifikat Kelulusan terbuka!'
                              : 'Video "$_lessonTitle" selesai! (+50 XP) Bab berikutnya terbuka.',
                        ),
                        action: unlockedCert
                            ? SnackBarAction(
                                label: 'Lihat Sertifikat',
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  ScryblRoutes.certificates,
                                ),
                              )
                            : null,
                      ),
                    );
                  }
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryNotesCard(_VideoAssetConfig? config) {
    if (config == null) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Materi Ringkas', style: ScryblTypography.display(15.5)),
            const SizedBox(height: 6),
            Text(
              'Ringkasan tambahan untuk materi $_subjectName ($_lessonTitle) akan ditampilkan di sini untuk melengkapi penjelasan dari video.',
              style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.scienceWorkEnergy) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.science_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Dalam fisika, usaha terjadi hanya jika gaya yang diberikan membuat benda berpindah posisi:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'W = F × s   (satuan: Joule)',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      13.5,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Jika benda tidak berpindah (s = 0), maka usaha W = 0.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tiga Rumus Utama Energi',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Ek = ½mv²',
              text: 'Energi kinetik benda bergerak — dipengaruhi massa (m) dan kuadrat kecepatan (v).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Ep = mgh',
              text: 'Energi potensial akibat ketinggian (h) dan percepatan gravitasi (g).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Em = Ep + Ek',
              text: 'Energi mekanik total selalu TETAP saat energi berubah bentuk tanpa gesekan.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                'Tips cepat: kecepatan (v) berpangkat dua di Ek — jadi saat kecepatan naik 2× lipat, energi kinetiknya melonjak 4× lipat!',
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.indonesianDiscourse) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.article_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Wacana yang baik tidak cukup hanya tersusun dari kalimat yang rapi, tetapi juga harus menyatu secara bentuk dan logika makna:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'Wacana Utuh = Kohesi + Koherensi',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      13.5,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kohesi menyambung struktur kalimat; koherensi menyambung alur gagasan.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Dua Pilar Analisis Wacana',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Kohesi',
              text: 'Kepaduan bentuk lewat kata ganti (ia, tersebut), konjungsi (namun, karena itu), atau pengulangan kata kunci.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Koherensi',
              text: 'Kepaduan makna dan hubungan logis sebab-akibat, urutan waktu, atau perbandingan antarkalimat.',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Cek Fokus',
              text: 'Pastikan setiap kalimat penjelas mendukung satu ide pokok agar paragraf tidak melompat topik.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                'Tips cepat: jika konjungsi cocok tetapi maknanya tidak nyambung, artinya teks kohesif namun tidak koheren.',
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.englishReading) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.translate_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Kamu tidak perlu menerjemahkan teks bahasa Inggris kata demi kata. Gunakan strategi membaca cepat sesuai jenis soal:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'Baca Soal Dulu → Pilih Skimming / Scanning',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      13.2,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Hemat waktu ujian dengan langsung membidik informasi yang ditanyakan.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tiga Teknik Inti Reading Comprehension',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Skimming',
              text: 'Baca cepat judul, kalimat pertama tiap paragraf, dan kesimpulan untuk menangkap Main Idea.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Scanning',
              text: 'Sapu teks cepat untuk memburu detail spesifik seperti angka, tahun, nama, atau lokasi.',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Context Clues',
              text: 'Tebak arti kosakata asing dari kata sinyal di sekitarnya, seperti however (lawan kata) atau such as (contoh).',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                'Tips ujian: soal tentang Main Idea atau tujuan teks → pakai Skimming; soal tentang tanggal, angka, atau detail khusus → pakai Scanning.',
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.japaneseGreeting) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.language_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Dalam budaya Jepang, salam (Aisatsu) dan perkenalan diri (Jikoshoukai) mengikuti urutan sopan yang konsisten:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'Hajimemashite → Watashi wa [Nama] desu → Yoroshiku onegaishimasu',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      12.8,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '3 langkah wajib saat memperkenalkan diri pertama kali dalam bahasa Jepang.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Salam Berdasarkan Waktu',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Pagi',
              text: 'Ohayou gozaimasu (おはようございます) — Selamat pagi (kasual: Ohayou).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Siang',
              text: 'Konnichiwa (こんにちは) — Halo / Selamat siang hingga sore.',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Malam',
              text: 'Konbanwa (こんばんは) — Selamat malam.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                'Ungkapan harian & budaya: Arigatou gozaimasu (terima kasih), Sumimasen (permisi/maaf), dan sertai perkenalan dengan Ojigi (membungkuk 15°–30°).',
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.arabicNahwu) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.menu_book_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Seluruh kata dalam ilmu Nahwu bahasa Arab terbagi menjadi tiga jenis utama:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    "الِاسْمُ (Isim)  •  الْفِعْلُ (Fi'il)  •  الْحَرْفُ (Huruf)",
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      13,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tiga pondasi utama untuk membedah struktur kalimat bahasa Arab.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Ciri & Pembagian Utama',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Isim',
              text: 'Kata benda/sifat tanpa waktu — ditandai tanwin (كِتَابٌ) atau awalan ال (الْمَسْجِدُ).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: "Fi'il",
              text: 'Kata kerja terikat waktu: Madhi (كَتَبَ / lampau), Mudhari (يَكْتُبُ / kini), Amr (اُكْتُبْ / perintah).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Huruf',
              text: 'Kata penghubung yang bermakna saat digabung: فِي (di dalam), مِنْ (dari), إِلَى (ke).',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                "Contoh bedah kalimat: ذَهَبَ أَحْمَدُ إِلَى الْمَدْرَسَةِ → ذَهَبَ (Fi'il), أَحْمَدُ (Isim), إِلَى (Huruf), الْمَدْرَسَةِ (Isim).",
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.mandarinGreeting) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.translate_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Pola salam dan perkenalan dasar bahasa Mandarin sangat ringkas — kuncinya ada di pilihan kata sopan dan intonasi nada:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    '我叫 [Nama] (Wǒ jiào ...)  •  很高兴认识你',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      13,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Nama saya ... • Senang berkenalan denganmu (Hěn gāoxìng rènshi nǐ).',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Sapaan & Ungkapan Harian',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Sapaan',
              text: '你好 (Nǐ hǎo / halo), 您好 (Nín hǎo / sopan ke orang tua), 早上好 (Zǎoshang hǎo / selamat pagi).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Terima Kasih',
              text: '谢谢 (Xièxie / terima kasih) → dijawab 不客气 (Bú kèqi / sama-sama).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Berpisah',
              text: '再见 (Zàijiàn) — Sampai jumpa.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.border),
              ),
              child: Text(
                'Tips nada: perubahan intonasi mengubah arti kata. Pada 你好 (nada 3 + nada 3), suku kata pertama diucapkan naik ringan (Ní hǎo).',
                style: ScryblTypography.body(
                  11.8,
                  weight: FontWeight.w600,
                  color: ScryblColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.rplOop) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.code_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'OOP (Object-Oriented Programming) menyusun kode seperti objek di dunia nyata agar rapi, modular, dan mudah dikembangkan:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: ScryblColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.primaryBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'Class = Blueprint (Cetakan)  •  Object = Hasil Nyata',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.display(
                      12.8,
                      color: ScryblColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Class berisi atribut (data) dan method (aksi); satu Class bisa mencetak banyak Object.',
                    textAlign: TextAlign.center,
                    style: ScryblTypography.body(
                      11.5,
                      color: ScryblColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Empat Pilar Utama OOP',
              style: ScryblTypography.body(
                13,
                weight: FontWeight.w800,
                color: ScryblColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Encapsulation',
              text: 'Membungkus data sensitif agar hanya diakses lewat method yang aman.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Inheritance',
              text: 'Pewarisan sifat dari Class induk ke Class anak tanpa menulis ulang kode.',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Polymorphism',
              text: 'Satu nama method yang sama bekerja berbeda sesuai jenis Class-nya.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Abstraction',
              text: 'Menampilkan fungsi penting bagi pengguna dan menyembunyikan kerumitan internal.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.informaticsDataStructures) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.storage_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Struktur data mengatur cara data disimpan dan diambil agar program bekerja jauh lebih cepat dan efisien:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Array',
              text: 'Deretan loker berurutan dengan indeks mulai dari 0 — akses elemen langsung sangat cepat.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Stack (LIFO)',
              text: 'Tumpukan Last In, First Out — terakhir masuk, pertama keluar (contoh: tombol Undo Ctrl+Z).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Queue (FIFO)',
              text: 'Antrean First In, First Out — pertama masuk, pertama dilayani (contoh: antrean printer/kasir).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Map',
              text: 'Pasangan Key → Value seperti kontak HP — pencarian cepat lewat kunci tanpa menebak indeks.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.economyCentralTendency) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.bar_chart_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Ukuran pemusatan data membantu membaca inti data tunggal maupun berkelompok secara akurat:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Mean',
              text: 'Rata-rata hitung (jumlah semua data ÷ banyak data); sensitif terhadap nilai ekstrem (outlier).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Median',
              text: 'Nilai tengah setelah data diurutkan — paling jujur saat ada outlier (genap: rata-rata 2 tengah).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Modus',
              text: 'Nilai yang paling sering muncul untuk melihat tren terpopuler dalam kumpulan data.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Berkelompok',
              text: 'Mean pakai titik tengah kelas, Median di kelas ½n, dan Modus di kelas frekuensi tertinggi.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.artTypography) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.text_fields_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Tipografi dan hierarki visual memandu mata pembaca menangkap pesan penting dalam hitungan detik:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: '3 Keluarga Font',
              text: 'Serif (klasik/formal), Sans-Serif (modern/layar HP), dan Display/Script (judul & logo saja).',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: '3 Hierarki',
              text: 'Susun prioritas baca: Judul Utama (besar & tebal) → Subjudul (sedang) → Teks Isi (ringan).',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Kontras & Ruang',
              text: 'Perkuat fokus dengan kontras ukuran, ketebalan, warna, serta whitespace agar teks lega.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Maks. 2 Font',
              text: 'Padukan maksimal 2 jenis font (judul tegas + isi Sans-Serif bersih) agar desain tetap rapi.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
          ],
        ),
      );
    }

    if (config.id == _VideoLessonId.historyNationalMovement) {
      return ScryblCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.history_edu_rounded,
                  size: 18,
                  color: ScryblColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  ScryblStrings.t('Ringkasan Materi'),
                  style: ScryblTypography.display(15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Era Pergerakan Nasional menandai perubahan perjuangan dari perlawanan kedaerahan menuju gerakan modern lintas suku:',
              style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
            ),
            const SizedBox(height: 8),
            const _ConditionRow(
              badge: 'Budi Utomo 1908',
              text: 'Berdiri 20 Mei 1908 (dr. Soetomo & mahasiswa STOVIA) — tonggak Hari Kebangkitan Nasional.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Sarekat Islam',
              text: 'Dipimpin H.O.S. Tjokroaminoto — menghimpun massa rakyat membela ekonomi & keadilan.',
              bg: ScryblColors.successBg,
              fg: ScryblColors.successInk,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Indische Partij',
              text: 'Didirikan 1912 oleh Tiga Serangkai — partai politik pertama yang tegas menuntut kemerdekaan.',
              bg: ScryblColors.primarySoft,
              fg: ScryblColors.primary,
            ),
            const SizedBox(height: 6),
            const _ConditionRow(
              badge: 'Sumpah Pemuda',
              text: '28 Oktober 1928 — ikrar satu tanah air, satu bangsa, dan satu bahasa persatuan: Indonesia.',
              bg: ScryblColors.dangerBg,
              fg: ScryblColors.danger,
            ),
          ],
        ),
      );
    }

    return ScryblCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                size: 18,
                color: ScryblColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                ScryblStrings.t('Ringkasan Materi'),
                style: ScryblTypography.display(15.5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Fungsi kuadrat memiliki grafik berbentuk parabola (melengkung ke atas jika a > 0, ke bawah jika a < 0). Bentuk umumnya:',
            style: ScryblTypography.body(12.8, color: ScryblColors.inkSecondary),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: ScryblColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ScryblColors.primaryBorder),
            ),
            child: Column(
              children: [
                Text(
                  'f(x) = ax² + bx + c   (syarat: a ≠ 0)',
                  textAlign: TextAlign.center,
                  style: ScryblTypography.display(
                    13.5,
                    color: ScryblColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Jika a = 0, suku x² hilang sehingga menjadi garis lurus.',
                  textAlign: TextAlign.center,
                  style: ScryblTypography.body(
                    11.5,
                    color: ScryblColors.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Rumus Diskriminan',
            style: ScryblTypography.body(
              13,
              weight: FontWeight.w800,
              color: ScryblColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'D = b² − 4ac menunjukkan jumlah akar real atau berapa kali parabola bertemu sumbu-x:',
            style: ScryblTypography.body(12.5, color: ScryblColors.inkSecondary),
          ),
          const SizedBox(height: 8),
          const _ConditionRow(
            badge: 'D > 0',
            text: '2 akar real berbeda — memotong sumbu-x di 2 titik.',
            bg: ScryblColors.successBg,
            fg: ScryblColors.successInk,
          ),
          const SizedBox(height: 6),
          const _ConditionRow(
            badge: 'D = 0',
            text: 'Akar kembar — menyinggung sumbu-x di 1 titik.',
            bg: ScryblColors.primarySoft,
            fg: ScryblColors.primary,
          ),
          const SizedBox(height: 6),
          const _ConditionRow(
            badge: 'D < 0',
            text: 'Tidak ada akar real — tidak menyentuh sumbu-x.',
            bg: ScryblColors.dangerBg,
            fg: ScryblColors.danger,
          ),
          const SizedBox(height: 12),
          Text(
            'Contoh Cepat & Tips',
            style: ScryblTypography.body(
              13,
              weight: FontWeight.w800,
              color: ScryblColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ScryblColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'f(x) = 2x² − 3x − 2  →  a = 2, b = −3, c = −2',
                  style: ScryblTypography.body(
                    12.2,
                    weight: FontWeight.w700,
                    color: ScryblColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'D = (−3)² − 4(2)(−2) = 9 + 16 = 25 > 0',
                  style: ScryblTypography.body(
                    12.2,
                    weight: FontWeight.w700,
                    color: ScryblColors.successInk,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Artinya ada 2 titik potong sumbu-x, yaitu x = −½ dan x = 2.',
                  style: ScryblTypography.body(
                    12,
                    color: ScryblColors.inkSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Tips wajib: bilangan negatif yang dikuadratkan harus pakai tanda kurung — benar (−3)² = 9, bukan −3² = −9.',
                  style: ScryblTypography.body(
                    11.8,
                    weight: FontWeight.w600,
                    color: ScryblColors.danger,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerSurface(
    _VideoAssetConfig? config,
    VideoPlayerController? c,
  ) {
    if (config == null) {
      return Container(
        height: 210,
        decoration: BoxDecoration(
          color: ScryblColors.ink,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.play_arrow_rounded,
                size: 32,
                color: ScryblColors.primary,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Video untuk materi ini segera hadir',
              style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
            ),
          ],
        ),
      );
    }

    if (_hasError) {
      return Container(
        height: 210,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: ScryblColors.ink,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Color(0xFFFCA5A5),
              size: 36,
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage ?? 'Video tidak dapat diputar.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 12.5),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => _initPlayer(config.assetPath),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    if (_isInitializing || c == null || !c.value.isInitialized) {
      return Container(
        height: 210,
        decoration: BoxDecoration(
          color: ScryblColors.ink,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.8,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Menyiapkan video pembelajaran...',
              style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
            ),
          ],
        ),
      );
    }

    final aspect = c.value.aspectRatio > 0 ? c.value.aspectRatio : (16 / 9);
    final duration = c.value.duration;
    final position = c.value.position;
    final maxMs =
        duration.inMilliseconds > 0 ? duration.inMilliseconds.toDouble() : 1.0;
    final currentMs = _isDragging
        ? _dragValueMs.clamp(0.0, maxMs)
        : position.inMilliseconds.toDouble().clamp(0.0, maxMs);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        color: Colors.black,
        child: AspectRatio(
          aspectRatio: aspect,
          child: Stack(
            fit: StackFit.expand,
            children: [
              VideoPlayer(c),
              // Area tap penuh + double-tap kiri/kanan untuk lompat -10s/+10s
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, constraints) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _toggleControls,
                    onDoubleTapDown: (details) {
                      final isLeft = details.localPosition.dx < constraints.maxWidth / 2;
                      _seekBy(Duration(seconds: isLeft ? -10 : 10));
                    },
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
              if (_skipIndicator != null)
                Center(
                  child: IgnorePointer(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        _skipIndicator!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              if (c.value.isBuffering)
                const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.8,
                    color: Colors.white,
                  ),
                ),
              // Overlay kontrol penuh selebar & setinggi video (anti overflow!)
              Positioned.fill(
                child: IgnorePointer(
                  ignoring: !_showControls,
                  child: AnimatedOpacity(
                    opacity: _showControls ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 180),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x33000000),
                            Color(0x14000000),
                            Color(0xC2000000),
                          ],
                          stops: [0.0, 0.45, 1.0],
                        ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Ketuk area kosong pada overlay untuk sembunyikan kontrol
                          Positioned.fill(
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: _toggleControls,
                              child: const SizedBox.expand(),
                            ),
                          ),
                          // Kontrol tengah: -10 dtk | Play/Pause | +10 dtk
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Material(
                                  color: Colors.black38,
                                  shape: const CircleBorder(),
                                  child: IconButton(
                                    tooltip: 'Mundur 10 detik',
                                    onPressed: () =>
                                        _seekBy(const Duration(seconds: -10)),
                                    icon: const Icon(
                                      Icons.replay_10_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Material(
                                  color: Colors.white.withValues(alpha: 0.94),
                                  shape: const CircleBorder(),
                                  elevation: 3,
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: _togglePlayPause,
                                    child: SizedBox(
                                      width: 54,
                                      height: 54,
                                      child: Icon(
                                        c.value.isPlaying
                                            ? Icons.pause_rounded
                                            : Icons.play_arrow_rounded,
                                        color: ScryblColors.primary,
                                        size: 34,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Material(
                                  color: Colors.black38,
                                  shape: const CircleBorder(),
                                  child: IconButton(
                                    tooltip: 'Maju 10 detik',
                                    onPressed: () =>
                                        _seekBy(const Duration(seconds: 10)),
                                    icon: const Icon(
                                      Icons.forward_10_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Bar bawah: slider + waktu + mute + fullscreen
                          Positioned(
                            left: 8,
                            right: 8,
                            bottom: 2,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 3,
                                    thumbShape: const RoundSliderThumbShape(
                                      enabledThumbRadius: 6,
                                    ),
                                    overlayShape: const RoundSliderOverlayShape(
                                      overlayRadius: 11,
                                    ),
                                    activeTrackColor: ScryblColors.primary,
                                    inactiveTrackColor:
                                        Colors.white.withValues(alpha: 0.35),
                                    thumbColor: Colors.white,
                                  ),
                                  child: SizedBox(
                                    height: 22,
                                    child: Slider(
                                      value: currentMs,
                                      min: 0.0,
                                      max: maxMs,
                                      onChangeStart: (v) {
                                        _hideControlsTimer?.cancel();
                                        setState(() {
                                          _isDragging = true;
                                          _dragValueMs = v;
                                        });
                                      },
                                      onChanged: (v) {
                                        setState(() => _dragValueMs = v);
                                      },
                                      onChangeEnd: (v) async {
                                        await c.seekTo(
                                          Duration(milliseconds: v.round()),
                                        );
                                        if (!mounted) return;
                                        setState(() => _isDragging = false);
                                        _scheduleHideControls();
                                      },
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${_formatDuration(_isDragging ? Duration(milliseconds: currentMs.round()) : position)} / ${_formatDuration(duration)}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const Spacer(),
                                      InkWell(
                                        onTap: _cyclePlaybackSpeed,
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.18),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            _formatSpeed(_playbackSpeed),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        padding: const EdgeInsets.all(4),
                                        constraints: const BoxConstraints(),
                                        tooltip: _isMuted
                                            ? 'Nyalakan suara'
                                            : 'Bisukan',
                                        onPressed: _toggleMute,
                                        icon: Icon(
                                          _isMuted
                                              ? Icons.volume_off_rounded
                                              : Icons.volume_up_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        padding: const EdgeInsets.all(4),
                                        constraints: const BoxConstraints(),
                                        tooltip: 'Layar penuh',
                                        onPressed: _openFullscreen,
                                        icon: const Icon(
                                          Icons.fullscreen_rounded,
                                          color: Colors.white,
                                          size: 22,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 2),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConditionRow extends StatelessWidget {
  const _ConditionRow({
    required this.badge,
    required this.text,
    required this.bg,
    required this.fg,
  });

  final String badge;
  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 58,
          padding: const EdgeInsets.symmetric(vertical: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            badge,
            style: ScryblTypography.body(11, weight: FontWeight.w800, color: fg),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              text,
              style: ScryblTypography.body(
                12.2,
                color: ScryblColors.inkSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FullscreenVideoPage extends StatefulWidget {
  const _FullscreenVideoPage({
    required this.controller,
    required this.isMuted,
    required this.playbackSpeed,
    required this.onMuteChanged,
    required this.onSpeedChanged,
  });

  final VideoPlayerController controller;
  final bool isMuted;
  final double playbackSpeed;
  final ValueChanged<bool> onMuteChanged;
  final ValueChanged<double> onSpeedChanged;

  @override
  State<_FullscreenVideoPage> createState() => _FullscreenVideoPageState();
}

class _FullscreenVideoPageState extends State<_FullscreenVideoPage> {
  static const List<double> _speedOptions = [0.75, 1.0, 1.25, 1.5];

  bool _showControls = true;
  bool _isDragging = false;
  late bool _isMuted;
  late double _playbackSpeed;
  double _dragValueMs = 0;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _isMuted = widget.isMuted;
    _playbackSpeed = widget.playbackSpeed;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    widget.controller.addListener(_tick);
    _scheduleHide();
  }

  Future<void> _cycleSpeed() async {
    final idx = _speedOptions.indexOf(_playbackSpeed);
    final nextSpeed = _speedOptions[(idx + 1) % _speedOptions.length];
    _playbackSpeed = nextSpeed;
    widget.onSpeedChanged(_playbackSpeed);
    await widget.controller.setPlaybackSpeed(_playbackSpeed);
    if (mounted) setState(() {});
    _scheduleHide();
  }

  String _formatSpeed(double speed) {
    if (speed == 1.0) return '1x';
    if (speed == 1.5) return '1.5x';
    return '${speed}x';
  }

  void _tick() {
    if (mounted && !_isDragging) setState(() {});
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    if (!widget.controller.value.isPlaying) return;
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && !_isDragging && widget.controller.value.isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    widget.controller.removeListener(_tick);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final duration = c.value.duration;
    final position = c.value.position;
    final maxMs =
        duration.inMilliseconds > 0 ? duration.inMilliseconds.toDouble() : 1.0;
    final currentMs = _isDragging
        ? _dragValueMs.clamp(0.0, maxMs)
        : position.inMilliseconds.toDouble().clamp(0.0, maxMs);
    final aspect = c.value.aspectRatio > 0 ? c.value.aspectRatio : (16 / 9);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: AspectRatio(
              aspectRatio: aspect,
              child: VideoPlayer(c),
            ),
          ),
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) => GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  setState(() => _showControls = !_showControls);
                  if (_showControls) _scheduleHide();
                },
                onDoubleTapDown: (details) async {
                  final isLeft = details.localPosition.dx < constraints.maxWidth / 2;
                  final target = position + Duration(seconds: isLeft ? -10 : 10);
                  final clamped = target < Duration.zero
                      ? Duration.zero
                      : (target > duration ? duration : target);
                  await c.seekTo(clamped);
                  _scheduleHide();
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
          if (c.value.isBuffering)
            const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !_showControls,
              child: AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 180),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.35),
                  child: SafeArea(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned.fill(
                          child: GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              setState(() => _showControls = !_showControls);
                              if (_showControls) _scheduleHide();
                            },
                            child: const SizedBox.expand(),
                          ),
                        ),
                        Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () async {
                                  final target =
                                      position - const Duration(seconds: 10);
                                  await c.seekTo(
                                    target < Duration.zero
                                        ? Duration.zero
                                        : target,
                                  );
                                  _scheduleHide();
                                },
                                icon: const Icon(
                                  Icons.replay_10_rounded,
                                  color: Colors.white,
                                  size: 36,
                                ),
                              ),
                              const SizedBox(width: 24),
                              IconButton(
                                iconSize: 58,
                                onPressed: () async {
                                  if (c.value.isPlaying) {
                                    await c.pause();
                                    _hideTimer?.cancel();
                                    if (mounted) {
                                      setState(() => _showControls = true);
                                    }
                                  } else {
                                    if (duration > Duration.zero &&
                                        position >= duration) {
                                      await c.seekTo(Duration.zero);
                                    }
                                    await c.setVolume(_isMuted ? 0.0 : 1.0);
                                    await c.setPlaybackSpeed(_playbackSpeed);
                                    await c.play();
                                    _scheduleHide();
                                  }
                                },
                                icon: Icon(
                                  c.value.isPlaying
                                      ? Icons.pause_circle_filled_rounded
                                      : Icons.play_circle_filled_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 24),
                              IconButton(
                                onPressed: () async {
                                  final target =
                                      position + const Duration(seconds: 10);
                                  await c.seekTo(
                                    target > duration ? duration : target,
                                  );
                                  _scheduleHide();
                                },
                                icon: const Icon(
                                  Icons.forward_10_rounded,
                                  color: Colors.white,
                                  size: 36,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 12,
                          child: Row(
                            children: [
                              Text(
                                _formatDuration(
                                  _isDragging
                                      ? Duration(milliseconds: currentMs.round())
                                      : position,
                                ),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              Expanded(
                                child: Slider(
                                  value: currentMs,
                                  min: 0.0,
                                  max: maxMs,
                                  activeColor: ScryblColors.primary,
                                  inactiveColor: Colors.white38,
                                  onChangeStart: (v) {
                                    _hideTimer?.cancel();
                                    setState(() {
                                      _isDragging = true;
                                      _dragValueMs = v;
                                    });
                                  },
                                  onChanged: (v) =>
                                      setState(() => _dragValueMs = v),
                                  onChangeEnd: (v) async {
                                    await c.seekTo(
                                      Duration(milliseconds: v.round()),
                                    );
                                    if (!mounted) return;
                                    setState(() => _isDragging = false);
                                    _scheduleHide();
                                  },
                                ),
                              ),
                              Text(
                                _formatDuration(duration),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: _cycleSpeed,
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    _formatSpeed(_playbackSpeed),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              IconButton(
                                tooltip:
                                    _isMuted ? 'Nyalakan suara' : 'Bisukan',
                                onPressed: () async {
                                  _isMuted = !_isMuted;
                                  widget.onMuteChanged(_isMuted);
                                  await c.setVolume(_isMuted ? 0.0 : 1.0);
                                  if (mounted) setState(() {});
                                  _scheduleHide();
                                },
                                icon: Icon(
                                  _isMuted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Keluar layar penuh',
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(
                                  Icons.fullscreen_exit_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
