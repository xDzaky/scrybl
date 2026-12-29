import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

/// Alur Lupa Kata Sandi 2 tahap: input email -> verifikasi OTP & sandi baru.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  bool _otpSent = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    _newPassCtrl.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (_emailCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan alamat email terlebih dahulu.')),
      );
      return;
    }
    setState(() => _otpSent = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kode OTP demo dikirim (gunakan 1234).')),
    );
  }

  void _resetPassword() {
    if (_otpCtrl.text.trim().length < 4 || _newPassCtrl.text.trim().length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi OTP 4 digit dan kata sandi minimal 8 karakter.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kata sandi diperbarui (mode demo).')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Kata Sandi')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ScryblPill(label: _otpSent ? 'Langkah 2 dari 2' : 'Langkah 1 dari 2'),
          const SizedBox(height: 10),
          Text(
            _otpSent ? 'Masukkan Kode OTP' : 'Lupa Kata Sandi?',
            style: ScryblTypography.display(22),
          ),
          const SizedBox(height: 6),
          Text(
            _otpSent
                ? 'Masukkan 4 digit kode yang dikirim ke ${_emailCtrl.text.trim()} lalu buat sandi baru.'
                : 'Kami akan mengirim kode verifikasi 4 digit ke email akun Scrybl kamu.',
            style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
          ),
          const SizedBox(height: 20),
          ScryblCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                if (!_otpSent) ...[
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email Terdaftar',
                      hintText: 'nama@email.com',
                      filled: true,
                      fillColor: ScryblColors.canvas,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: ScryblColors.border),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ScryblPrimaryButton(
                    label: 'Kirim Kode OTP',
                    onPressed: _sendOtp,
                  ),
                ] else ...[
                  TextField(
                    controller: _otpCtrl,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    decoration: InputDecoration(
                      labelText: 'Kode OTP (4 digit)',
                      hintText: '1234',
                      counterText: '',
                      filled: true,
                      fillColor: ScryblColors.canvas,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: ScryblColors.border),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _newPassCtrl,
                    obscureText: _obscure,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi Baru',
                      hintText: 'Minimal 8 karakter',
                      filled: true,
                      fillColor: ScryblColors.canvas,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: ScryblColors.border),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ScryblPrimaryButton(
                    label: 'Simpan Kata Sandi',
                    onPressed: _resetPassword,
                  ),
                ],
              ],
            ),
          ),
          if (_otpSent) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => setState(() => _otpSent = false),
              child: Text(
                'Ganti alamat email',
                style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.primary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
