import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/main.dart';

void main() {
  testWidgets('Katalog açılır ve sepet boş görünür', (tester) async {
    await tester.pumpWidget(const NovaShop());
    await tester.runAsync(() async { await Future<void>.delayed(const Duration(milliseconds: 200)); });
    await tester.pumpAndSettle();
    expect(find.text('nova.shop'), findsOneWidget);
    await tester.tap(find.text('Sepet')); await tester.pumpAndSettle();
    expect(find.text('Sepetin boş'), findsOneWidget);
  });
}
