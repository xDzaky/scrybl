import 'package:flutter_test/flutter_test.dart';
import 'package:scrybl/app/app.dart';

void main() {
  testWidgets('ScryblApp renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ScryblApp());
    expect(find.text('scrybl'), findsOneWidget);
    expect(find.text('S'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
