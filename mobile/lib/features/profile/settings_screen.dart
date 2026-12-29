import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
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
                      value: state.dailyReminder,
                      onChanged: state.setDailyReminder,
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Unduh Offline Hanya via Wi-Fi', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Hemat kuota saat menyimpan paket bab.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      value: state.offlineWifiOnly,
                      onChanged: state.setOfflineWifiOnly,
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Efek Suara Kuis', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Suara halus saat jawaban benar atau salah.', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      value: state.soundEffects,
                      onChanged: state.setSoundEffects,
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
                      leading: const Icon(Icons.offline_pin_outlined, color: ScryblColors.primary),
                      title: Text('Kelola Unduhan Offline', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Lihat atau hapus paket bab tersimpan', style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.offlineDownloads),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.language_rounded, color: ScryblColors.primary),
                      title: Text('Bahasa Aplikasi', style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text(state.selectedLanguage, style: ScryblTypography.body(11, color: ScryblColors.inkMuted)),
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
      },
    );
  }
}
