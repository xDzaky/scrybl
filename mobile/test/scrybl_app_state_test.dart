import 'package:flutter_test/flutter_test.dart';
import 'package:scrybl/core/i18n/scrybl_strings.dart';
import 'package:scrybl/core/state/scrybl_app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ScryblAppState.instance.resetDemo();
  });

  group('ScryblAppState unit tests', () {
    test('addXp increments both totalXp and xpToday', () {
      final state = ScryblAppState.instance;
      final beforeTotal = state.totalXp;
      final beforeToday = state.xpToday;

      state.addXp(25);

      expect(state.totalXp, beforeTotal + 25);
      expect(state.xpToday, beforeToday + 25);
    });

    test('recordStudyMinutes updates today bucket in last7DaysMinutes', () {
      final state = ScryblAppState.instance;
      final beforeToday = state.last7DaysMinutes().last.minutes;

      state.recordStudyMinutes(0);
      state.recordStudyMinutes(-10);
      expect(state.last7DaysMinutes().last.minutes, beforeToday);

      state.recordStudyMinutes(25);
      final days = state.last7DaysMinutes();
      expect(days.length, 7);
      expect(days.last.isToday, isTrue);
      expect(days.last.minutes, beforeToday + 25);
    });

    test('setLastOpenedLesson updates subject and topic', () {
      final state = ScryblAppState.instance;

      state.setLastOpenedLesson('Fisika', 'Hukum Newton II');

      expect(state.lastOpenedSubject, 'Fisika');
      expect(state.lastOpenedTopic, 'Hukum Newton II');
    });

    test('initials handles empty, single-char, single-word, and multi-word names', () {
      final state = ScryblAppState.instance;

      state.displayName = '   ';
      expect(state.initials, 'DZ');

      state.displayName = 'A';
      expect(state.initials, 'A');

      state.displayName = 'Budi';
      expect(state.initials, 'BU');

      state.displayName = 'Nadia Putri Kusuma';
      expect(state.initials, 'NK');
    });

    test('securityScore increases with twoFactor and stays within 0..100', () {
      final state = ScryblAppState.instance;
      state.setTwoFactor(false);
      final without2fa = state.securityScore;

      state.setTwoFactor(true);
      final with2fa = state.securityScore;

      expect(with2fa, greaterThan(without2fa));
      expect(with2fa, inInclusiveRange(0, 100));
    });

    test('ScryblStrings.tr switches between Indonesian and English', () {
      final state = ScryblAppState.instance;

      state.selectedLanguage = 'Bahasa Indonesia';
      expect(ScryblStrings.isEn, isFalse);
      expect(ScryblStrings.tr('Pengaturan', 'Settings'), 'Pengaturan');

      state.selectedLanguage = 'English';
      expect(ScryblStrings.isEn, isTrue);
      expect(ScryblStrings.tr('Pengaturan', 'Settings'), 'Settings');
    });
  });
}
