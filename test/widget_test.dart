import 'package:flutter_test/flutter_test.dart';
import 'package:satvik_flicktv_test/main.dart';

void main() {
  testWidgets('App renders MoneyScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const SatvikFlickTVApp());
    expect(find.text('MONEY'), findsOneWidget);
    expect(find.text('Add Money'), findsOneWidget);
  });
}
