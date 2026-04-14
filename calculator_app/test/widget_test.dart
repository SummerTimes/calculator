import 'package:calculator_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _tapButtons(WidgetTester tester, List<String> labels) async {
  final gridFinder = find.byType(GridView);
  for (final label in labels) {
    final buttonFinder =
        find.descendant(of: gridFinder, matching: find.text(label));
    expect(
      buttonFinder,
      findsWidgets,
      reason: 'Could not find button "$label"',
    );
    await tester.tap(buttonFinder.first);
    await tester.pumpAndSettle(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets('enters multi-digit numbers and honors backspace',
      (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    await _tapButtons(tester, ['1', '2', '3']);
    expect(find.text('123'), findsOneWidget);

    await tester.tap(find.text('⌫'));
    await tester.pumpAndSettle();
    expect(find.text('12'), findsOneWidget);

    await tester.tap(find.text('C'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsWidgets);
  });

  testWidgets('allows decimal input once per operand', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await _tapButtons(tester, ['.']);
    expect(find.text('0.'), findsOneWidget);

    await tester.tap(find.text('.'));
    await tester.pumpAndSettle();
    expect(find.text('0.'), findsOneWidget);
  });

  testWidgets('performs chained operations with equals', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await _tapButtons(tester, ['6', '×', '7', '=']);
    expect(find.text('42'), findsOneWidget);

    await _tapButtons(tester, ['+', '5', '=']);
    expect(find.text('47'), findsOneWidget);

    await tester.tap(find.text('C'));
    await tester.pumpAndSettle();

    await _tapButtons(tester, ['5', '+', '5', '×', '3', '=']);
    expect(find.text('30'), findsOneWidget);
  });

  testWidgets('blocks division by zero and keeps prior result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await _tapButtons(tester, ['8', '÷', '0', '=']);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('Cannot divide by zero'), findsOneWidget);
  });
}
