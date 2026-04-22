import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:lab5_individual/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('E2E test - full login flow with Switch', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    final emailField = find.byType(TextField).first;
    final passwordField = find.byType(TextField).last;
    final loginButton = find.byType(ElevatedButton);
    final switchFinder = find.byType(Switch);

    // Тест 1: неправильний email
    await tester.enterText(emailField, 'wrong');
    await tester.enterText(passwordField, '123456');
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Invalid email format'), findsOneWidget);

    // Тест 2: виправляємо email з Switch ON
    await tester.enterText(emailField, 'test@example.com');
    await tester.tap(switchFinder); // вмикаємо Switch
    await tester.pumpAndSettle();
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Login successful! Switch is ON'), findsOneWidget);
  });
}
