import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_circular_image.dart';

void main() {
  Widget makeTestableWidget({required Widget child}) {
    return MaterialApp(
      home: Scaffold(body: child),
    );
  }

  testWidgets('CircularImageWithCircularBorder renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const imagePath = 'assets/images/sample_image.png';
    const imageSize = 100.0;
    const borderWidth = 5.0;
    const borderColor = Colors.red;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const CircularImageWithCircularBorder(
        imagePath: imagePath,
        imageSize: imageSize,
        borderWidth: borderWidth,
        borderColor: borderColor,
      ),
    ));

    // Verificar que el `Container` con el borde circular se renderiza correctamente
    final circularContainer = find.descendant(
      of: find.byType(CircularImageWithCircularBorder),
      matching: find.byType(Container),
    );
    expect(circularContainer, findsNWidgets(2));

    // Verificar las propiedades del borde circular
    final containerWidget = tester.widget<Container>(circularContainer);
    final decoration = containerWidget.decoration as BoxDecoration;
    expect(decoration.shape, BoxShape.circle);
    expect(decoration.border!.top.color, borderColor);
    expect(decoration.border!.top.width, borderWidth);
  });

  testWidgets(
      'CircularImageWithCircularBorder adjusts size based on constraints',
      (WidgetTester tester) async {
    // Datos de prueba
    const imagePath = 'assets/images/sample_image.png';
    const imageSize = 100.0;
    const borderWidth = 5.0;
    const borderColor = Colors.red;

    // Renderizar el widget con un tamaño limitado
    await tester.pumpWidget(makeTestableWidget(
      child: SizedBox(
        width: 80,
        height: 80,
        child: CircularImageWithCircularBorder(
          imagePath: imagePath,
          imageSize: imageSize,
          borderWidth: borderWidth,
          borderColor: borderColor,
        ),
      ),
    ));

    // Verificar que el tamaño del `Container` se ajusta a las restricciones
    final circularContainer = find.descendant(
      of: find.byType(CircularImageWithCircularBorder),
      matching: find.byType(Container),
    );
    final containerWidget = tester.widget<Container>(circularContainer);
    expect(containerWidget.constraints!.maxWidth, 80);
    expect(containerWidget.constraints!.maxHeight, 80);
  });
}
