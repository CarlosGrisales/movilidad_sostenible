import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BuildContext testContext;
  TestWidgetsFlutterBinding.ensureInitialized();
  Widget makeTestableWidget({Widget? child, Widget? page3}) {
    return MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routes: {
        'page1': (context) => SizedBox(
              child: ElevatedButton(
                  key: const Key('page1'),
                  onPressed: () {
                    Navigator.pushNamed(context, 'page2');
                  },
                  child: const Text('Page 1')),
            ),
        'page2': (context) => SizedBox(
              child: ElevatedButton(
                  key: const Key('page2'),
                  onPressed: () {
                    Navigator.pushNamed(context, 'page3');
                  },
                  child: const Text('Page 2')),
            ),
        'page3': (context) => SizedBox(
              key: const Key('page3'),
              child: page3,
            ),
      },
      home: Scaffold(body: Builder(builder: (context) {
        testContext = context;
        return SizedBox(
          child: ElevatedButton(
            key: const Key('test_widget'),
            onPressed: () {
              Navigator.pushNamed(context, 'page1');
            },
            child: const Text('Test Button'),
          ),
        );
      })),
    );
  }

  testWidgets(' instance can be created', (tester) async {
    await tester.pumpWidget(makeTestableWidget());
    final redeemPointsDialog = RedeemPointsDialog(context: testContext);
    expect(redeemPointsDialog, isA<RedeemPointsDialog>());
  });

  testWidgets('prizeRedeemCorrectlyDialog shows dialog', (tester) async {
    await tester
        .pumpWidget(makeTestableWidget(page3: Builder(builder: (context) {
      return SizedBox(
        child: ElevatedButton(
          key: const Key('test_page3'),
          onPressed: () {
            RedeemPointsDialog(context: context).prizeRedeemCorrectlyDialog(
              title: 'Test Title',
              description: 'Test Description',
              telecommuting: 'Remote Work',
            );
          },
          child: const Text('Test Button'),
        ),
      );
    })));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('test_widget')), findsOneWidget);
    await tester.tap(find.byKey(const Key('test_widget')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('page1')), findsOneWidget);
    await tester.tap(find.byKey(const Key('page1')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('page2')), findsOneWidget);
    await tester.tap(find.byKey(const Key('page2')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('test_page3')), findsOneWidget);
    await tester.tap(find.byKey(const Key('test_page3')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('prizeRedeemCorrectlyDialog displays correctly', (tester) async {
    await tester.pumpWidget(makeTestableWidget());

    final redeemPointsDialog = RedeemPointsDialog(context: testContext);
    redeemPointsDialog.prizeRedeemCorrectlyDialog();
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('prizeRedeemErrorDialog shows dialog', (tester) async {
    await tester
        .pumpWidget(makeTestableWidget(page3: Builder(builder: (context) {
      return SizedBox(
        child: ElevatedButton(
          key: const Key('test_page3'),
          onPressed: () {
            RedeemPointsDialog(context: context).prizeRedeemErrorDialog(
              title: 'Test Title',
              description: 'Test Description',
            );
          },
          child: const Text('Test Button'),
        ),
      );
    })));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('test_widget')), findsOneWidget);
    await tester.tap(find.byKey(const Key('test_widget')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('page1')), findsOneWidget);
    await tester.tap(find.byKey(const Key('page1')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('page2')), findsOneWidget);
    await tester.tap(find.byKey(const Key('page2')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('test_page3')), findsOneWidget);
    await tester.tap(find.byKey(const Key('test_page3')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('pprizeRedeemErrorDialog displays correctly', (tester) async {
    await tester.pumpWidget(makeTestableWidget());

    final redeemPointsDialog = RedeemPointsDialog(context: testContext);
    redeemPointsDialog.prizeRedeemErrorDialog();
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
  });
}
