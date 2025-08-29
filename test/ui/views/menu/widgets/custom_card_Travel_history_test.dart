import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_card_Travel_history.dart';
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

  testWidgets('CustomCardTravelHistory renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const header = Text('Header');
    const body = Text('Body');
    const details = Text('Details');

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const CustomCardTravelHistory(
        header: header,
        body: body,
        details: details,
      ),
    ));

    // Verificar que los widgets principales se renderizan correctamente
    expect(find.byType(Card),
        findsOneWidget); // Verificar que se renderiza la tarjeta
    expect(find.byType(Text), findsNWidgets(2)); // Header, Body y Details
    expect(find.byType(CustomText), findsOneWidget); // Texto de "tripDetails"
    expect(find.byType(Icon), findsOneWidget); // Icono de expandir/contraer
  });

  testWidgets('CustomCardTravelHistory toggles details visibility',
      (WidgetTester tester) async {
    // Datos de prueba
    const header = Text('Header');
    const body = Text('Body');
    const details = Text('Details');

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const CustomCardTravelHistory(
        header: header,
        body: body,
        details: details,
      ),
    ));

    // Verificar que los detalles no están visibles inicialmente
    expect(find.text('Details'), findsNothing);

    // Tocar el botón para expandir los detalles
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    // Verificar que los detalles ahora están visibles
    expect(find.text('Details'), findsOneWidget);

    // Tocar el botón para contraer los detalles
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    // Verificar que los detalles ya no están visibles
    expect(find.text('Details'), findsNothing);
  });
}
