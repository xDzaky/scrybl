import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dailyReminder = true;
  bool _offlineWifiOnly = true;
  bool _soundEffects = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Pengingat Harian (19:30)', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Notifikasi ringan agar streak tidak putus.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  value: _dailyReminder,
                  onChanged: (v) => setState(() => _dailyReminder = v),
                ),
                const Divider(height: 1, color: ScryblColors.border),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Unduh Offline Hanya via Wi-Fi', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Hemat kuota saat menyimpan paket bab.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  value: _offlineWifiOnly,
                  onChanged: (v) => setState(() => _offlineWifiOnly = v),
                ),
                const Divider(height: 1, color: ScryblColors.border),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Efek Suara Kuis', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Suara halus saat jawaban benar atau salah.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  value: _soundEffects,
                  onChanged: (v) => setState(() => _soundEffects = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ScryblCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.language_rounded, color: ScryblColors.primary),
                  title: Text('Bahasa Aplikasi', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Bahasa Indonesia', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, ScryblRoutes.language, arguments: true),
                ),
                const Divider(height: 1, color: ScryblColors.border),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.cleaning_services_outlined, color: ScryblColors.primary),
                  title: Text('Bersihkan Cache Lokal', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                  subtitle: Text('Terpakai: 12,4 MB', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cache lokal berhasil dibersihkan.')),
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
