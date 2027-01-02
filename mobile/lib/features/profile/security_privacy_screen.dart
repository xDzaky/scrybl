import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/auth_repository.dart';
import '../../core/data/scrybl_api_client.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class SecurityPrivacyScreen extends StatelessWidget {
  const SecurityPrivacyScreen({super.key});

  Future<void> _toggle2fa(BuildContext context, ScryblAppState state, bool enable) async {
    if (!enable) {
      state.setTwoFactor(false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Autentikasi 2 Langkah (2FA) dinonaktifkan.')),
      );
      return;
    }

    if (state.isAuthenticated) {
      try {
        await AuthRepository.instance.sendOtp(email: state.email, purpose: 'two_factor');
      } on ScryblApiException catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
        return;
      }
    }
    if (!context.mounted) return;

    final verified = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TwoFactorOtpDialog(
        email: state.email,
        isAuthenticated: state.isAuthenticated,
        onResendSuccess: () {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Kode OTP baru dikirim ke ${state.email}.')),
            );
          }
        },
      ),
    );

    if (verified == true) {
      state.setTwoFactor(true);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('2FA Email aktif! Login berikutnya akan meminta kode ke ${state.email}.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final score = state.securityScore;
        final isStrong = score >= 80;

        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Keamanan & Privasi'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              // Security Score Hero Banner
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isStrong
                        ? const [Color(0xFF059669), Color(0xFF10B981)]
                        : const [ScryblColors.primary, ScryblColors.indigo],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: (isStrong ? const Color(0xFF059669) : ScryblColors.primary)
                          .withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: score / 100,
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                            backgroundColor: Colors.white.withValues(alpha: 0.25),
                            valueColor: const AlwaysStoppedAnimation(Colors.white),
                          ),
                          Text(
                            '$score%',
                            style: ScryblTypography.body(13, weight: FontWeight.w800, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isStrong ? 'Akun Sangat Aman' : 'Keamanan Dapat Ditingkatkan',
                            style: ScryblTypography.display(15.5, color: Colors.white),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            state.twoFactor
                                ? '2FA Gmail aktif untuk login perangkat baru.'
                                : 'Aktifkan 2FA Gmail untuk proteksi ekstra.',
                            style: ScryblTypography.body(12, color: Colors.white.withValues(alpha: 0.9)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _GroupHeader('Keamanan Akun'),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Autentikasi 2 Langkah (2FA Gmail)',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Minta kode OTP Gmail saat login perangkat baru.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.twoFactor,
                      onChanged: (v) => _toggle2fa(context, state, v),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Peringatan Login Baru',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Notifikasi instan jika akun diakses di perangkat lain.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.loginAlerts,
                      onChanged: state.setLoginAlerts,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const _GroupHeader('Privasi Belajar'),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Tampil di Papan Peringkat Liga',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Jika dimatikan, namamu disamarkan jadi Privat.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.showOnLeaderboard,
                      onChanged: state.setShowOnLeaderboard,
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Bagikan Progres ke Study Buddy',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Izinkan teman melihat streak & skor kuis.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.shareProgress,
                      onChanged: state.setShareProgress,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _GroupHeader('Perangkat Aktif (${state.activeSessions.length})'),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Column(
                  children: List.generate(state.activeSessions.length, (i) {
                    final s = state.activeSessions[i];
                    return Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: s.isCurrent ? ScryblColors.primarySoft : const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              s.isCurrent ? Icons.phone_android_rounded : Icons.laptop_rounded,
                              size: 20,
                              color: s.isCurrent ? ScryblColors.primary : ScryblColors.inkSecondary,
                            ),
                          ),
                          title: Text(s.deviceName,
                              style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
                          subtitle: Text('${s.location} • ${s.lastActive}',
                              style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                          trailing: s.isCurrent
                              ? const ScryblPill(
                                  label: 'Aktif',
                                  background: ScryblColors.successBg,
                                  foreground: ScryblColors.successInk,
                                )
                              : TextButton(
                                  onPressed: () {
                                    state.removeSession(s.id);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Sesi "${s.deviceName}" berhasil dikeluarkan.')),
                                    );
                                  },
                                  child: const Text('Keluarkan', style: TextStyle(color: ScryblColors.danger)),
                                ),
                        ),
                        if (i != state.activeSessions.length - 1)
                          const Divider(height: 1, color: ScryblColors.border),
                      ],
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Kata Sandi Akun', style: ScryblTypography.display(14.5)),
                    const SizedBox(height: 4),
                    Text(
                      'Gunakan alur reset OTP Gmail untuk memperbarui kata sandi.',
                      style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                    ),
                    const SizedBox(height: 12),
                    ScryblPrimaryButton(
                      label: 'Ubah / Reset Kata Sandi',
                      outlined: true,
                      onPressed: () => Navigator.pushNamed(context, ScryblRoutes.forgotPassword),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        text.toUpperCase(),
        style: ScryblTypography.body(11, weight: FontWeight.w800, color: ScryblColors.inkMuted),
      ),
    );
  }
}

class _TwoFactorOtpDialog extends StatefulWidget {
  const _TwoFactorOtpDialog({
    required this.email,
    required this.isAuthenticated,
    required this.onResendSuccess,
  });

  final String email;
  final bool isAuthenticated;
  final VoidCallback onResendSuccess;

  @override
  State<_TwoFactorOtpDialog> createState() => _TwoFactorOtpDialogState();
}

class _TwoFactorOtpDialogState extends State<_TwoFactorOtpDialog> {
  final _otpCtrl = TextEditingController();
  bool _isVerifying = false;
  bool _isResending = false;
  String? _errorText;

  @override
  void dispose() {
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _resend() async {
    setState(() {
      _isResending = true;
      _errorText = null;
    });
    try {
      await AuthRepository.instance.sendOtp(
        email: widget.email,
        purpose: 'two_factor',
      );
      if (!mounted) return;
      widget.onResendSuccess();
    } on ScryblApiException catch (e) {
      if (!mounted) return;
      setState(() => _errorText = e.message);
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  Future<void> _verify() async {
    final code = _otpCtrl.text.trim();
    if (!widget.isAuthenticated) {
      if (code.length == 6) {
        FocusManager.instance.primaryFocus?.unfocus();
        Navigator.pop(context, true);
      } else {
        setState(() => _errorText = 'Masukkan 6 digit kode OTP.');
      }
      return;
    }
    if (code.length != 6) {
      setState(() => _errorText = 'Masukkan 6 digit kode OTP.');
      return;
    }
    setState(() {
      _isVerifying = true;
      _errorText = null;
    });
    var popped = false;
    try {
      final ok = await AuthRepository.instance.verifyOtp(
        email: widget.email,
        otp: code,
        purpose: 'two_factor',
      );
      if (!mounted) return;
      if (ok) {
        FocusManager.instance.primaryFocus?.unfocus();
        popped = true;
        Navigator.pop(context, true);
      } else {
        setState(() => _errorText = 'Kode OTP tidak valid.');
      }
    } on ScryblApiException catch (e) {
      if (!mounted) return;
      setState(() => _errorText = e.message);
    } finally {
      if (mounted && !popped) setState(() => _isVerifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          const Icon(Icons.mark_email_read_rounded, color: ScryblColors.primary),
          const SizedBox(width: 8),
          Expanded(child: Text('Aktifkan 2FA via Email', style: ScryblTypography.display(16))),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isAuthenticated
                ? 'Kami telah mengirim 6 digit kode OTP ke ${widget.email} (cek kotak masuk atau spam).'
                : 'Mode demo: login dengan akun asli untuk menerima kode OTP 6 digit via email (${widget.email}).',
            style: ScryblTypography.body(12.5, color: ScryblColors.inkSecondary),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _otpCtrl,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: ScryblTypography.display(20).copyWith(letterSpacing: 6),
            decoration: InputDecoration(
              counterText: '',
              hintText: '000000',
              errorText: _errorText,
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          if (widget.isAuthenticated)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _isResending ? null : _resend,
                child: Text(_isResending ? 'Mengirim...' : 'Kirim ulang OTP'),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isVerifying
              ? null
              : () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Navigator.pop(context, false);
                },
          child: const Text('Batal'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ScryblColors.primary,
            foregroundColor: Colors.white,
          ),
          onPressed: _isVerifying ? null : _verify,
          child: Text(_isVerifying ? 'Memverifikasi...' : 'Aktifkan 2FA'),
        ),
      ],
    );
  }
}
