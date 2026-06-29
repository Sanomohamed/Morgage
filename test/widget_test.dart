// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:mortgage_calculator/main.dart';

void main() {
  testWidgets('Mortgage calculator page renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MortgageApp());

    expect(find.text('Mortgage Load Calculator'), findsOneWidget);
    expect(find.text('Loan Amount'), findsOneWidget);
    expect(find.text('Annual Interest Rate'), findsOneWidget);
    expect(find.text('Loan Term (years)'), findsOneWidget);
  });
}
