import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:roznamcha/main.dart';
import 'package:roznamcha/screens/home_screen.dart';
import 'package:roznamcha/screens/name_form_screen.dart';
import 'package:roznamcha/screens/welcome_screen.dart';

import 'phone.dart';

void main() {
  // Test 1: Get started opens Name Form Screen
  testWidgets('Tapping Get started opens the name form', (tester) async {
    await pumpOnPhone(tester, const RoznamchaApp());

    await tester.tap(find.text('Get started'));
    await tester.pump();

    expect(find.byType(NameFormScreen), findsOneWidget);
    expect(find.byType(WelcomeScreen), findsNothing);
  });

  // Test 2: Empty name shows error message
  testWidgets(
    'Submitting an empty name shows the error and stays on the form',
    (tester) async {
      await pumpOnPhone(tester, const RoznamchaApp());

      await tester.tap(find.text('Get started'));
      await tester.pump();

      await tester.tap(find.text('Continue'));
      await tester.pump();

      expect(find.text('Please enter your name.'), findsOneWidget);
      expect(find.byType(NameFormScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);
    },
  );

  // Test 3: Entering name opens Home Screen
  testWidgets('Submitting a name opens the home screen with the greeting', (
    tester,
  ) async {
    await pumpOnPhone(tester, const RoznamchaApp());

    await tester.tap(find.text('Get started'));
    await tester.pump();

    await tester.enterText(find.byType(TextFormField), 'Ali');

    await tester.tap(find.text('Continue'));
    await tester.pump();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Hi, Ali'), findsOneWidget);
    expect(find.byType(NameFormScreen), findsNothing);
  });
}
