import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// TEST 1: Unit Test
  /// This checks if Dart and the basic test runner are working.
  test('System logic check: 1 + 1 should equal 2', () {
    // Setup
    int a = 1;
    int b = 1;

    // Execute
    int result = a + b;

    // Verify
    expect(result, 2);
  });

  /// TEST 2: Widget Test
  /// This checks if the Flutter UI engine is working correctly.
  testWidgets('UI check: Text widget renders correctly', (
    WidgetTester tester,
  ) async {
    // 1. Build a simple UI (A MaterialApp with a Text widget)
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: Center(child: Text('Hello Flutter'))),
      ),
    );

    // 2. Search for the text "Hello Flutter"
    final textFinder = find.text('Hello Flutter');

    // 3. Verify that we found exactly one instance of it
    expect(textFinder, findsOneWidget);
  });
}
