import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:appimotion_plus/ui/views/utils_home/support_home_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

/// Función para envolver el widget en un entorno de pruebas.
Widget makeTestableWidget({required Widget child}) {
  return MaterialApp(
    home: Scaffold(
      body: child,
    ),
  );
}

class MockUrlLauncher extends Mock {
  Future<bool> launchUrl(Uri url) async {
    return true;
  }
}

void main() {
  group('SupportHomeView Tests', () {
    late MockUrlLauncher mockUrlLauncher;

    setUp(() {
      mockUrlLauncher = MockUrlLauncher();
    });

    testWidgets('should display app bar title and intro text',
        (WidgetTester tester) async {
      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: const SupportHomeView(),
        ),
      );

      // Verificar que el título de la barra de navegación se muestra
      expect(find.text('Technical Support'), findsOneWidget);

      // Verificar que el texto introductorio se muestra
      expect(find.text('If you have any problem, contact us.'), findsOneWidget);
    });

    testWidgets('should display email support button',
        (WidgetTester tester) async {
      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: const SupportHomeView(),
        ),
      );

      // Verificar que el botón de soporte por correo electrónico se muestra
      expect(find.text('Electronic Mail'), findsOneWidget);
      expect(find.byType(ButtonSoport), findsNWidgets(2)); // Email y WhatsApp
    });

    testWidgets('should launch email app when email button is pressed',
        (WidgetTester tester) async {
      // Mockear la función launchUrl
      when(mockUrlLauncher.launchUrl(any)).thenAnswer((_) async => true);

      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: const SupportHomeView(),
        ),
      );

      // Tocar el botón de correo electrónico
      await tester.tap(find.text('Electronic Mail'));
      await tester.pumpAndSettle();

      // Verificar que se llamó a launchUrl con el URI correcto
      final emailUri = Uri.parse(
          'mailto:info@appimotion.com?subject=Soporte AppimotionPlus');
      verify(mockUrlLauncher.launchUrl(emailUri)).called(1);
    });

    testWidgets('should launch WhatsApp when WhatsApp button is pressed',
        (WidgetTester tester) async {
      // Mockear la función launchUrl
      when(mockUrlLauncher.launchUrl(any)).thenAnswer((_) async => true);

      // Renderizar el widget
      await tester.pumpWidget(
        makeTestableWidget(
          child: const SupportHomeView(),
        ),
      );

      // Tocar el botón de WhatsApp
      await tester.tap(find.text('Whatsapp'));
      await tester.pumpAndSettle();

      // Verificar que se llamó a launchUrl con el URI correcto
      final whatsappUri = Uri.parse(
          'whatsapp://send?phone=+573226748290&text=Soporte AppimotionPlus');
      verify(mockUrlLauncher.launchUrl(whatsappUri)).called(1);
    });
  });
}
