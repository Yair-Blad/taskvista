import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:taskvista/features/calculator/pages/calculator_page.dart';

void main() {
  Widget createTestWidget() {
    return const MaterialApp(home: Scaffold(body: CalculatorPage()));
  }

  group('Calculadora de propinas', () {
    testWidgets('Calcula correctamente una propina del 10%', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), '100');
      await tester.tap(find.text('10%'));
      await tester.tap(find.text('Calcular propina'));

      await tester.pumpAndSettle();

      expect(find.text('Propina (10%)'), findsOneWidget);
      expect(find.text(r'$10.00 MXN'), findsOneWidget);
      expect(find.text(r'$110.00 MXN'), findsOneWidget);
    });

    testWidgets('Calcula correctamente una propina del 15%', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), '200');
      await tester.tap(find.text('Calcular propina'));

      await tester.pumpAndSettle();

      expect(find.text('Propina (15%)'), findsOneWidget);
      expect(find.text(r'$30.00 MXN'), findsOneWidget);
      expect(find.text(r'$230.00 MXN'), findsOneWidget);
    });

    testWidgets('Actualiza el resultado al cambiar el porcentaje', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), '100');
      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('25%'));
      await tester.pumpAndSettle();

      expect(find.text('Resultado'), findsNothing);

      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      expect(find.text('Propina (25%)'), findsOneWidget);
      expect(find.text(r'$25.00 MXN'), findsOneWidget);
      expect(find.text(r'$125.00 MXN'), findsOneWidget);
    });

    testWidgets('Muestra un mensaje cuando el importe está vacío', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      expect(find.text('Ingresa un importe válido.'), findsOneWidget);
    });

    testWidgets('Rechaza un importe igual a cero', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), '0');
      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      expect(find.text('Ingresa un importe válido.'), findsOneWidget);
    });

    testWidgets('Rechaza un importe no numérico', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), 'abc');
      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      expect(find.text('Ingresa un importe válido.'), findsOneWidget);
    });

    testWidgets('Permite iniciar una nueva cuenta', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.enterText(find.byType(TextField), '100');
      await tester.tap(find.text('Calcular propina'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Nueva cuenta'));
      await tester.pumpAndSettle();

      expect(find.text('Resultado'), findsNothing);
      expect(find.text('Propina (15%)'), findsNothing);
      expect(find.byType(TextField), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
    });
  });
}
