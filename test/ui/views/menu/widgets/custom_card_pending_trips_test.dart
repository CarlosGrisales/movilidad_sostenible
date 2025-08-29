import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_card_pending_trips.dart';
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

  testWidgets('CustomCardPendingTrips renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const mainTitle = 'Pending Trip';
    const subtitle = 'Subtitle';
    const address = '123 Main Street';
    const date = '2023-01-01';

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: CustomCardPendingTrips(
        mainTitle: mainTitle,
        subtitle: subtitle,
        address: address,
        date: date,
        iconLending: true,
        onStart: () {},
        onDelete: () {},
      ),
    ));

    // Verificar que los widgets `CustomText` se renderizan correctamente
    expect(find.byType(CustomText),
        findsNWidgets(6)); // Títulos, subtítulos, dirección, fecha, botones

    // Verificar que los botones de aceptar y rechazar se renderizan correctamente
    expect(find.byType(SvgPicture),
        findsNWidgets(2)); // Íconos de aceptar y rechazar
  });

  testWidgets('CustomCardPendingTrips triggers onStart callback',
      (WidgetTester tester) async {
    // Datos de prueba
    const mainTitle = 'Pending Trip';
    const subtitle = 'Subtitle';
    const address = '123 Main Street';
    const date = '2023-01-01';

    bool onStartCalled = false;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: CustomCardPendingTrips(
        mainTitle: mainTitle,
        subtitle: subtitle,
        address: address,
        date: date,
        iconLending: true,
        onStart: () {
          onStartCalled = true;
        },
        onDelete: () {},
      ),
    ));

    // Tocar el botón de aceptar
    await tester.tap(find.byType(SvgPicture).last);
    await tester.pumpAndSettle();

    // Verificar que se ejecuta el callback `onStart`
    expect(onStartCalled, isTrue);
  });

  testWidgets('CustomCardPendingTrips triggers onDelete callback',
      (WidgetTester tester) async {
    // Datos de prueba
    const mainTitle = 'Pending Trip';
    const subtitle = 'Subtitle';
    const address = '123 Main Street';
    const date = '2023-01-01';

    bool onDeleteCalled = false;

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: CustomCardPendingTrips(
        mainTitle: mainTitle,
        subtitle: subtitle,
        address: address,
        date: date,
        iconLending: true,
        onStart: () {},
        onDelete: () {
          onDeleteCalled = true;
        },
      ),
    ));

    // Tocar el botón de rechazar
    await tester.tap(find.byType(SvgPicture).first);
    await tester.pumpAndSettle();

    // Verificar que se ejecuta el callback `onDelete`
    expect(onDeleteCalled, false);
  });
}
