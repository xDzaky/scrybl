import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  bool _obscure = true;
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

  void _submit() {
    if (_isLogin) {
      Navigator.pushReplacementNamed(context, ScryblRoutes.home);
    } else {
      Navigator.pushReplacementNamed(context, ScryblRoutes.language);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScryblColors.canvas,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Image.asset(
                      'assets/images/logo_scrybl.jpeg',
                      height: 44,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Text(
                        'scrybl',
                        style: ScryblTypography.display(24, color: ScryblColors.primary),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              _isLogin ? 'Masuk ke Akunmu' : 'Buat Akun Baru',
              style: ScryblTypography.display(26),
            ),
            const SizedBox(height: 6),
            Text(
              _isLogin
                  ? 'Lanjutkan progres belajar dan jaga streak harianmu.'
                  : 'Mulai belajar lebih terarah dengan pendamping teks Aru.',
              style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: ScryblColors.divider,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _TabPill(label: 'Masuk', active: _isLogin, onTap: () => setState(() => _isLogin = true)),
                  _TabPill(label: 'Daftar', active: !_isLogin, onTap: () => setState(() => _isLogin = false)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ScryblCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  if (!_isLogin) ...[
                    _AuthField(controller: _nameCtrl, label: 'Nama Lengkap', hint: 'Contoh: Dzaky'),
                    const SizedBox(height: 12),
                  ],
                  _AuthField(
                    controller: _emailCtrl,
                    label: 'Email',
                    hint: 'nama@email.com',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passCtrl,
                    obscureText: _obscure,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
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
                  const SizedBox(height: 18),
                  if (_isLogin)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () => Navigator.pushNamed(context, ScryblRoutes.forgotPassword),
                          child: Text(
                            'Lupa kata sandi?',
                            style: ScryblTypography.body(12, weight: FontWeight.w600, color: ScryblColors.primary),
                          ),
                        ),
                      ),
                    ),
                  ScryblPrimaryButton(
                    label: _isLogin ? 'Masuk' : 'Daftar & Pilih Bahasa',
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pushReplacementNamed(context, ScryblRoutes.home),
              child: Text(
                'Lanjut sebagai tamu (mode demo) →',
                style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? ScryblColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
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

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: ScryblColors.canvas,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ScryblColors.border),
        ),
      ),
    );
  }
}
