import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _pickReminderTime(BuildContext context, ScryblAppState state) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: state.reminderHour, minute: state.reminderMinute),
    );
    if (picked == null) return;
    state.setReminderTime(picked.hour, picked.minute);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pengingat harian diatur ke pukul ${state.reminderTimeFormatted}.')),
    );
  }

  void _confirmReset(BuildContext context, ScryblAppState state) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Reset Data Demo?'),
        content: const Text('Profil, pengaturan, dan paket offline akan dikembalikan ke awal.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ScryblColors.danger,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              state.resetDemo();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Semua data berhasil direset ke awal.')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        void tapFeedback() {
          if (state.hapticFeedback) HapticFeedback.selectionClick();
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          appBar: AppBar(title: Text(ScryblStrings.tr('Pengaturan', 'Settings'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              _GroupHeader(ScryblStrings.tr('Belajar & Notifikasi', 'Learning & Notifications')),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Pengingat Harian (${state.reminderTimeFormatted})',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Notifikasi ringan agar streak tidak putus.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.dailyReminder,
                      onChanged: (v) {
                        tapFeedback();
                        state.setDailyReminder(v);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(v
                                ? 'Pengingat harian aktif pukul ${state.reminderTimeFormatted}.'
                                : 'Pengingat harian dimatikan.'),
                          ),
                        );
                      },
                    ),
                    if (state.dailyReminder) ...[
                      const Divider(height: 1, color: ScryblColors.border),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.access_time_rounded, color: ScryblColors.primary),
                        title: Text('Atur Jam Pengingat',
                            style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.ink)),
                        subtitle: Text('Saat ini: ${state.reminderTimeFormatted}',
                            style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _pickReminderTime(context, state),
                      ),
                    ],
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Lanjut Otomatis ke Materi Berikutnya',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Otomatis membuka bab selanjutnya saat selesai.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.autoPlayNext,
                      onChanged: (v) {
                        tapFeedback();
                        state.setAutoPlayNext(v);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _GroupHeader(ScryblStrings.tr('Widget Layar Utama HP', 'Home Screen Widget')),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Aktifkan Widget Layar Utama',
                        style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink),
                      ),
                      subtitle: Text(
                        'Pilih apakah ingin menampilkan Streak & target harian di home screen HP.',
                        style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                      ),
                      value: state.homeWidgetEnabled,
                      onChanged: (v) {
                        tapFeedback();
                        state.setHomeWidgetEnabled(v);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              v
                                  ? 'Widget Layar Utama diaktifkan! Pin widget Scrybl dari launcher HP.'
                                  : 'Widget Layar Utama dinonaktifkan.',
                            ),
                          ),
                        );
                      },
                    ),
                    if (state.homeWidgetEnabled) ...[
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [state.accentColor, ScryblColors.indigo],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.local_fire_department_rounded,
                                color: Color(0xFFFDE047),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'PRATINJAU WIDGET SCRYBL',
                                    style: ScryblTypography.body(
                                      9.5,
                                      weight: FontWeight.w800,
                                      color: Colors.white.withValues(alpha: 0.8),
                                    ),
                                  ),
                                  Text(
                                    '${state.streakDays} Hari Streak • Target ${state.dailyCompleted}/${state.dailyTarget}',
                                    style: ScryblTypography.display(14, color: Colors.white),
                                  ),
                                  Text(
                                    '${state.totalXp} Total XP • Tetap semangat!',
                                    style: ScryblTypography.body(
                                      11,
                                      color: Colors.white.withValues(alpha: 0.88),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _GroupHeader(ScryblStrings.tr('Suara & Pengalaman', 'Sound & Experience')),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Efek Suara Kuis',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Suara halus saat jawaban benar atau salah.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.soundEffects,
                      onChanged: (v) {
                        tapFeedback();
                        state.setSoundEffects(v);
                        if (v) SystemSound.play(SystemSoundType.click);
                      },
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Getar (Haptic Feedback)',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Getaran lembut saat menekan tombol penting.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.hapticFeedback,
                      onChanged: (v) {
                        if (v) HapticFeedback.mediumImpact();
                        state.setHapticFeedback(v);
                      },
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Mode Hemat Data',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Kompres gambar dan pratinjau video.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.dataSaverMode,
                      onChanged: (v) {
                        tapFeedback();
                        state.setDataSaverMode(v);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _GroupHeader(ScryblStrings.tr('Penyimpanan & Bahasa', 'Storage & Language')),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Unduh Offline Hanya via Wi-Fi',
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Hemat kuota saat menyimpan paket PDF.',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      value: state.offlineWifiOnly,
                      onChanged: (v) {
                        tapFeedback();
                        state.setOfflineWifiOnly(v);
                      },
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.picture_as_pdf_outlined, color: ScryblColors.primary),
                      title: Text(ScryblStrings.t('Kelola Unduhan Offline (PDF)'),
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('${state.offlinePacks.length} paket PDF tersimpan',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.offlineDownloads),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.language_rounded, color: ScryblColors.primary),
                      title: Text(ScryblStrings.t('Bahasa Aplikasi'),
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text(state.selectedLanguage,
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.language, arguments: true),
                    ),
                    const Divider(height: 1, color: ScryblColors.border),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.cleaning_services_outlined, color: ScryblColors.primary),
                      title: Text(ScryblStrings.t('Bersihkan Cache Lokal'),
                          style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink)),
                      subtitle: Text('Terpakai: ${state.cacheSizeMb.toStringAsFixed(1)} MB',
                          style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                      trailing: state.cacheSizeMb > 0
                          ? const Icon(Icons.chevron_right_rounded)
                          : const Icon(Icons.check_circle_rounded, color: ScryblColors.success, size: 20),
                      onTap: () {
                        tapFeedback();
                        state.clearCache();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Cache lokal berhasil dibersihkan (0.0 MB).')),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _GroupHeader(ScryblStrings.tr('Data & Demo', 'Data & Demo')),
              ScryblCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.restart_alt_rounded, color: ScryblColors.danger),
                  title: Text(ScryblStrings.t('Reset Semua Pengaturan & Data Demo'),
                      style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.danger)),
                  subtitle: Text('Kembalikan aplikasi ke kondisi awal.',
                      style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted)),
                  onTap: () => _confirmReset(context, state),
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
