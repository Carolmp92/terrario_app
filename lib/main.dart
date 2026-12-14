import 'package:flutter_test/flutter_test.dart';
import 'package:terrario_app/app.dart';

void main() {
  testWidgets('La app arranca y muestra la pantalla de inicio', (tester) async {
    await tester.pumpWidget(const TerrarioApp());
    expect(find.text('Inicio'), findsWidgets);
  });
}