import 'package:app_settings/app_settings_platform_interface.dart';
import 'package:app_settings/src/app_settings_panel_type.dart';
import 'package:app_settings/src/app_settings_type.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAppSettingsPlatform
    with MockPlatformInterfaceMixin
    implements AppSettingsPlatform {
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<void> openAppSettings(
      {AppSettingsType type = AppSettingsType.settings,
      bool asAnotherTask = false}) {
    return Future.value();
  }

  @override
  Future<void> openAppSettingsPanel(AppSettingsPanelType type) {
    return Future.value();
  }
}

void main() {
  setUpAll(TestWidgetsFlutterBinding.ensureInitialized);
  AppSettingsPlatform.instance;
  late BuildContext testContext;

  Widget buildTestWidget(Widget child) {
    return MaterialApp(
      home: Scaffold(body: Builder(builder: (context) {
        testContext = context;
        return child;
      })),
      routes: {
        '/default': (context) => const SizedBox(key: Key('default')),
        NavigationBarView.routeName: (context) => const SizedBox(
              key: Key('navigation_bar_view'),
            )
      },
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],
    );
  }

  group('showDialog errorAlert', () {
    testWidgets('displays error message when called',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.errorAlert();
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets(
        'displays error message when called title, message and passenger',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.errorAlert(
          title: 'Error', description: 'An error occurred', passenger: true);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets('displays error is location', (WidgetTester tester) async {
      MockAppSettingsPlatform fakePlatform = MockAppSettingsPlatform();
      AppSettingsPlatform.instance = fakePlatform;
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.errorAlert(isForLocation: true);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('displays error with getUser', (WidgetTester tester) async {
      const getUser = GetUserModel(
          name: 'name', lastName: 'lastName', position: 'position');

      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.errorAlert(
        getUser: getUser,
      );
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);

      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });
  });

  group('confirmAlert ', () {
    testWidgets('displays confirmation dialog when called',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.confirmAlert(
          content: 'Are you sure?',
          onFirstButtonPressed: () {
            Navigator.of(testContext).pop();
          },
          onSecondButtonPressed: () {});
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
    });
  });

  group('showDialog  approvedAlert', () {
    testWidgets('displays approved message when called',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.approvedAlert();
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets('displays approved messaged with title and description',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.approvedAlert(
          title: 'Success',
          description: 'Your action was successful',
          onPressed: () {});
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets('displays approved messaged with telecommuting != 0',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.approvedAlert(
          title: 'Success',
          description: 'Your action was successful',
          telecommuting: '-1',
          onPressed: () {});
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets('displays approved messaged with telecommuting == 0',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(SizedBox(
          key: const Key('test'),
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(testContext, '/default');
            },
            child: const Text('Test Button'),
          ))));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('test')), findsOneWidget);
      await tester.tap(find.byKey(const Key('test')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('default')), findsOneWidget);
      final dialog = CustomDialogs(context: testContext);
      dialog.approvedAlert(
        title: 'Success',
        description: 'Your action was successful',
        telecommuting: '0',
      );
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('test')), findsOneWidget);
    });
  });

  group('versionAlert', () {
    testWidgets('displays version alert when called',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.versionAlert();
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      //await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    });

    testWidgets('displays version alert with title and description',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTestWidget(const SizedBox()));
      await tester.pumpAndSettle();

      final dialog = CustomDialogs(context: testContext);
      dialog.versionAlert(
          title: 'Update Available',
          description: 'A new version is available for download');
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
      await tester.pumpAndSettle();
    });
  });
}
