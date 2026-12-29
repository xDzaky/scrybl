import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrybl/app/app.dart';
import 'package:scrybl/core/state/scrybl_app_state.dart';
import 'package:scrybl/features/practice/exam_history_screen.dart';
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
}
