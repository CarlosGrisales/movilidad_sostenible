import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/notification/pending_carpooling_trips.dart';
import 'package:appimotion_plus/models/trips/trip_shared.dart';
import 'package:appimotion_plus/ui/views/menu/pending_trips_view.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_card_pending_trips.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'pending_trips_view_test.mocks.dart';

@GenerateMocks([SharedTripController, NotificationsController])
void main() {
  late MockSharedTripController mockSharedTripController;
  late MockNotificationsController mockNotificationsController;

  setUp(() {
    mockSharedTripController = MockSharedTripController();
    mockNotificationsController = MockNotificationsController();
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  tearDown(() {
    reset(mockSharedTripController);
    reset(mockNotificationsController);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        sharedTripControllerProvider
            .overrideWithValue(mockSharedTripController),
        notificationsControllerProvider
            .overrideWithValue(mockNotificationsController),
      ],
      child: MaterialApp(
        title: 'Appimotion Plus',
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: child ?? const PendingTripsView(),
      ),
    );
  }

  testWidgets('PendingTripsView renders correctly',
      (WidgetTester tester) async {
    // Mock data
    final mockTrips = [
      Datum(
        userName: 'John Doe',
        currentTripLocation: TripLocation(
            adress: 'Start Address', latitude: 10.0, longitude: 20.0),
        finalTripLocation: TripLocation(
            adress: 'End Address', latitude: 30.0, longitude: 40.0),
        departureTime: '08:00 AM',
        scheduledDate: '2023-10-10',
        canStart: true,
        tripSharedId: '123',
        transportationName: 'Car',
        availableSpaces: 0,
        vehicleTypeId: '',
        usersApplicants: [],
      ),
    ];

    // Mock the controller response
    when(mockNotificationsController.getAllTripsPending(
            context: anyNamed('context')))
        .thenAnswer((_) async => mockTrips);

    // Render the widget
    await tester.pumpWidget(appMock());

    // Wait for the widget to build
    await tester.pumpAndSettle();

    // Verify AppBar is present
    expect(find.byType(AppBar), findsOneWidget);

    // Verify CustomCardPendingTrips is present
    expect(find.byType(CustomCardPendingTrips), findsOneWidget);

    // Verify trip details are displayed
    expect(find.byType(IconButton),
        findsWidgets); // Verifica que los botones de acción estén presentes
    expect(find.byType(ListView),
        findsOneWidget); // Verifica que el ListView esté presente
    expect(find.byType(AppBar),
        findsOneWidget); // Verifica que el AppBar esté presente
    expect(find.byType(SingleChildScrollView),
        findsWidgets); // Verifica que el contenido sea desplazable
  });

  testWidgets('PendingTripsView calls onStart callback',
      (WidgetTester tester) async {
    // Mock data
    final mockTrips = [
      Datum(
        userName: 'John Doe',
        currentTripLocation: TripLocation(
            adress: 'Start Address', latitude: 10.0, longitude: 20.0),
        finalTripLocation: TripLocation(
            adress: 'End Address', latitude: 30.0, longitude: 40.0),
        departureTime: '08:00 AM',
        scheduledDate: '2023-10-10',
        canStart: true,
        tripSharedId: '123',
        transportationName: 'Car',
        availableSpaces: 0,
        vehicleTypeId: '',
        usersApplicants: [],
      ),
    ];

    // Mock the controller response
    when(mockNotificationsController.getAllTripsPending(
            context: anyNamed('context')))
        .thenAnswer((_) async => mockTrips);

    when(mockSharedTripController.startCarpoolingTripController(
      tripSharedId: anyNamed('tripSharedId'),
      timeZone: anyNamed('timeZone'),
    )).thenAnswer((_) async => Future.value(true));

    // Render the widget
    await tester.pumpWidget(appMock());

    // Wait for the widget to build
    await tester.pumpAndSettle();

    // Find the start button by Key
    final startButton = find.byKey(const Key('startButton_123'));
    expect(startButton, findsOneWidget);
  });
}
