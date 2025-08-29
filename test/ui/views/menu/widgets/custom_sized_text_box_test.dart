import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_sized_text_box.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

void main() {
  Widget makeTestableWidget({required Widget child}) {
    return MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );
  }

  testWidgets('SizedTextBox renders correctly', (WidgetTester tester) async {
    // Datos de prueba
    const width = 200.0;
    const height = 100.0;
    const text = 'Title';
    const text2 = 'Subtitle';
    const textColor = Colors.black;
    const borderWidth = 2.0;
    const borderColor = Colors.blue;
    const borderRadius = 10.0;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const SizedTextBox(
        width: width,
        height: height,
        text: text,
        text2: text2,
        textColor: textColor,
        borderWidth: borderWidth,
        borderColor: borderColor,
        borderRadius: borderRadius,
      ),
    ));

    // Verificar que el `Container` se renderiza correctamente
    final containerFinder = find.byType(Container);
    expect(containerFinder, findsOneWidget);

    // Verificar las propiedades del `Container`
    final containerWidget = tester.widget<Container>(containerFinder);
    final decoration = containerWidget.decoration as BoxDecoration;
    expect(containerWidget.constraints!.maxWidth, width);
    expect(containerWidget.constraints!.maxHeight, height);
    expect(decoration.border!.top.color, borderColor);
    expect(decoration.border!.top.width, borderWidth);
    expect(decoration.borderRadius, BorderRadius.circular(borderRadius));

    // Verificar que los textos se renderizan correctamente
    expect(find.byType(CustomText), findsNWidgets(3)); // Tres líneas de texto
  });
}
