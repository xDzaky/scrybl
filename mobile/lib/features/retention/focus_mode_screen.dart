import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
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

  void _toggleTimer() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft <= 0) {
        _timer?.cancel();
        setState(() => _running = false);
        return;
      }
      setState(() => _secondsLeft--);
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
      appBar: AppBar(title: const Text('Focus Mode')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: ScryblPrimaryButton(
                  label: 'Fokus 25m',
                  outlined: !_isFocus,
                  onPressed: () => _switchMode(true),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ScryblPrimaryButton(
                  label: 'Istirahat 5m',
                  outlined: _isFocus,
                  onPressed: () => _switchMode(false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Center(
            child: SizedBox(
              width: 210,
              height: 210,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    strokeWidth: 14,
                    backgroundColor: ScryblColors.divider,
                    valueColor: const AlwaysStoppedAnimation(ScryblColors.primary),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('$mm:$ss', style: ScryblTypography.display(38)),
                      Text(_isFocus ? 'Sesi Fokus' : 'Istirahat', style: ScryblTypography.body(13, color: ScryblColors.inkMuted)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          ScryblCard(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Heningkan Notifikasi', style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink)),
              subtitle: Text('Matikan alert internal selama sesi berlangsung.', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
              value: _muteInternalNotif,
              onChanged: (v) => setState(() => _muteInternalNotif = v),
            ),
          ),
          const SizedBox(height: 12),
          const ScryblCard(
            color: ScryblColors.hintBg,
            borderColor: ScryblColors.hintBorder,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Bonus Konsistensi', style: TextStyle(fontWeight: FontWeight.w700, color: ScryblColors.hintInk)),
                ScryblPill(label: '+50 XP / Sesi', background: Color(0xFFE0E7FF), foreground: ScryblColors.indigo),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ScryblPrimaryButton(
            label: _running ? 'Jeda Timer' : 'Mulai Fokus',
            onPressed: _toggleTimer,
          ),
        ],
      ),
    );
  }
}
