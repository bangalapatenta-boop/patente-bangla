import 'package:flutter_test/flutter_test.dart';
import 'package:patente_bangla/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('application starts on the welcome screen', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const PatenteBanglaApp());
    await tester.pumpAndSettle();

    expect(find.text('Patente Bangla'), findsOneWidget);
    expect(find.text('Inizia'), findsOneWidget);
  });
}
