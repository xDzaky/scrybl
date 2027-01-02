import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/retention_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/services/scrybl_native_service.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  bool _isFocus = true;
  bool _muteInternalNotif = true;
  bool _running = false;
  int _secondsLeft = 25 * 60;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onFocusCompleted() {
    if (!_isFocus) return;
    ScryblAppState.instance.addXp(25);
    ScryblAppState.instance.recordStudyMinutes(25);
    unawaited(ScryblNativeService.playSound('timerDone'));
    if (ScryblAppState.instance.isAuthenticated) {
      RetentionRepository.instance
          .logFocusSession(durationMinutes: 25, breakMinutes: 5, completed: true)
          .catchError((_) => <String, dynamic>{});
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sesi fokus selesai! +25 XP ditambahkan.')),
    );
  }

  void _toggleTimer() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    if (_secondsLeft <= 0) {
      _secondsLeft = (_isFocus ? 25 : 5) * 60;
    }
    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        _timer?.cancel();
        setState(() {
          _running = false;
          _secondsLeft = (_isFocus ? 25 : 5) * 60;
        });
        _onFocusCompleted();
        return;
      }
      setState(() => _secondsLeft--);
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _secondsLeft = (_isFocus ? 25 : 5) * 60;
    });
  }

  void _switchMode(bool focus) {
    _timer?.cancel();
    setState(() {
      _isFocus = focus;
      _running = false;
      _secondsLeft = (focus ? 25 : 5) * 60;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = (_isFocus ? 25 : 5) * 60;
    final progress = 1 - (_secondsLeft / total);
    final mm = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final ss = (_secondsLeft % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: Text(ScryblStrings.t('Focus Mode'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: ScryblColors.divider,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              children: [
                _ModeChip(
                  label: ScryblStrings.t('Fokus 25m'),
                  active: _isFocus,
                  onTap: () => _switchMode(true),
                ),
                _ModeChip(
                  label: ScryblStrings.t('Istirahat 5m'),
                  active: !_isFocus,
                  onTap: () => _switchMode(false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          // Lingkaran progress besar & tebal dengan timer 42px di tengah
          Center(
            child: SizedBox(
              width: 230,
              height: 230,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const SizedBox(
                    width: 230,
                    height: 230,
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 16,
                      valueColor: AlwaysStoppedAnimation(Color(0xFFE2E8F0)),
                    ),
                  ),
                  SizedBox(
                    width: 230,
                    height: 230,
                    child: CircularProgressIndicator(
                      value: progress == 0 ? 0.02 : progress.clamp(0.0, 1.0),
                      strokeWidth: 16,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation(
                        _isFocus ? ScryblColors.primary : ScryblColors.success,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$mm:$ss',
                        style: ScryblTypography.display(42, weight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _isFocus ? ScryblStrings.t('Sesi Fokus') : ScryblStrings.t('Waktu Istirahat'),
                        style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.inkMuted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Tombol kontrol lingkaran: Reset • Play/Pause • Mute
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CircleControlButton(
                icon: Icons.refresh_rounded,
                tooltip: 'Reset timer',
                onTap: _resetTimer,
              ),
              const SizedBox(width: 22),
              GestureDetector(
                onTap: _toggleTimer,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _isFocus
                          ? const [ScryblColors.primary, ScryblColors.indigo]
                          : const [ScryblColors.success, Color(0xFF059669)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_isFocus ? ScryblColors.primary : ScryblColors.success)
                            .withValues(alpha: 0.30),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    _running ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    size: 36,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 22),
              _CircleControlButton(
                icon: _muteInternalNotif
                    ? Icons.notifications_off_outlined
                    : Icons.notifications_active_outlined,
                tooltip: 'Heningkan notifikasi',
                active: _muteInternalNotif,
                onTap: () => setState(() => _muteInternalNotif = !_muteInternalNotif),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ScryblCard(
            color: ScryblColors.hintBg,
            borderColor: ScryblColors.hintBorder,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ScryblStrings.t('Bonus Konsistensi'),
                  style: const TextStyle(fontWeight: FontWeight.w700, color: ScryblColors.hintInk),
                ),
                const ScryblPill(
                  label: '+25 XP / Sesi',
                  background: Color(0xFFE0E7FF),
                  foreground: ScryblColors.indigo,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? ScryblColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: ScryblTypography.body(
              13,
              weight: FontWeight.w700,
              color: active ? ScryblColors.ink : ScryblColors.inkMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleControlButton extends StatelessWidget {
  const _CircleControlButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: active ? ScryblColors.primarySoft : ScryblColors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: active ? ScryblColors.primaryBorder : ScryblColors.border,
            ),
          ),
          child: Icon(
            icon,
            size: 24,
            color: active ? ScryblColors.primary : ScryblColors.inkSecondary,
          ),
        ),
      ),
    );
  }
}
