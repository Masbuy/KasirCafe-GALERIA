import 'package:flutter_test/flutter_test.dart';
import 'package:kasir_cafe_galeria/main.dart';

void main() {
  testWidgets('GaleriaApp renders Kasir menu', (WidgetTester tester) async {
    await tester.pumpWidget(const GaleriaApp());
    await tester.pumpAndSettle();

    expect(find.text('Pilih menu'), findsOneWidget);
  });
}
