import 'package:flutter_test/flutter_test.dart';
import 'package:galvan_app/main.dart';

void main() {
  testWidgets('Galvan App initial load test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GalvanApp());

    // Verify that the login view is shown with the title "Galvan App".
    expect(find.text('Galvan App'), findsOneWidget);
    expect(find.text('Laboratorio de Desarrollo Multiplataforma\nInterfaz minimalista inspirada en iOS'), findsOneWidget);

    // Verify that the login button is present
    expect(find.text('Ingresar'), findsOneWidget);
  });
}
