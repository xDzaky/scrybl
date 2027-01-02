import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';

import '../../core/data/auth_repository.dart';
import '../../core/data/scrybl_api_client.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  bool _obscure = true;
  bool _isSubmitting = false;
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;
    final state = ScryblAppState.instance;
    final email = _emailCtrl.text.trim().toLowerCase();
    final password = _passCtrl.text;
    final displayName = _nameCtrl.text.trim();

    if (!_isLogin && displayName.isEmpty) {
      _showSnack('Nama lengkap wajib diisi.');
      return;
    }
    if (email.isEmpty || !email.contains('@')) {
      _showSnack('Masukkan alamat email yang valid.');
      return;
    }
    if (password.length < 6) {
      _showSnack('Kata sandi minimal 6 karakter.');
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final session = _isLogin
          ? await AuthRepository.instance.login(
              email: email,
              password: password,
            )
          : await AuthRepository.instance.register(
              email: email,
              password: password,
              displayName: displayName,
            );

      state.resetForAuthenticatedSession();
      state.applyAuthUser(session.user);
      await state.syncFromBackend();
      state.setMainTabIndex(0);
      if (!mounted) return;

      if (_isLogin && state.twoFactor) {
        try {
          await AuthRepository.instance.sendOtp(email: email, purpose: 'two_factor');
        } on ScryblApiException catch (e) {
          await ScryblApiClient.instance.setToken(null);
          state.resetDemo();
          if (!mounted) return;
          _showSnack(e.message);
          return;
        }
        if (!mounted) return;
        final verified = await _showEmailOtpDialog(
          targetEmail: email,
          purpose: 'two_factor',
          title: 'Verifikasi 2FA Email',
          description: 'Masukkan 6 digit kode OTP yang dikirim ke $email untuk masuk.',
        );
        if (!verified) {
          await ScryblApiClient.instance.setToken(null);
          state.resetDemo();
          return;
        }
        if (!mounted) return;
      }

      if (!_isLogin) {
        try {
          await AuthRepository.instance.sendOtp(email: email, purpose: 'email_verify');
          if (!mounted) return;
          final verified = await _showEmailOtpDialog(
            targetEmail: email,
            purpose: 'email_verify',
            title: 'Verifikasi Email',
            description: 'Akun berhasil dibuat! Masukkan 6 digit kode OTP dari $email (cek kotak masuk atau spam).',
            allowSkip: true,
          );
          if (!mounted) return;
          if (verified) {
            _showSnack('Email berhasil diverifikasi.');
          }
        } on ScryblApiException catch (e) {
          if (!mounted) return;
          _showSnack('Akun dibuat, namun gagal mengirim OTP: ${e.message}');
        }
      }

      if (_isLogin) {
        Navigator.pushReplacementNamed(context, ScryblRoutes.home);
      } else {
        Navigator.pushReplacementNamed(context, ScryblRoutes.language);
      }
    } on ScryblApiException catch (e) {
      if (!mounted) return;
      _showSnack(e.message);
    } catch (_) {
      if (!mounted) return;
      _showSnack('Terjadi kendala saat menghubungi server. Coba lagi sebentar.');
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<bool> _showEmailOtpDialog({
    required String targetEmail,
    required String purpose,
    required String title,
    required String description,
    bool allowSkip = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _EmailOtpDialog(
        targetEmail: targetEmail,
        purpose: purpose,
        title: title,
        description: description,
        allowSkip: allowSkip,
        onResendSuccess: () {
          if (mounted) {
            _showSnack('Kode OTP baru dikirim ke $targetEmail.');
          }
        },
      ),
    );
    return result == true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: Stack(
        children: [
          Positioned(
            top: -110,
            left: -70,
            right: -70,
            child: Container(
              height: 290,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.2),
                  radius: 0.9,
                  colors: [
                    const Color(0xFFDBEAFE).withValues(alpha: 0.85),
                    const Color(0xFFEEF2FF).withValues(alpha: 0.45),
                    const Color(0xFFF6F8FC).withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 28),
              children: [
                Center(
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Color(0xFFF6F8FC),
                      BlendMode.darken,
                    ),
                    child: Image.asset(
                      'assets/images/logo_scrybl.jpeg',
                      height: 76,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Text(
                        'scrybl',
                        style: ScryblTypography.display(32, color: ScryblColors.primary),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.16),
                        end: Offset.zero,
                      ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
                      child: child,
                    ),
                  ),
                  child: Column(
                    key: ValueKey(_isLogin),
                    children: [
                      Text(
                        _isLogin
                            ? ScryblStrings.tr('Selamat Datang Kembali', 'Welcome Back')
                            : ScryblStrings.tr('Buat Akun Scrybl', 'Create Scrybl Account'),
                        textAlign: TextAlign.center,
                        style: ScryblTypography.display(25, weight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _isLogin
                            ? ScryblStrings.tr(
                                'Lanjutkan progres belajar dan jaga streak harianmu.',
                                'Continue your progress and keep your daily streak alive.',
                              )
                            : ScryblStrings.tr(
                                'Mulai belajar lebih terarah ditemani mentor teks Dazi.',
                                'Start learning with focus alongside your text mentor Dazi.',
                              ),
                        textAlign: TextAlign.center,
                        style: ScryblTypography.body(13.5, color: ScryblColors.inkMuted, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Sliding thumb switcher halus (AnimatedAlign)
                Container(
                  height: 48,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EDF6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Stack(
                    children: [
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        alignment: _isLogin ? Alignment.centerLeft : Alignment.centerRight,
                        child: FractionallySizedBox(
                          widthFactor: 0.5,
                          heightFactor: 1.0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(11),
                              boxShadow: [
                                BoxShadow(
                                  color: ScryblColors.primary.withValues(alpha: 0.12),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => _isLogin = true),
                              child: Center(
                                child: AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 220),
                                  style: ScryblTypography.body(
                                    13.5,
                                    weight: FontWeight.w700,
                                    color: _isLogin ? ScryblColors.primary : ScryblColors.inkMuted,
                                  ),
                                  child: Text(ScryblStrings.t('Masuk')),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => _isLogin = false),
                              child: Center(
                                child: AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 220),
                                  style: ScryblTypography.body(
                                    13.5,
                                    weight: FontWeight.w700,
                                    color: !_isLogin ? ScryblColors.primary : ScryblColors.inkMuted,
                                  ),
                                  child: Text(ScryblStrings.t('Daftar')),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Kartu form dengan animasi ukuran & fade halus
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.ink.withValues(alpha: 0.05),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!_isLogin) ...[
                          const _FieldLabel('Nama Lengkap'),
                          const SizedBox(height: 6),
                          _PremiumTextField(
                            controller: _nameCtrl,
                            hint: 'Contoh: Nama Lengkapmu',
                            icon: Icons.person_outline_rounded,
                          ),
                          const SizedBox(height: 14),
                        ],
                        const _FieldLabel('Email'),
                        const SizedBox(height: 6),
                        _PremiumTextField(
                          controller: _emailCtrl,
                          hint: 'nama@email.com',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const _FieldLabel('Kata Sandi'),
                            if (_isLogin)
                              GestureDetector(
                                onTap: () => Navigator.pushNamed(context, ScryblRoutes.forgotPassword),
                                child: Text(
                                  'Lupa sandi?',
                                  style: ScryblTypography.body(
                                    12,
                                    weight: FontWeight.w700,
                                    color: ScryblColors.primary,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        _PremiumTextField(
                          controller: _passCtrl,
                          hint: 'Minimal 6 karakter',
                          icon: Icons.lock_outline_rounded,
                          obscureText: _obscure,
                          suffix: IconButton(
                            icon: Icon(
                              _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              size: 20,
                              color: ScryblColors.inkMuted,
                            ),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [ScryblColors.primary, ScryblColors.indigo],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: ScryblColors.primary.withValues(alpha: 0.28),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: _isSubmitting ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              disabledBackgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              disabledForegroundColor: Colors.white70,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              textStyle: ScryblTypography.body(14.5, weight: FontWeight.w700),
                            ),
                            child: _isSubmitting
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.4,
                                      color: Colors.white,
                                    ),
                                  )
                                : AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Text(
                                      _isLogin ? 'Masuk ke Scrybl' : 'Daftar & Pilih Bahasa',
                                      key: ValueKey(_isLogin),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Expanded(child: Divider(color: Color(0xFFDCE3EF))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('atau', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                    ),
                    const Expanded(child: Divider(color: Color(0xFFDCE3EF))),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScryblAppState.instance.resetDemo();
                      Navigator.pushReplacementNamed(context, ScryblRoutes.home);
                    },
                    icon: const Icon(Icons.explore_outlined, size: 18),
                    label: const Text('Lanjut sebagai Tamu (Mode Demo)'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ScryblColors.primary,
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: ScryblColors.primaryBorder),
                      padding: const EdgeInsets.symmetric(vertical: 13.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      textStyle: ScryblTypography.body(13.5, weight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: ScryblTypography.body(12.5, weight: FontWeight.w700, color: ScryblColors.ink),
    );
  }
}

class _PremiumTextField extends StatelessWidget {
  const _PremiumTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.suffix,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: ScryblTypography.body(14, weight: FontWeight.w500, color: ScryblColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: ScryblTypography.body(13.5, color: const Color(0xFF94A3B8)),
        prefixIcon: Icon(icon, size: 20, color: const Color(0xFF64748B)),
        suffixIcon: suffix,
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ScryblColors.primary, width: 1.8),
        ),
      ),
    );
  }
}

class _EmailOtpDialog extends StatefulWidget {
  const _EmailOtpDialog({
    required this.targetEmail,
    required this.purpose,
    required this.title,
    required this.description,
    required this.allowSkip,
    required this.onResendSuccess,
  });

  final String targetEmail;
  final String purpose;
  final String title;
  final String description;
  final bool allowSkip;
  final VoidCallback onResendSuccess;

  @override
  State<_EmailOtpDialog> createState() => _EmailOtpDialogState();
}

class _EmailOtpDialogState extends State<_EmailOtpDialog> {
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
        email: widget.targetEmail,
        purpose: widget.purpose,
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
        email: widget.targetEmail,
        otp: code,
        purpose: widget.purpose,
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
          Expanded(
            child: Text(widget.title, style: ScryblTypography.display(16)),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.description,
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
          const SizedBox(height: 6),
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
          child: Text(widget.allowSkip ? 'Nanti Saja' : 'Batal'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ScryblColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: _isVerifying ? null : _verify,
          child: Text(_isVerifying ? 'Memverifikasi...' : 'Verifikasi'),
        ),
      ],
    );
  }
}
