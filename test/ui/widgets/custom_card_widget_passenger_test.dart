import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_card_widget_passenger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  Widget makeTestableWidget(Widget child) {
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

  testWidgets(
      'CustomCardWidgetPassenger renders header, body, details and button',
      (WidgetTester tester) async {
    bool pressed = false;

    await tester.pumpWidget(makeTestableWidget(CustomCardWidgetPassenger(
      header: const Text('Header', key: Key('header')),
      headerheight: 30,
      headerwidth: 100,
      body: const Text('Body', key: Key('body')),
      bodyheight: 40,
      bodywidth: 120,
      details: const Text('Details', key: Key('details')),
      detailsheight: 20,
      detailswidth: 80,
      onPressed: () {
        pressed = true;
      },
    )));

    expect(find.byType(Card), findsOneWidget);
    expect(find.byKey(const Key('header')), findsOneWidget);
    expect(find.byKey(const Key('body')), findsOneWidget);
    expect(find.byKey(const Key('details')), findsOneWidget);

    expect(find.byType(Image), findsOneWidget);

    expect(find.byType(CustomButtonForm), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(pressed, isTrue);
  });

  testWidgets(
      'CustomButtonForm renders with correct properties and triggers onPressed',
      (WidgetTester tester) async {
    bool pressed = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: CustomButtonForm(
          height: 40,
          width: 100,
          colorButton: Colors.red,
          buttonText: 'Test Button',
          textColor: Colors.white,
          onPressed: () {
            pressed = true;
          },
        ),
      ),
    ));

    final button = find.byType(ElevatedButton);
    expect(button, findsOneWidget);
    expect(find.text('Test Button'), findsOneWidget);

    await tester.tap(button);
    expect(pressed, isTrue);
  });

  testWidgets('CustomButtonForm disables button when onPressed is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: CustomButtonForm(
          height: 40,
          width: 100,
          colorButton: Colors.red,
          buttonText: 'Disabled',
          textColor: Colors.white,
          onPressed: null,
        ),
      ),
    ));

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });
}
