// NewsWatch App Widget Tests
//
// Tests for the NewsWatch Flutter application

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam/main.dart';

void main() {
  testWidgets('NewsWatch app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NewsWatchApp());

    // Verify that the splash screen loads
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // Check if NewsWatch title appears
    expect(find.text('NewsWatch'), findsOneWidget);
  });

  testWidgets('App should have MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(const NewsWatchApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
