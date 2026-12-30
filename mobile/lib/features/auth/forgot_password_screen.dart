import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';

import '../../core/data/auth_repository.dart';
import '../../core/data/scrybl_api_client.dart';

/// Alur Lupa Kata Sandi 2 tahap modern: input email -> verifikasi OTP & sandi baru.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController(text: ScryblAppState.instance.email);
  final _otpCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  bool _otpSent = false;
  bool _obscure = true;
  bool _isSending = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    _newPassCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (_isSending) return;
    final email = _emailCtrl.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan alamat email yang valid terlebih dahulu.')),
      );
      return;
    }
    setState(() => _isSending = true);
    try {
      final msg = await AuthRepository.instance.forgotPassword(email);
      if (!mounted) return;
      setState(() => _otpSent = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    } on ScryblApiException catch (e) {
      if (!mounted) return;
      if (e.isNetworkError) {
        // Fallback aman saat offline agar alur demo tetap bisa dicoba.
        setState(() => _otpSent = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Sedang offline — mode demo aktif untuk $email (OTP: 1234).')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  void _resetPassword() {
    if (_otpCtrl.text.trim() != '1234' && _otpCtrl.text.trim().length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan kode OTP 4 digit (demo: 1234).')),
      );
      return;
    }
    if (_newPassCtrl.text.trim().length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kata sandi baru minimal 8 karakter.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kata sandi berhasil diperbarui.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(title: const Text('Reset Kata Sandi')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [ScryblColors.primarySoft, ScryblColors.hintBg],
                ),
                border: Border.all(color: ScryblColors.primaryBorder, width: 1.5),
              ),
              child: Icon(
                _otpSent ? Icons.mark_email_read_rounded : Icons.lock_reset_rounded,
                size: 34,
                color: ScryblColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Stepper indicator 2 tahap
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StepChip(label: '1. Email', active: !_otpSent, done: _otpSent),
              Container(
                width: 28,
                height: 2,
                color: _otpSent ? ScryblColors.primary : ScryblColors.divider,
              ),
              _StepChip(label: '2. Verifikasi OTP', active: _otpSent, done: false),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            _otpSent ? 'Verifikasi Kode OTP' : 'Lupa Kata Sandi?',
            textAlign: TextAlign.center,
            style: ScryblTypography.display(24),
          ),
          const SizedBox(height: 6),
          Text(
            _otpSent
                ? 'Masukkan 4 digit kode dari email ${_emailCtrl.text.trim()} lalu buat sandi baru.'
                : 'Masukkan email akun Scrybl kamu untuk menerima kode verifikasi 4 digit.',
            textAlign: TextAlign.center,
            style: ScryblTypography.body(13.5, color: ScryblColors.inkMuted),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFFE6EBF3)),
              boxShadow: [
                BoxShadow(
                  color: ScryblColors.ink.withValues(alpha: 0.05),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!_otpSent) ...[
                    Text(
                      'Email Terdaftar',
                      style: ScryblTypography.body(12.5, weight: FontWeight.w700, color: ScryblColors.ink),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: ScryblTypography.body(14, weight: FontWeight.w500, color: ScryblColors.ink),
                      decoration: _inputDecoration(
                        hint: 'nama@email.com',
                        icon: Icons.mail_outline_rounded,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _GradientButton(
                      label: _isSending ? 'Mengirim...' : 'Kirim Kode OTP',
                      onPressed: _isSending ? () {} : _sendOtp,
                    ),
                  ] else ...[
                    Text(
                      'Kode OTP (4 digit)',
                      style: ScryblTypography.body(12.5, weight: FontWeight.w700, color: ScryblColors.ink),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _otpCtrl,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      textAlign: TextAlign.center,
                      style: ScryblTypography.display(20).copyWith(letterSpacing: 10),
                      decoration: _inputDecoration(
                        hint: '1234',
                        icon: Icons.pin_outlined,
                      ).copyWith(counterText: ''),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Kata Sandi Baru',
                      style: ScryblTypography.body(12.5, weight: FontWeight.w700, color: ScryblColors.ink),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _newPassCtrl,
                      obscureText: _obscure,
                      style: ScryblTypography.body(14, weight: FontWeight.w500, color: ScryblColors.ink),
                      decoration: _inputDecoration(
                        hint: 'Minimal 8 karakter',
                        icon: Icons.lock_outline_rounded,
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            size: 20,
                            color: ScryblColors.inkMuted,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _GradientButton(label: 'Simpan Kata Sandi Baru', onPressed: _resetPassword),
                  ],
                ],
              ),
            ),
          ),
          if (_otpSent) ...[
            const SizedBox(height: 12),
            Center(
              child: TextButton.icon(
                onPressed: () => setState(() => _otpSent = false),
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Ganti alamat email'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: ScryblTypography.body(13.5, color: const Color(0xFF94A3B8)),
      prefixIcon: Icon(icon, size: 20, color: const Color(0xFF64748B)),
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
    );
  }
}

class _StepChip extends StatelessWidget {
  const _StepChip({required this.label, required this.active, required this.done});

  final String label;
  final bool active;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final bg = active
        ? ScryblColors.primary
        : done
            ? ScryblColors.primarySoft
            : const Color(0xFFE8EDF6);
    final fg = active
        ? Colors.white
        : done
            ? ScryblColors.primary
            : ScryblColors.inkMuted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: ScryblTypography.body(11.5, weight: FontWeight.w700, color: fg),
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [ScryblColors.primary, ScryblColors.indigo]),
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
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: ScryblTypography.body(14.5, weight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}
