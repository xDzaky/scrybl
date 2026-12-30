import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import '../state/scrybl_app_state.dart';

/// Sinkronisasi realtime data streak, target harian, tracker 7 hari, dan tema aktif ke widget Android native.
class HomeWidgetService {
  HomeWidgetService._();

  static const String _androidProviderName = 'ScryblHomeWidgetProvider';
  static const String _qualifiedAndroidName = 'com.example.scrybl.ScryblHomeWidgetProvider';

  static bool _isSyncing = false;
  static bool _pendingSync = false;

  static Future<void> sync(ScryblAppState state) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;

    if (_isSyncing) {
      // Tandai agar dijalankan sekali lagi dengan state terbaru setelah sync aktif selesai.
      _pendingSync = true;
      return;
    }

    _isSyncing = true;
    try {
      do {
        _pendingSync = false;
        final days = state.last7DaysMinutes();
        final dayLabels = days.map((d) => d.label).join(',');
        final dayDoneFlags = days
            .map((d) => (d.minutes > 0 || (d.isToday && state.dailyCompleted > 0)) ? '1' : '0')
            .join(',');

        await HomeWidget.saveWidgetData<bool>('home_widget_enabled', state.homeWidgetEnabled);
        await HomeWidget.saveWidgetData<String>('accent_theme', state.selectedAccentTheme);
        await HomeWidget.saveWidgetData<int>('streak_days', state.streakDays);
        await HomeWidget.saveWidgetData<int>('daily_completed', state.dailyCompleted);
        await HomeWidget.saveWidgetData<int>('daily_target', state.dailyTarget);
        await HomeWidget.saveWidgetData<int>('total_xp', state.totalXp);
        await HomeWidget.saveWidgetData<String>('day_labels', dayLabels);
        await HomeWidget.saveWidgetData<String>('day_done_flags', dayDoneFlags);
        await HomeWidget.updateWidget(
          androidName: _androidProviderName,
          qualifiedAndroidName: _qualifiedAndroidName,
        );
      } while (_pendingSync);
    } catch (_) {
      // Aman diabaikan di environment unit test / emulator tanpa widget host.
    } finally {
      _isSyncing = false;
    }
  }
}
