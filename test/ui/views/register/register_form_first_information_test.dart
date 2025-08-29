import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/manegement/headquarter_controller.dart';
import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/ui/views/register/register_form_first_information.dart';
import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'register_form_first_information_test.mocks.dart';

@GenerateMocks(
    [RegisterUserController, SuperAdminController, HeadquarterController])
void main() {
  late MockRegisterUserController mockRegisterUserController;
  late MockSuperAdminController mockSuperAdminController;
  late MockHeadquarterController mockHeadquarterController;

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
    mockSuperAdminController = MockSuperAdminController();
    mockHeadquarterController = MockHeadquarterController();
  });

  tearDown(() {
    reset(mockRegisterUserController);
    reset(mockSuperAdminController);
    reset(mockHeadquarterController);
  });

  Widget appMock({Widget? child}) {
    return MediaQuery(
      data: const MediaQueryData(size: Size(360, 640)),
      child: ProviderScope(
          overrides: [
            registerUserControllerProvider
                .overrideWithValue(mockRegisterUserController),
            superAdminControllerProvider
                .overrideWithValue(mockSuperAdminController),
            headquarterControllerProvider
                .overrideWithValue(mockHeadquarterController),
          ],
          child: Consumer(builder: (context, ref, _) {
            deviceLanguage = 'en';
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
              home: child ?? const RegisterFirstInformation(email: 'email'),
            );
          })),
    );
  }

  testWidgets('RegisterFirstInformation widget test',
      (WidgetTester tester) async {
    when(mockSuperAdminController.prefixVerificationController())
        .thenAnswer((_) async => []);
    when(mockSuperAdminController.genderVerifyController())
        .thenAnswer((_) async => []);
    when(mockRegisterUserController.clientIdVerifyController(
            email: anyNamed('email')))
        .thenAnswer((_) async => {'clientId': '12345', 'userId': '67890'});

    await tester.pumpWidget(appMock());
    expect(find.byType(RegisterFirstInformation), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));

    await tester.enterText(find.byKey(const Key('nameField')), '');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('lastNameField')), '');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('birthDateField')), '');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('phoneField')), '');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byKey(const Key('birthDateField')), '11-10-1999');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byKey(const Key('birthDateField')), '11/06/2026');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    verifyNever(mockRegisterUserController.clientIdVerifyController(
        email: anyNamed('email')));
  });

  testWidgets('load data faile', (WidgetTester tester) async {
    when(mockSuperAdminController.prefixVerificationController())
        .thenThrow(Exception('Failed to load prefixes'));
    when(mockSuperAdminController.genderVerifyController())
        .thenThrow(Exception('Failed to load genders'));
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('submit form', (WidgetTester tester) async {
    when(mockSuperAdminController.prefixVerificationController()).thenAnswer(
        (_) async =>
            [const PrefixModel(id: '1', country: 'USA', prefix: '+1')]);
    when(mockSuperAdminController.genderVerifyController())
        .thenAnswer((_) async => [GenderModel('1', 'Male', 'male.png', true)]);
    when(mockRegisterUserController.clientIdVerifyController(
            email: anyNamed('email')))
        .thenAnswer((_) async => {'clientId': '12345', 'userId': '67890'});
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => []);

    await tester.pumpWidget(appMock());
    expect(find.byType(RegisterFirstInformation), findsOneWidget);

    await tester.enterText(find.byKey(const Key('nameField')), 'John Doe');
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('lastNameField')), 'Smith');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('birthDateField')));
    final birthDateField = find.byKey(const Key('birthDateField'));
    final iconButton = find.descendant(
      of: birthDateField,
      matching: find.byType(IconButton),
    );
    await tester.tap(iconButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.enterText(birthDateField, '11/10/1999');

    await tester.ensureVisible(find.byKey(const Key('submitButton')));

    await tester.tap(find.byType(CustomDropdown<PrefixModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+1'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('phoneField')), '1234567890');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CustomDropdown<GenderModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Male'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    verify(mockRegisterUserController.clientIdVerifyController(
      email: 'email',
    )).called(1);
  });

  testWidgets('submit form failed', (WidgetTester tester) async {
    when(mockSuperAdminController.prefixVerificationController()).thenAnswer(
        (_) async =>
            [const PrefixModel(id: '1', country: 'USA', prefix: '+1')]);
    when(mockSuperAdminController.genderVerifyController())
        .thenAnswer((_) async => [GenderModel('1', 'Male', 'male.png', true)]);
    when(mockRegisterUserController.clientIdVerifyController(
            email: anyNamed('email')))
        .thenAnswer((_) async => null);
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => []);

    await tester.pumpWidget(appMock());
    expect(find.byType(RegisterFirstInformation), findsOneWidget);

    await tester.enterText(find.byKey(const Key('nameField')), 'John Doe');
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('lastNameField')), 'Smith');
    await tester.pumpAndSettle();

    final birthDateField = find.byKey(const Key('birthDateField'));
    final iconButton = find.descendant(
      of: birthDateField,
      matching: find.byType(IconButton),
    );
    await tester.tap(iconButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK').last);
    await tester.pumpAndSettle();
    await tester.enterText(birthDateField, '11/10/1999');

    await tester.ensureVisible(find.byKey(const Key('submitButton')));

    await tester.tap(find.byType(CustomDropdown<PrefixModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+1'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('phoneField')), '1234567890');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CustomDropdown<GenderModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Male'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    verify(mockRegisterUserController.clientIdVerifyController(
      email: 'email',
    )).called(1);

    expect(find.byType(AlertDialog), findsOneWidget);
  });
}
