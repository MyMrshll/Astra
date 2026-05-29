import 'package:flutter_test/flutter_test.dart';
import 'package:astra_ai/main.dart';

void main() {
  testWidgets('Astra AI smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AstraApp());
    await tester.pump();
    // Verifikasi bahwa app berjalan tanpa error
    expect(find.byType(AstraApp), findsOneWidget);
  });
}
