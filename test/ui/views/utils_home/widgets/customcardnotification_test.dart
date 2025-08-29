import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/utils_home/widgets/customcardnotification.dart';

/// Función para envolver el widget en un entorno de pruebas.
Widget makeTestableWidget({required Widget child}) {
  return MaterialApp(
    home: Scaffold(
      body: child,
    ),
  );
}

void main() {
  group('CustomCardNotification Tests', () {
    testWidgets('should display title, content, and status correctly',
        (WidgetTester tester) async {
      // Datos de prueba
      const titulo = 'Test Title';
      const content = 'Test Content';
      const status = 'Unread';

      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: CustomCardNotification(
            titulo: titulo,
            content: content,
            status: status,
            action: () {},
          ),
        ),
      );

      // Depurar el árbol de widgets
      debugDumpApp();

      // Verificar que el widget CustomText se renderiza correctamente
      expect(find.byType(CustomText), findsOneWidget);
      expect(find.byType(ListTile), findsOneWidget);
      expect(find.byType(Column), findsWidgets);
      expect(find.byType(SizedBox), findsWidgets);
    });

    testWidgets('should call action when button is pressed',
        (WidgetTester tester) async {
      // Variable para rastrear si se llamó a la acción
      bool actionCalled = false;

      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: CustomCardNotification(
            titulo: 'Test Title',
            content: 'Test Content',
            status: 'Unread',
            action: () {
              actionCalled = true;
            },
          ),
        ),
      );

      // Tocar el botón de acción
      await tester.tap(find.byKey(const Key('action_button')));
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción
      expect(actionCalled, isTrue);
    });

    testWidgets('should not display unread indicator when status is not Unread',
        (WidgetTester tester) async {
      // Renderizar el widget con un estado diferente
      await tester.pumpWidget(
        makeTestableWidget(
          child: CustomCardNotification(
            titulo: 'Test Title',
            content: 'Test Content',
            status: 'Read',
            action: () {},
          ),
        ),
      );

      // Verificar que el indicador "Unread" no se muestra
      expect(find.byKey(const Key('unread_indicator')), findsNothing);
    });
  });
}
