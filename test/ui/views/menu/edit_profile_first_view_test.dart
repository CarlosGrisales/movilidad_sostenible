import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/manegement/headquarter_controller.dart';
import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/ui/views/menu/edit_profile_first_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'edit_profile_first_view_test.mocks.dart';

@GenerateMocks([
  RegisterUserController,
  SuperAdminController,
  HeadquarterController,
])
void main() {
  late MockRegisterUserController mockRegisterUserController;
  late MockSuperAdminController mockSuperAdminController;
  late MockHeadquarterController mockHeadquarterController;

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
    mockSuperAdminController = MockSuperAdminController();
    mockHeadquarterController = MockHeadquarterController();
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        registerUserControllerProvider
            .overrideWithValue(mockRegisterUserController),
        superAdminControllerProvider
            .overrideWithValue(mockSuperAdminController),
        headquarterControllerProvider
            .overrideWithValue(mockHeadquarterController),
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
        home: child ?? const EditProfileView(perfilData: null),
      ),
    );
  }

  testWidgets('EditProfileView renders correctly', (WidgetTester tester) async {
    // Mock data
    final mockUserProfile = UserProfile(
      id: '1',
      userName: 'John',
      userLastname: 'Doe',
      telephoneNumber: '123456789',
      telephonePrefix: '+1',
      birthDate: '01/01/1990',
      address: '123 Main St',
      daysWorkWeek: ['Mo', 'Tu'],
      client: Client(clientId: '123', socialReason: 'Test Client'),
      clientHeadquarters: HeadquartersModel(
        headquartersId: '1',
        headquartersName: 'HQ1',
        areas: [AreaModel(areaId: '1', areaName: 'Area 1')],
        headquartersZone: HeadquarterZoneModel(
          zoneId: '1',
          countryState: CountryState(
            stateId: '1',
            cities: CityModel(cityId: '1', cityName: 'City 1'),
            state: '',
          ),
          country: '',
        ),
      ),
      genderUser: GenderUser(
        genderUserId: '1',
        name: 'Male',
        urlIcon: 'http://example.com/icon.png',
      ),
      usualTransportation: UsualTransportation(
        transportationId: '1',
        transportationName: 'Car',
      ),
      userZone: HeadquarterZoneModel(
        zoneId: '1',
        countryState: CountryState(
          stateId: '1',
          cities: CityModel(cityId: '1', cityName: 'City 1'),
          state: '',
        ),
        country: '',
      ),
      email: 'john.doe@example.com',
      language: 'en',
    );

    // Mock responses
    when(mockSuperAdminController.prefixVerificationController())
        .thenAnswer((_) async => [
              const PrefixModel(prefix: '+1', country: 'US', id: '1'),
              const PrefixModel(prefix: '+44', country: 'UK', id: '44'),
            ]);
    when(mockSuperAdminController.genderVerifyController())
        .thenAnswer((_) async => [
              GenderModel('1', 'Male', 'http://example.com/icon.png', true),
              GenderModel('2', 'Female', '', true),
            ]);
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => [
              HeadquartersModel(
                headquartersId: '1',
                headquartersName: 'HQ1',
                areas: [AreaModel(areaId: '1', areaName: 'Area 1')],
                headquartersZone: HeadquarterZoneModel(
                  zoneId: '1',
                  countryState: CountryState(
                    stateId: '1',
                    cities: CityModel(cityId: '1', cityName: 'City 1'),
                    state: '',
                  ),
                  country: '',
                ),
              ),
            ]);

    // Render widget
    await tester.pumpWidget(appMock(
      child: EditProfileView(perfilData: mockUserProfile),
    ));

    // Wait for async operations
    await tester.pumpAndSettle();

    // Verify UI elements
    expect(
        find.byType(AppBar), findsOneWidget); // Verifica que exista un AppBar
    //expect(find.byType(CustomDropdown),findsWidgets); // Verifica que existan múltiples CustomDropdown
    expect(find.byType(CustomTextField),
        findsWidgets); // Verifica que existan múltiples CustomTextField
    expect(find.byType(SingleChildScrollView),
        findsOneWidget); // Verifica que exista un SingleChildScrollView
    expect(find.byType(Form), findsOneWidget); // Verifica que exista un Form
    expect(find.byType(IconButton), findsWidgets); //
  });

/*  testWidgets('EditProfileView updates dropdown values',
      (WidgetTester tester) async {
    // Mock data
    final mockUserProfile = UserProfile(
      id: '1',
      userName: 'John',
      userLastname: 'Doe',
      telephoneNumber: '123456789',
      telephonePrefix: '+1',
      birthDate: '01/01/1990',
      address: '123 Main St',
      daysWorkWeek: ['Mo', 'Tu'],
      client: Client(clientId: '123', socialReason: 'Test Client'),
      clientHeadquarters: HeadquartersModel(
        headquartersId: '1',
        headquartersName: 'HQ1',
        areas: [AreaModel(areaId: '1', areaName: 'Area 1')],
        headquartersZone: HeadquarterZoneModel(
          zoneId: '1',
          countryState: CountryState(
            stateId: '1',
            cities: CityModel(cityId: '1', cityName: 'City 1'),
            state: '',
          ),
          country: '',
        ),
      ),
      genderUser: GenderUser(
        genderUserId: '1',
        name: 'Male',
        urlIcon: 'http://example.com/icon.png',
      ),
      usualTransportation: UsualTransportation(
        transportationId: '1',
        transportationName: 'Car',
      ),
      userZone: HeadquarterZoneModel(
        zoneId: '1',
        countryState: CountryState(
          stateId: '1',
          cities: CityModel(cityId: '1', cityName: 'City 1'),
          state: '',
        ),
        country: '',
      ),
      email: 'john.doe@example.com',
      language: 'en',
    );

    // Mock responses
    when(mockSuperAdminController.prefixVerificationController())
        .thenAnswer((_) async => [
              const PrefixModel(prefix: '+1', country: 'US', id: '1'),
              const PrefixModel(prefix: '+44', country: 'UK', id: '44'),
            ]);
    when(mockSuperAdminController.genderVerifyController())
        .thenAnswer((_) async => [
              GenderModel('1', 'Male', '', true),
              GenderModel('2', 'Female', '', true),
            ]);
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => [
              HeadquartersModel(
                headquartersId: '1',
                headquartersName: 'HQ1',
                areas: [AreaModel(areaId: '1', areaName: 'Area 1')],
                headquartersZone: HeadquarterZoneModel(
                  zoneId: '1',
                  countryState: CountryState(
                    stateId: '1',
                    cities: CityModel(cityId: '1', cityName: 'City 1'),
                    state: '',
                  ),
                  country: '',
                ),
              ),
            ]);

    // Render widget
    await tester.pumpWidget(appMock(
      child: EditProfileView(perfilData: mockUserProfile),
    ));

    // Wait for async operations
    await tester.pumpAndSettle();

    // Interact with dropdowns
    // await tester.tap(find.byType(CustomDropdown).first);
    //await tester.pumpAndSettle();
    await tester.tap(find.text('+44').last);
    await tester.pumpAndSettle();

    // Verify dropdown value is updated
    expect(find.text('+44'), findsOneWidget);
  });*/
}
