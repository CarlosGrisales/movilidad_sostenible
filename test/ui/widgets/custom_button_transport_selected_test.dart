import 'package:appimotion_plus/ui/widgets/custom_button_transport_selected.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../mocks/ui/widgets/localizations_deletate.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  Widget wrapWithMaterialApp(Widget child) {
    return MaterialApp(
      localizationsDelegates: const [
        TestLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: Scaffold(body: child),
    );
  }

  testWidgets('CustomButtonSelected displays correct text and points',
      (WidgetTester tester) async {
    bool pressed = false;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        CustomButtonSelected(
          buttonText: 'Bus',
          onPressed: () {
            pressed = true;
          },
          vehiclePoints: 42.0,
        ),
      ),
    );

    await tester.pumpAndSettle();

    final buttonWidgetText = find.byKey(const Key('buttonText'));
    expect(buttonWidgetText, findsOneWidget);

    final vehiclePointsText = find.byKey(const Key('vehiclePointsText'));
    expect(vehiclePointsText, findsOneWidget);

    final plusText = find.byKey(const Key('plusText'));
    expect(plusText, findsOneWidget);

    final pointsText = find.byKey(const Key('pointsText'));
    expect(pointsText, findsOneWidget);

    await tester.tap(find.byType(OutlinedButton));
    expect(pressed, isTrue);
  });

  testWidgets('CustomButtonSelected disables onPressed when null',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(
        const CustomButtonSelected(
          buttonText: 'Train',
          onPressed: null,
          vehiclePoints: 10,
        ),
      ),
    );

    await tester.pumpAndSettle();

    final button = tester.widget<OutlinedButton>(find.byType(OutlinedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('CustomButtonSelected shows icon and styles',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(
        CustomButtonSelected(
          buttonText: 'Metro',
          onPressed: () {},
          vehiclePoints: 5,
        ),
      ),
    );

    await tester.pumpAndSettle();

    final iconContainer = find.descendant(
      of: find.byType(OutlinedButton),
      matching: find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).color == Colors.blue,
      ),
    );
    expect(iconContainer, findsOneWidget);
  });
}
