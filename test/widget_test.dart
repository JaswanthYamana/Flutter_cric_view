// Professional Cricket Scoring App Tests
// This file contains widget tests for CrickView Pro

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:crick_view/main.dart';

void main() {
  testWidgets('CrickView Pro app launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(
      const ProviderScope(
        child: CrickViewApp(),
      ),
    );

    // Verify that the app starts with the welcome screen
    expect(find.text('CrickView Pro'), findsOneWidget);
    expect(find.text('Professional Cricket Scoring'), findsOneWidget);
    expect(find.text('Start New Match'), findsOneWidget);
  });

  testWidgets('Start New Match button navigation works', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: CrickViewApp(),
      ),
    );

    // Find and tap the Start New Match button
    final startButton = find.text('Start New Match');
    expect(startButton, findsOneWidget);
    
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    // Verify navigation to match setup screen
    expect(find.text('Setup New Match'), findsOneWidget);
  });
}
