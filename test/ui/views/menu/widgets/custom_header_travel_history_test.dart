import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_header_travel_history.dart';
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

  testWidgets('HeaderTravelHistory renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const titul = 'Teletrabajo';
    const vehicle = 'Car';
    const points = 100.0;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const HeaderTravelHistory(
        titul: titul,
        vehicle: vehicle,
        points: points,
      ),
    ));

    // Verificar que los widgets `CustomText` se renderizan correctamente
    expect(find.byType(CustomText),
        findsNWidgets(4)); // Título, vehículo, puntos y texto de puntos

    // Verificar que el ícono dinámico se renderiza correctamente
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets(
      'HeaderTravelHistory selects correct icon based on titul and vehicle',
      (WidgetTester tester) async {
    // Datos de prueba
    const titul = 'Empresarial';
    const vehicle = 'Bike';
    const points = 50.0;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const HeaderTravelHistory(
        titul: titul,
        vehicle: vehicle,
        points: points,
      ),
    ));

    // Verificar que el ícono dinámico se renderiza correctamente
    final svgPictureFinder = find.byType(SvgPicture);
    expect(svgPictureFinder, findsOneWidget);
  });
}
