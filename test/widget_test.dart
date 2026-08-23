import 'package:flutter_test/flutter_test.dart';
import 'package:gastos_/app/app.dart';

void main() {
  testWidgets('Design System Preview smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GastosApp());
    expect(find.text('Design System Preview'), findsOneWidget);
  });
}
