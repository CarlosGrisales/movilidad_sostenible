import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  late AppLocalizations localizations;

  Widget createTestApp(Locale locale) {
    return ProviderScope(
      child: Consumer(builder: (context, ref, _) {
        return MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          navigatorKey: ref.watch(navigatorKeyProvider),
          supportedLocales: const [
            Locale('en'),
            Locale('es'),
          ],
          locale: locale,
          home: Scaffold(
              body: TextButton(
                  onPressed: () {
                    localizations = ref.read(appLocalizationsProvider);
                  },
                  child: Text('Locale: ${locale.languageCode}'))),
        );
      }),
    );
  }

  testWidgets(
      'appLocalizationsProvider should return AppLocalizations en instance',
      (WidgetTester tester) async {
    await tester.pumpWidget(createTestApp(const Locale('en')));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    expect(find.text('Locale: en'), findsOneWidget);
    expect(localizations, isA<AppLocalizations>());
  });

  testWidgets(
      'appLocalizationsProvider should return AppLocalizations es instance',
      (WidgetTester tester) async {
    await tester.pumpWidget(createTestApp(const Locale('es')));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    expect(find.text('Locale: es'), findsOneWidget);
    expect(localizations, isA<AppLocalizations>());
  });
}
