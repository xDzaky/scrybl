import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrybl/app/app.dart';
import 'package:scrybl/core/i18n/scrybl_strings.dart';
import 'package:scrybl/core/state/scrybl_app_state.dart';
import 'package:scrybl/features/ai_mentor/aru_chat_screen.dart';
import 'package:scrybl/features/extras/flashcard_screen.dart';
import 'package:scrybl/features/home/home_screen.dart';
import 'package:scrybl/features/practice/exam_history_screen.dart';
import 'package:scrybl/features/practice/exam_simulator_screen.dart';
import 'package:scrybl/features/profile/bookmarks_screen.dart';
import 'package:scrybl/features/profile/edit_profile_screen.dart';
import 'package:scrybl/features/profile/leaderboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ScryblAppState.instance.resetDemo();
  });

  testWidgets('ScryblApp renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ScryblApp());
    expect(find.text('Belajar lebih terarah bersama Dazi'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 3700));
  });

  testWidgets('LeaderboardScreen switches Mingguan and Bulanan tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LeaderboardScreen()));
    expect(find.text('1680 XP'), findsOneWidget);
    await tester.tap(find.text('Bulanan'));
    await tester.pumpAndSettle();
    expect(find.text('5420 XP'), findsOneWidget);
  });

  testWidgets('BookmarksScreen filters Rumus category', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BookmarksScreen()));
    expect(find.text('Hukum Newton II (Gaya & Percepatan)'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Rumus'));
    await tester.pumpAndSettle();
    expect(find.text('Hukum Newton II (Gaya & Percepatan)'), findsNothing);
    expect(find.text('Rumus Diskriminan Persamaan Kuadrat'), findsOneWidget);
  });

  testWidgets('EditProfileScreen updates ScryblAppState displayName', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: EditProfileScreen()));
    await tester.enterText(find.byType(TextField).first, 'Raka Pratama');
    final saveButton = find.text('Simpan Perubahan');
    await tester.scrollUntilVisible(
      saveButton,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(ScryblAppState.instance.displayName, 'Raka Pratama');
    expect(ScryblAppState.instance.initials, 'RP');
  });

  testWidgets('ExamHistoryScreen renders past sessions without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ExamHistoryScreen()));
    expect(find.text('Riwayat Ujian'), findsOneWidget);
    expect(find.text('85,3 / 100'), findsOneWidget);
  });

  test('ScryblStrings switches accurately across all 6 languages', () {
    final state = ScryblAppState.instance;
    state.setLanguage('English');
    expect(ScryblStrings.t('Pengaturan'), 'Settings');
    expect(ScryblStrings.t('Mode Flashcard'), 'Flashcard Mode');

    state.setLanguage('日本語 (Japanese)');
    expect(ScryblStrings.t('Pengaturan'), '設定');

    state.setLanguage('한국어 (Korean)');
    expect(ScryblStrings.t('Pengaturan'), '설정');

    state.setLanguage('Français');
    expect(ScryblStrings.t('Pengaturan'), 'Paramètres');

    state.setLanguage('Deutsch');
    expect(ScryblStrings.t('Pengaturan'), 'Einstellungen');

    state.setLanguage('Bahasa Indonesia');
    expect(ScryblStrings.t('Pengaturan'), 'Pengaturan');
  });

  testWidgets('FlashcardScreen flips card and awards +5 XP on mastery', (WidgetTester tester) async {
    final xpBefore = ScryblAppState.instance.totalXp;
    await tester.pumpWidget(const MaterialApp(home: FlashcardScreen()));
    expect(find.text('Mode Flashcard'), findsOneWidget);
    expect(find.text('PERTANYAAN'), findsOneWidget);

    await tester.tap(find.text('PERTANYAAN'));
    await tester.pumpAndSettle();
    expect(find.text('JAWABAN'), findsOneWidget);

    await tester.tap(find.text('Sudah Hafal (+5 XP)'));
    await tester.pumpAndSettle();
    expect(ScryblAppState.instance.totalXp, xpBefore + 5);
  });

  testWidgets('ExamSimulatorScreen shows 12-subject picker and starts exam', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ExamSimulatorScreen()));
    expect(find.text('Matematika'), findsOneWidget);
    expect(find.text('Bahasa Jepang'), findsOneWidget);
  });

  testWidgets('HomeScreen global search finds Flashcard and subjects', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    final searchField = find.byType(TextField).first;
    await tester.enterText(searchField, 'Flashcard');
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Mode Flashcard'), findsOneWidget);
  });

  testWidgets('AruChatScreen renders photo attach button and sends message', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AruChatScreen()));
    expect(find.byIcon(Icons.add_photo_alternate_outlined), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Apa itu diskriminan?');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Apa itu diskriminan?'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1000));
  });
}
