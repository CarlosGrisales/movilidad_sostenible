import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_content_formulario_perfil.dart';

void main() {
  Widget makeTestableWidget({required Widget child}) {
    return MaterialApp(
      home: Scaffold(body: child),
    );
  }

  testWidgets('ContentFormularioWidget renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const title = 'Title Example';
    const subtitle = 'Subtitle Example';

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const ContentFormularioWidget(
        title: title,
        subtitle: subtitle,
      ),
    ));

    // Verificar que los widgets `CustomText` se renderizan correctamente
    expect(find.byType(CustomText), findsNWidgets(2)); // Título y subtítulo

    // Verificar que el `Divider` se renderiza correctamente
    expect(find.byType(Divider), findsOneWidget);

    // Verificar que los `SizedBox` dentro del widget `ContentFormularioWidget` tienen las alturas esperadas
    final sizedBoxFinder = find.descendant(
      of: find.byType(ContentFormularioWidget),
      matching: find.byType(SizedBox),
    );

    // Verificar que hay 2 `SizedBox` con las alturas específicas
    final sizedBoxes = tester.widgetList<SizedBox>(sizedBoxFinder).toList();
    expect(sizedBoxes.length, 3);
    expect(sizedBoxes[0].height, 4.0); // Primer `SizedBox` con altura 4
    expect(sizedBoxes[1].height, 2.0); // Segundo `SizedBox` con altura 2
  });
}
