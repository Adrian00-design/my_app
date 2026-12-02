// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('login screen opens and valid input opens the home page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Daystar App'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Daystar App'), findsOneWidget);
    expect(find.text('Enter both your username and password.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));

    await tester.enterText(find.byType(TextField).at(0), 'test-user');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('AURELIA HOROLOGY'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
