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

Future<void> _pumpCalculatorPage(
  WidgetTester tester, {
  Color seed = Colors.indigo,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: seed,
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    ),
  );
  await tester.pumpAndSettle();
}

ElevatedButton _gridButton(WidgetTester tester, String label) {
  final gridFinder = find.byType(GridView);
  final textFinder =
      find.descendant(of: gridFinder, matching: find.text(label));
  final buttonFinder = find.ancestor(
    of: textFinder,
    matching: find.byType(ElevatedButton),
  );

  expect(buttonFinder, findsOneWidget);
  return tester.widget<ElevatedButton>(buttonFinder);
}

Color? _buttonBackground(WidgetTester tester, String label) {
  return _gridButton(tester, label).style?.backgroundColor?.resolve({});
}

Color? _buttonForeground(WidgetTester tester, String label) {
  return _gridButton(tester, label).style?.foregroundColor?.resolve({});
}

Map<String, Color> _digitBackgrounds(WidgetTester tester) {
  return {
    for (final digit in ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'])
      digit: _buttonBackground(tester, digit)!,
  };
}

void main() {
  testWidgets('keeps the existing button grid labels and order',
      (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    final gridFinder = find.byType(GridView);
    final gridLabels = tester
        .widgetList<Text>(find.descendant(
          of: gridFinder,
          matching: find.byType(Text),
        ))
        .map((text) => text.data)
        .whereType<String>()
        .toList();

    expect(gridLabels, [
      'C',
      '⌫',
      '÷',
      '×',
      '7',
      '8',
      '9',
      '−',
      '4',
      '5',
      '6',
      '+',
      '1',
      '2',
      '3',
      '=',
      '0',
      '.',
    ]);
  });

  testWidgets('digit buttons use deterministic dynamic readable colors',
      (tester) async {
    await _pumpCalculatorPage(tester);

    final initialBackgrounds = _digitBackgrounds(tester);
    expect(initialBackgrounds.values.toSet(), hasLength(10));

    for (final entry in initialBackgrounds.entries) {
      final expectedForeground =
          entry.value.computeLuminance() > 0.179 ? Colors.black : Colors.white;
      expect(_buttonForeground(tester, entry.key), expectedForeground);
    }

    await _tapButtons(tester, ['1', '+', '2']);
    expect(_digitBackgrounds(tester), initialBackgrounds);

    await _pumpCalculatorPage(tester, seed: Colors.teal);
    expect(_digitBackgrounds(tester), isNot(initialBackgrounds));
  });

  testWidgets('non-digit button colors remain unchanged', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    const expectedBackgrounds = {
      'C': Colors.redAccent,
      '⌫': Colors.orangeAccent,
      '÷': Colors.blueAccent,
      '×': Colors.blueAccent,
      '−': Colors.blueAccent,
      '+': Colors.blueAccent,
      '=': Colors.green,
      '.': null,
    };

    for (final entry in expectedBackgrounds.entries) {
      expect(_buttonBackground(tester, entry.key), entry.value);
      expect(_buttonForeground(tester, entry.key), Colors.white);
    }
  });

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
