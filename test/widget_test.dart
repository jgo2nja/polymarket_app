import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:polymarket_app/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SkewApp());
    expect(find.text('TOTAL BALANCE'), findsOneWidget);
  });
}
