import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class SecurityPrivacyScreen extends StatelessWidget {
  const SecurityPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          appBar: AppBar(title: const Text('Keamanan & Privasi')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Autentikasi 2 Langkah (2FA)', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Tambahkan verifikasi kode saat login perangkat baru.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      value: state.twoFactor,
                      onChanged: state.setTwoFactor,
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Tampil di Papan Peringkat Liga', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Izinkan teman melihat nama & XP kamu.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      value: state.showOnLeaderboard,
                      onChanged: state.setShowOnLeaderboard,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Kata Sandi Akun', style: ScryblTypography.display(14)),
                    const SizedBox(height: 4),
                    Text('Gunakan alur reset OTP untuk memperbarui kata sandi.', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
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
