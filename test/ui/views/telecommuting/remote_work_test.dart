import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/routes/trip_teleworking_controller.dart';
import 'package:appimotion_plus/models/trips/trip_indicators_result.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work_report.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_remote_work_shedule.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/customtime_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'remote_work_test.mocks.dart';

@GenerateMocks([TeleworkingTripController, CustomNavigator])
void main() {
  final mockTripController = MockTeleworkingTripController();

  final mockNavigator = MockCustomNavigator();

  const channel = MethodChannel('flutter_timezone');

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (methodCall) async =>
          methodCall.method == 'getLocalTimezone' ? '42' : null,
    );
  });

  tearDown(() {
    reset(mockTripController);
    reset(mockNavigator);
  });

  Widget appMock([Widget? child]) {
    return ProviderScope(
        overrides: [
          tripTeleworkingControllerProvider
              .overrideWithValue(mockTripController),
          customNavigatorProvider.overrideWithValue(mockNavigator),
        ],
        child: Consumer(builder: (context, ref, _) {
          return MaterialApp(
            title: 'Appimotion Plus',
            locale: const Locale('en'),
            navigatorKey: ref.watch(navigatorKeyProvider),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              primarySwatch: Colors.blue,
              textTheme: Theme.of(context).textTheme,
            ),
            home: child ?? const RemoteWork(),
          );
        }));
  }

  testWidgets('RemoteWorkList displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();
    when(mockTripController.cancelTeleworkingController(any))
        .thenAnswer((_) async => true);
    when(mockNavigator.push(any)).thenAnswer((_) {});
    when(mockTripController.finishTeleworkingController(any, any)).thenAnswer(
        (_) async => TripIndicators(
            indicatorsResult: IndicatorsResult(
                tripDuration: 1,
                points: 0,
                kilometres: 0,
                co2: 0,
                cost: 0,
                fuel: 0,
                pm25: 0,
                nox: 0,
                tripValidated: false,
                tripType: ''),
            message: ''));
    when(mockTripController.getListTeleworkingController())
        .thenAnswer((_) async => [
              {
                'id': '1',
                'dateTimeStart': '30/06/2025 08:00:00',
                'dateTimeEnd': '01/07/2025 16:00:00',
                'status': 'active',
              },
            ]);
    expect(find.byIcon(Icons.remove_red_eye), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove_red_eye));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('cancel_trip_button')));
    await tester.tap(find.byKey(const Key('cancel_trip_button')));
    await tester.pumpAndSettle();
    verify(mockTripController.cancelTeleworkingController('1')).called(1);
    await tester.ensureVisible(find.byKey(const Key('finish_trip_button')));
    await tester.tap(find.byKey(const Key('finish_trip_button')));
    await tester.pumpAndSettle();
  });

  testWidgets('RemoteWorkList finishes correctly', (WidgetTester tester) async {
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    when(mockNavigator.push(any)).thenAnswer((_) {});
    when(mockTripController.finishTeleworkingController(any, any)).thenAnswer(
        (_) async => TripIndicators(
            indicatorsResult: IndicatorsResult(
                tripDuration: 1,
                points: 0,
                kilometres: 0,
                co2: 0,
                cost: 0,
                fuel: 0,
                pm25: 0,
                nox: 0,
                tripValidated: false,
                tripType: ''),
            message: ''));
    when(mockTripController.getListTeleworkingController())
        .thenAnswer((_) async => [
              {
                'id': '1',
                'dateTimeStart': '29/06/2025 08:00:00',
                'dateTimeEnd': '29/06/2025 16:00:00',
                'status': 'active',
              },
            ]);
    expect(find.byIcon(Icons.remove_red_eye), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove_red_eye));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('finish_trip_button')));
    await tester.tap(find.byKey(const Key('finish_trip_button')));
    await tester.pumpAndSettle();
    verify(mockTripController.finishTeleworkingController(any, any)).called(1);
  });

  testWidgets('RemoteWorkReport displays correctly',
      (WidgetTester tester) async {
    when(mockTripController.getpointsController()).thenAnswer((_) async => 100);
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    when(mockTripController.createTeleworkingController(
            dateTimeEnd: anyNamed('dateTimeEnd'),
            dateTimeStart: anyNamed('dateTimeStart'),
            fechaActual: anyNamed('fechaActual'),
            timeZone: anyNamed('timeZone'),
            totalHours: anyNamed('totalHours'),
            tripDuration: anyNamed('tripDuration'),
            tripType: anyNamed('tripType'),
            startTime: anyNamed('startTime'),
            endTime: anyNamed('endTime')))
        .thenAnswer((_) async => {});

    expect(find.byType(ElevatedButton), findsOneWidget);
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('remote_work_button')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(Checkbox));
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.byType(RemoteWorkSchedule), findsOneWidget);
  });

  testWidgets('RemoteWorkReport displays correctly submit button',
      (WidgetTester tester) async {
    when(mockTripController.getpointsController()).thenAnswer((_) async => 100);

    when(mockTripController.createTeleworkingController(
            dateTimeEnd: anyNamed('dateTimeEnd'),
            dateTimeStart: anyNamed('dateTimeStart'),
            fechaActual: anyNamed('fechaActual'),
            timeZone: anyNamed('timeZone'),
            totalHours: anyNamed('totalHours'),
            tripDuration: anyNamed('tripDuration'),
            tripType: anyNamed('tripType'),
            startTime: anyNamed('startTime'),
            endTime: anyNamed('endTime')))
        .thenAnswer((_) async => {});
    await tester.pumpWidget(appMock(const RemoteWorkReport()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('start_time_picker')));

    await tester.pumpAndSettle();
    final startPicker = find.descendant(
      of: find.byKey(const Key('start_time_picker')),
      matching: find.byType(CupertinoDatePicker),
    );
    final startDatePicker = tester.widget<CupertinoDatePicker>(startPicker);
    final startMockDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      15,
      30,
    );
    startDatePicker.onDateTimeChanged(startMockDateTime);
    await tester.pumpAndSettle();
    final endPicker = find.descendant(
      of: find.byKey(const Key('end_time_picker')),
      matching: find.byType(CupertinoDatePicker),
    );
    final endDatePicker = tester.widget<CupertinoDatePicker>(endPicker);
    final endMockDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      16,
      30,
    );

    endDatePicker.onDateTimeChanged(endMockDateTime);
    await tester.pumpAndSettle();
    expect(find.byType(CustomTimePicker), findsNWidgets(2));
    expect(find.byType(RemoteWorkSchedule), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.byType(RemoteWorkSchedule), findsOneWidget);

    await tester.tap(find.byKey(const Key('remote_work_button')));
    await tester.pumpAndSettle();
  });

  testWidgets('RemoteWorkReport displays error submit button',
      (WidgetTester tester) async {
    when(mockTripController.getpointsController()).thenAnswer((_) async => 100);

    when(mockTripController.createTeleworkingController(
            dateTimeEnd: anyNamed('dateTimeEnd'),
            dateTimeStart: anyNamed('dateTimeStart'),
            fechaActual: anyNamed('fechaActual'),
            timeZone: anyNamed('timeZone'),
            totalHours: anyNamed('totalHours'),
            tripDuration: anyNamed('tripDuration'),
            tripType: anyNamed('tripType'),
            startTime: anyNamed('startTime'),
            endTime: anyNamed('endTime')))
        .thenAnswer((_) async => {});
    await tester.pumpWidget(appMock(const RemoteWorkReport()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('start_time_picker')));

    await tester.pumpAndSettle();
    final startPicker = find.descendant(
      of: find.byKey(const Key('start_time_picker')),
      matching: find.byType(CupertinoDatePicker),
    );
    final startDatePicker = tester.widget<CupertinoDatePicker>(startPicker);
    final startMockDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      16,
      30,
    );
    startDatePicker.onDateTimeChanged(startMockDateTime);
    await tester.pumpAndSettle();
    final endPicker = find.descendant(
      of: find.byKey(const Key('end_time_picker')),
      matching: find.byType(CupertinoDatePicker),
    );
    final endDatePicker = tester.widget<CupertinoDatePicker>(endPicker);
    final endMockDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      15,
      30,
    );

    endDatePicker.onDateTimeChanged(endMockDateTime);
    await tester.pumpAndSettle();
    expect(find.byType(CustomTimePicker), findsNWidgets(2));
    expect(find.byType(RemoteWorkSchedule), findsOneWidget);

    await tester.tap(find.byKey(const Key('remote_work_button')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('RemoteWork reset hourt field', (WidgetTester tester) async {
    when(mockTripController.getpointsController()).thenAnswer((_) async => 100);
    await tester.pumpWidget(appMock(const RemoteWorkReport()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('rest_hours_field')));
    await tester.enterText(find.byKey(const Key('rest_hours_field')), '2');
    await tester.pumpAndSettle();
  });
}
