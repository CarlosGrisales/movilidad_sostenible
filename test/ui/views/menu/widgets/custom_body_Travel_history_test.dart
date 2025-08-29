import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_body_Travel_history.dart';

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

  testWidgets('Custom_body_Travel_history renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const startDate = '2023-01-01';
    const endDate = '2023-01-10';

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const Custom_body_Travel_history(date: startDate, date2: endDate),
    ));

    // Verificar que los widgets `CustomText` se renderizan correctamente
    expect(find.byType(CustomText),
        findsNWidgets(4)); // Dos para los títulos y dos para las fechas

    // Verificar que las columnas se renderizan correctamente
    expect(find.byType(Column),
        findsNWidgets(3)); // Una para cada conjunto de datos

    // Verificar que las filas se renderizan correctamente
    expect(find.byType(Row),
        findsOneWidget); // Una fila para contener las columnas
  });
}
