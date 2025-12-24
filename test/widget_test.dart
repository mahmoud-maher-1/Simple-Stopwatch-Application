import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:stopwatch_app/main.dart';

void main() {
  testWidgets('Stopwatch UI smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StopwatchApp());

    // Verify that our initial time is 00:00:00.
    expect(find.text('00:00.00'), findsOneWidget);

    // Verify presence of Start button
    expect(find.text('Start'), findsOneWidget);
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
  });
}
