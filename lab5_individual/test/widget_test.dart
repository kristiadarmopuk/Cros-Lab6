import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_individual/main.dart';

void main() {
  testWidgets('Test login flow - successful login with Switch ON', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    final emailField = find.byType(TextField).first;
    final passwordField = find.byType(TextField).last;
    final loginButton = find.byType(ElevatedButton);

    // Знаходимо Switch
    final switchFinder = find.byType(Switch);

    // Вмикаємо Switch
    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '123456');
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Login successful! Switch is ON'), findsOneWidget);
  });

  testWidgets('Test login flow - successful login with Switch OFF', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    final emailField = find.byType(TextField).first;
    final passwordField = find.byType(TextField).last;
    final loginButton = find.byType(ElevatedButton);

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '123456');
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Login successful! Switch is OFF'), findsOneWidget);
  });

  testWidgets('Test login flow - invalid email', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    final emailField = find.byType(TextField).first;
    final passwordField = find.byType(TextField).last;
    final loginButton = find.byType(ElevatedButton);

    await tester.enterText(emailField, 'wrong');
    await tester.enterText(passwordField, '123456');
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Invalid email format'), findsOneWidget);
  });

  testWidgets('Test login flow - short password', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    final emailField = find.byType(TextField).first;
    final passwordField = find.byType(TextField).last;
    final loginButton = find.byType(ElevatedButton);

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '123');
    await tester.tap(loginButton);
    await tester.pump();

    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });
}
