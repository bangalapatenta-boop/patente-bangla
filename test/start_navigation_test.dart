import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patente_bangla/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Inizia opens the main application shell', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const PatenteBanglaApp());
    await tester.pumpAndSettle();

    expect(find.text('Inizia'), findsOneWidget);
    await tester.tap(find.text('Inizia'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
  });
}
