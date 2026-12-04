
import 'package:flutter_test/flutter_test.dart';
import 'package:hoja_de_vida/main.dart';

void main() {
  testWidgets('La hoja de vida se inicia correctamente',
      (WidgetTester tester) async {

    await tester.pumpWidget(const MiHojaDeVida());

    expect(find.text('Mi Hoja de Vida'), findsOneWidget);
  });
}
