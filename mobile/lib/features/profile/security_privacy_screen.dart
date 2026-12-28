import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class SecurityPrivacyScreen extends StatefulWidget {
  const SecurityPrivacyScreen({super.key});

  @override
  State<SecurityPrivacyScreen> createState() => _SecurityPrivacyScreenState();
}

class _SecurityPrivacyScreenState extends State<SecurityPrivacyScreen> {
  bool _twoFactor = false;
  bool _showOnLeaderboard = true;

  @override
  Widget build(BuildContext context) {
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
                  value: _twoFactor,
                  onChanged: (v) => setState(() => _twoFactor = v),
                ),
                const Divider(height: 1, color: ScryblColors.border),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Tampil di Papan Peringkat Liga', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Izinkan teman melihat nama & XP kamu.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  value: _showOnLeaderboard,
                  onChanged: (v) => setState(() => _showOnLeaderboard = v),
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
                Text('Terakhir diperbarui: belum pernah diubah (mode demo).', style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                const SizedBox(height: 12),
                ScryblPrimaryButton(
                  label: 'Ubah Kata Sandi',
                  outlined: true,
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Fitur ganti kata sandi akan aktif setelah API backend terhubung.')),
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
