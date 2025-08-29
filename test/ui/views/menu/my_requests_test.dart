import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/trips/tripshared_users_applicants_model.dart';
import 'package:appimotion_plus/ui/views/menu/my_requests.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/widgets/custom_cardwith_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'my_requests_test.mocks.dart';

@GenerateMocks([SharedTripController])
void main() {
  late MockSharedTripController mockSharedTripController;

  setUp(() {
    mockSharedTripController = MockSharedTripController();
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  tearDown(() {
    reset(mockSharedTripController);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        sharedTripControllerProvider
            .overrideWithValue(mockSharedTripController),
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
        home: child ?? const MyRequests(),
      ),
    );
  }

  testWidgets('renders AppBar and ListView.builder',
      (WidgetTester tester) async {
    // Mock data
    final mockData = [
      TripsharedUsersApplicants(
        userName: 'John Doe',
        currentAddress: 'Address 1',
        finalAddress: 'Address 2',
        userId: '1',
        tripSharedId: '123',
        state: 'Active',
        telephone: '123456789',
        email: 'john.doe@example.com',
        meetingPoint: MeetingPoints(
          latitude: 10.0,
          longitude: 20.0,
          adress: 'Meeting Point 1',
        ),
      ),
      TripsharedUsersApplicants(
        userName: 'Jane Doe',
        currentAddress: 'Address 3',
        finalAddress: 'Address 4',
        userId: '2',
        tripSharedId: '456',
        state: 'Active',
        telephone: '987654321',
        email: 'jane.doe@example.com',
        meetingPoint: MeetingPoints(
          latitude: 30.0,
          longitude: 40.0,
          adress: 'Meeting Point 2',
        ),
      ),
    ];

    // Mock the controller response
    when(mockSharedTripController.getTripSharedUsersApplicantsController())
        .thenAnswer((_) async => mockData);

    // Render the widget
    await tester.pumpWidget(appMock());

    // Wait for the widget to build
    await tester.pumpAndSettle();

    // Verify AppBar is present
    expect(find.byType(Scaffold), findsOneWidget);

    // Verify ListView.builder is present
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('navigates back when back button is pressed',
      (WidgetTester tester) async {
    // Render the widget
    await tester.pumpWidget(appMock());

    // Wait for the widget to build
    await tester.pumpAndSettle();

    // Tap the back button
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // Verify that the Navigator popped
    expect(find.byType(MyRequests), findsNothing);
  });

  testWidgets('hides items with state "Cancelada"',
      (WidgetTester tester) async {
    // Mock data
    final mockData = [
      TripsharedUsersApplicants(
        userName: 'John Doe',
        currentAddress: 'Address 1',
        finalAddress: 'Address 2',
        userId: '1',
        tripSharedId: '123',
        state: 'Cancelada',
        telephone: '123456789',
        email: 'john.doe@example.com',
        meetingPoint: MeetingPoints(
          latitude: 10.0,
          longitude: 20.0,
          adress: 'Meeting Point 1',
        ),
      ),
      TripsharedUsersApplicants(
        userName: 'Jane Doe',
        currentAddress: 'Address 3',
        finalAddress: 'Address 4',
        userId: '2',
        tripSharedId: '456',
        state: 'Active',
        telephone: '987654321',
        email: 'jane.doe@example.com',
        meetingPoint: MeetingPoints(
          latitude: 30.0,
          longitude: 40.0,
          adress: 'Meeting Point 2',
        ),
      ),
    ];

    // Mock the controller response
    when(mockSharedTripController.getTripSharedUsersApplicantsController())
        .thenAnswer((_) async => mockData);

    // Render the widget
    await tester.pumpWidget(appMock());

    // Wait for the widget to build
    await tester.pumpAndSettle();

    // Verify that only the active item is visible
    expect(find.byType(CustomCardWithButtons), findsOneWidget);
  });
}
