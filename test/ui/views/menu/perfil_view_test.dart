import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/ui/views/menu/edit_profile_first_view.dart';
import 'package:appimotion_plus/ui/views/menu/perfil_view.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_content_formulario_perfil.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'perfil_view_test.mocks.dart';

@GenerateMocks([RegisterUserController])
void main() {
  late MockRegisterUserController mockRegisterUserController;

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        registerUserControllerProvider
            .overrideWithValue(mockRegisterUserController),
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
        home: child ?? const ProfileView(),
      ),
    );
  }

  testWidgets('ProfileView shows error message when errorMessage is set',
      (WidgetTester tester) async {
    // Mock the controller to throw an error
    when(mockRegisterUserController.getUserProfileMobile())
        .thenThrow(Exception('Error al cargar el perfil'));

    // Render the widget
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    // Verify that the error message widget is shown
    expect(find.byType(CustomText),
        findsOneWidget); // Error message is a CustomText widget
  });

  testWidgets('ProfileView navigates to EditProfileView on edit button press',
      (WidgetTester tester) async {
    // Mock profile data
    final mockProfile = UserProfile(
      id: '1',
      isAdministrator: true,
      isUser: true,
      creationDate: '2023-01-01',
      client: Client(
        clientId: 'client1',
        socialReason: 'Client Social Reason',
      ),
      vehicles: [],
      usualTransportation: UsualTransportation(
        transportationId: 'transport1',
        transportationName: 'Car',
      ),
      clientHeadquarters: HeadquartersModel(
        headquartersId: 'hq1',
        headquartersName: 'Main Office',
        areas: [
          AreaModel(
            areaId: 'area1',
            areaName: 'IT Department',
            isActive: true,
          ),
          AreaModel(
            areaId: 'area2',
            areaName: 'HR Department',
            isActive: true,
          ),
        ],
        headquartersZone: HeadquarterZoneModel(
          zoneId: 'zone1',
          country: 'Country 1',
          countryState: CountryState(
            stateId: 'state1',
            state: 'State 1',
            cities: CityModel(
              cityId: 'city1',
              cityName: 'City 1',
            ),
          ),
        ),
      ),
      userZone: HeadquarterZoneModel(
        zoneId: 'zone2',
        country: 'Country 2',
        countryState: CountryState(
          stateId: 'state2',
          state: 'State 2',
          cities: CityModel(
            cityId: 'city2',
            cityName: 'City 2',
          ),
        ),
      ),
      genderUser: GenderUser(
        genderUserId: 'gender1',
        name: 'Male',
        urlIcon: 'https://example.com/icon.png',
      ),
      email: 'john.doe@example.com',
      userName: 'John Doe',
      userLastname: 'Doe',
      isOperator: false,
      daysWorkWeek: ['Monday', 'Tuesday'],
      address: '123 Main St',
      birthDate: '01/01/1990 00:00:00',
      telephoneNumber: '123456789',
      language: 'en',
      telephonePrefix: '+1',
    );

    // Mock the controller response
    when(mockRegisterUserController.getUserProfileMobile())
        .thenAnswer((_) async => mockProfile);

    // Render the widget
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    // Tap the edit button using the Key
    final editButton = find.byKey(const Key('editProfileButton'));
    expect(editButton, findsOneWidget); // Verifica que el botón esté presente
    await tester.tap(editButton);
    await tester.pumpAndSettle();

    // Verify navigation to EditProfileView
    expect(find.byType(EditProfileView), findsOneWidget);
  });

  testWidgets('ProfileView shows profile data when loaded successfully',
      (WidgetTester tester) async {
    // Mock profile data
    final mockProfile = UserProfile(
      id: '1',
      isAdministrator: true,
      isUser: true,
      creationDate: '2023-01-01',
      client: Client(
        clientId: 'client1',
        socialReason: 'Client Social Reason',
      ),
      vehicles: [],
      usualTransportation: UsualTransportation(
        transportationId: 'transport1',
        transportationName: 'Car',
      ),
      clientHeadquarters: HeadquartersModel(
        headquartersId: 'hq1',
        headquartersName: 'Main Office',
        areas: [
          AreaModel(
            areaId: 'area1',
            areaName: 'IT Department',
            isActive: true,
          ),
          AreaModel(
            areaId: 'area2',
            areaName: 'HR Department',
            isActive: true,
          ),
        ],
        headquartersZone: HeadquarterZoneModel(
          zoneId: 'zone1',
          country: 'Country 1',
          countryState: CountryState(
            stateId: 'state1',
            state: 'State 1',
            cities: CityModel(
              cityId: 'city1',
              cityName: 'City 1',
            ),
          ),
        ),
      ),
      userZone: HeadquarterZoneModel(
        zoneId: 'zone2',
        country: 'Country 2',
        countryState: CountryState(
          stateId: 'state2',
          state: 'State 2',
          cities: CityModel(
            cityId: 'city2',
            cityName: 'City 2',
          ),
        ),
      ),
      genderUser: GenderUser(
        genderUserId: 'gender1',
        name: 'Male',
        urlIcon: 'https://example.com/icon.png',
      ),
      email: 'john.doe@example.com',
      userName: 'John Doe',
      userLastname: 'Doe',
      isOperator: false,
      daysWorkWeek: ['Monday', 'Tuesday'],
      address: '123 Main St',
      birthDate: '01/01/1990 00:00:00',
      telephoneNumber: '123456789',
      language: 'en',
      telephonePrefix: '+1',
    );

    // Mock the controller response
    when(mockRegisterUserController.getUserProfileMobile())
        .thenAnswer((_) async => mockProfile);

    // Render the widget
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    // Verify that the main widgets are displayed
    expect(find.byType(AppBar), findsOneWidget); // AppBar is present
    expect(
        find.byType(ContentFormularioWidget), findsNWidgets(10)); // 10 fields
    expect(find.byType(SingleChildScrollView),
        findsOneWidget); // Scrollable content
    expect(
        find.byType(IconButton), findsWidgets); // Back button and edit button
  });
}
