import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laba15/main.dart';

void main() {
  testWidgets('App title is correct', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      find.text("KN-33: Maksym's last Flutter App"),
      findsOneWidget,
    );
  });

  testWidgets('FloatingActionButton with mouse icon exists',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());

        final fab = find.byType(FloatingActionButton);
        expect(fab, findsOneWidget);

        final icon = find.byIcon(Icons.mouse);
        expect(icon, findsOneWidget);
      });

  testWidgets('Counter increments by 2', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('x = 0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('x = 2'), findsOneWidget);
  });
}
