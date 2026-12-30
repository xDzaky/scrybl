import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class _VideoAssetConfig {
  const _VideoAssetConfig({
    required this.assetPath,
    required this.description,
  });

  final String assetPath;
  final String description;
}

const _kMathQuadratConfig = _VideoAssetConfig(
  assetPath: 'assets/video/Vidio_Matematika.mp4',
  description:
      'Penjelasan visual fungsi kuadrat, syarat a ≠ 0, rumus diskriminan D = b² − 4ac, tiga kondisi grafik, contoh soal, dan tips tanda kurung.',
);

_VideoAssetConfig? _resolveVideoConfig(String subject, String title) {
  final normalizedSubject = subject.toLowerCase();
  final normalizedTitle = title.toLowerCase();
  if (normalizedSubject.contains('matematika') ||
      normalizedTitle.contains('fungsi kuadrat')) {
    return _kMathQuadratConfig;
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

  bool _showControls = true;
  bool _isMuted = false;
  bool _isDragging = false;
  double _dragValueMs = 0;
  Timer? _hideControlsTimer;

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
    _scheduleHideControls();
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
          onMuteChanged: (muted) => _isMuted = muted,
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
              _buildSummaryNotesCard(config != null),
              const SizedBox(height: 18),
              ScryblPrimaryButton(
                label: _nodeIndex == null
                    ? 'Selesai Menonton →'
                    : (isAlreadyMastered
                        ? 'Video Sudah Tuntas ✓'
                        : 'Selesaikan Video (+50 XP)'),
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

  Widget _buildSummaryNotesCard(bool isMathQuadrat) {
    if (!isMathQuadrat) {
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
                'Ringkasan Materi',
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
              // Area tap penuh untuk tampilkan/sembunyikan kontrol
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _toggleControls,
                  child: const SizedBox.expand(),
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
                          // Kontrol tengah: -5 dtk | Play/Pause | +5 dtk
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Material(
                                  color: Colors.black38,
                                  shape: const CircleBorder(),
                                  child: IconButton(
                                    tooltip: 'Mundur 5 detik',
                                    onPressed: () =>
                                        _seekBy(const Duration(seconds: -5)),
                                    icon: const Icon(
                                      Icons.replay_5_rounded,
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
                                    tooltip: 'Maju 5 detik',
                                    onPressed: () =>
                                        _seekBy(const Duration(seconds: 5)),
                                    icon: const Icon(
                                      Icons.forward_5_rounded,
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
    required this.onMuteChanged,
  });

  final VideoPlayerController controller;
  final bool isMuted;
  final ValueChanged<bool> onMuteChanged;

  @override
  State<_FullscreenVideoPage> createState() => _FullscreenVideoPageState();
}

class _FullscreenVideoPageState extends State<_FullscreenVideoPage> {
  bool _showControls = true;
  bool _isDragging = false;
  late bool _isMuted;
  double _dragValueMs = 0;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _isMuted = widget.isMuted;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    widget.controller.addListener(_tick);
    _scheduleHide();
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
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() => _showControls = !_showControls);
                if (_showControls) _scheduleHide();
              },
              child: const SizedBox.expand(),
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
                                      position - const Duration(seconds: 5);
                                  await c.seekTo(
                                    target < Duration.zero
                                        ? Duration.zero
                                        : target,
                                  );
                                  _scheduleHide();
                                },
                                icon: const Icon(
                                  Icons.replay_5_rounded,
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
                                      position + const Duration(seconds: 5);
                                  await c.seekTo(
                                    target > duration ? duration : target,
                                  );
                                  _scheduleHide();
                                },
                                icon: const Icon(
                                  Icons.forward_5_rounded,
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
