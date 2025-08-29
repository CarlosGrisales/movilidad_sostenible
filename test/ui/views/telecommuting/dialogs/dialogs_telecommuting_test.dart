import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_pop_up_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/telecommuting/dialogs/dialogs_telecommuting.dart';

void main() {
  late BuildContext testContext;
  TestWidgetsFlutterBinding.ensureInitialized();
  Widget makeTestableWidget([Widget? child]) {
    return MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routes: {
        '/default_route': (context) =>
            SizedBox(key: const Key('default_route'), child: child),
      },
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Builder(builder: (context) {
        testContext = context;
        return const SizedBox(
          key: Key('test_widget'),
        );
      })),
    );
  }

  testWidgets('DialogsTelecommuting instance can be created', (tester) async {
    await tester.pumpWidget(makeTestableWidget());
    final dialogsTelecommuting = DialogsTelecommuting(testContext);
    expect(dialogsTelecommuting, isA<DialogsTelecommuting>());
  });

  testWidgets('showTelecommutingCreate shows dialog with correct data',
      (tester) async {
    await tester.pumpWidget(makeTestableWidget(
      Builder(builder: (context) {
        return ElevatedButton(
          key: const Key('show_dialog_button'),
          onPressed: () {
            final dialogsTelecommuting = DialogsTelecommuting(context);
            dialogsTelecommuting.showTelecommutingCreate(
              '12:00 PM',
              const TimeOfDay(hour: 9, minute: 0),
              const TimeOfDay(hour: 5, minute: 0),
            );
          },
          child: const Text('Show Dialog'),
        );
      }),
    ));
    await tester.pumpAndSettle();
    Navigator.pushNamed(testContext, '/default_route');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('default_route')), findsOneWidget);

    await tester.tap(find.byKey(const Key('show_dialog_button')));
    await tester.pumpAndSettle();

    expect(find.byType(RoundPopupDialog), findsOneWidget);
    await tester.tap(find.byKey(const Key('custom_pop_up_on_pressed')));
    await tester.pumpAndSettle();
    expect(find.byType(RoundPopupDialog), findsNothing);
    expect(find.byKey(const Key('test_widget')), findsOneWidget);
  });
}
