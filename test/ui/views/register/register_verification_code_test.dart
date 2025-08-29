import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_configuration_controller.dart';
import 'package:appimotion_plus/ui/views/register/register_verification_code.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'register_verification_code_test.mocks.dart';

@GenerateMocks([UserConfigurationController, CustomNavigator])
void main() {
  late MockUserConfigurationController mockUserConfigurationController;
  late MockCustomNavigator mockCustomNavigator;

  Widget appMock({Widget? child, double width = 400}) {
    return MediaQuery(
      data: MediaQueryData(size: Size(width, 800)),
      child: ProviderScope(
          overrides: [
            userConfigurationProvider
                .overrideWithValue(mockUserConfigurationController),
            customNavigatorProvider.overrideWithValue(mockCustomNavigator),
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
              home: child ??
                  const RegisterVerificationCode(email: 'test@example.com'),
            );
          })),
    );
  }

  setUp(() {
    mockUserConfigurationController = MockUserConfigurationController();
    mockCustomNavigator = MockCustomNavigator();
  });

  tearDown(() {
    reset(mockUserConfigurationController);
    reset(mockCustomNavigator);
  });

  testWidgets('displays pin code input field', (WidgetTester tester) async {
    await tester.pumpWidget(appMock());

    expect(find.byType(PinCodeTextField), findsOneWidget);
  });

  testWidgets('resend verification code button works correctly',
      (WidgetTester tester) async {
    when(mockUserConfigurationController.resendverificationCodeController(
      email: 'test@example.com',
    )).thenAnswer((_) async => {});

    await tester.pumpWidget(appMock());

    final pinCodeField = find.byType(PinCodeTextField);
    expect(pinCodeField, findsOneWidget);

    await tester.tap(find.byType(OutlinedButton));
    verify(
      mockUserConfigurationController.resendverificationCodeController(
        email: 'test@example.com',
      ),
    ).called(1);
  });

  testWidgets('validates pin code input empty', (WidgetTester tester) async {
    await tester.pumpWidget(appMock());

    final pinCodeField = find.byType(PinCodeTextField);
    expect(pinCodeField, findsOneWidget);

    await tester.tap(find.byKey(const Key("verificationCodeButton")));

    verifyNever(
      mockUserConfigurationController.verificationCodeController(
          email: 'test@example.com', registedCode: anyNamed('registedCode')),
    );
  });

  testWidgets('Sends verification code when pin is valid',
      (WidgetTester tester) async {
    when(mockUserConfigurationController.verificationCodeController(
      email: 'test@example.com',
      registedCode: anyNamed('registedCode'),
    )).thenAnswer((_) async => true);
    when(mockCustomNavigator.push(
      any,
    )).thenAnswer((_) => {});

    await tester.pumpWidget(appMock());

    final pinCodeField = find.byType(PinCodeTextField);
    expect(pinCodeField, findsOneWidget);

    await tester.enterText(pinCodeField, '1234');
    await tester.tap(find.byKey(const Key("verificationCodeButton")));
    await tester.pump(const Duration(milliseconds: 500));

    verify(
      mockUserConfigurationController.verificationCodeController(
        email: 'test@example.com',
        registedCode: '1234',
      ),
    ).called(1);
  });

  testWidgets('Sends verification error network error',
      (WidgetTester tester) async {
    when(mockUserConfigurationController.verificationCodeController(
      email: 'test@example.com',
      registedCode: anyNamed('registedCode'),
    )).thenThrow((Exception('Error')));
    when(mockCustomNavigator.push(
      any,
    )).thenAnswer((_) => {});

    await tester.pumpWidget(appMock());

    final pinCodeField = find.byType(PinCodeTextField);
    expect(pinCodeField, findsOneWidget);

    await tester.enterText(pinCodeField, '1234');
    await tester.tap(find.byKey(const Key("verificationCodeButton")));
    await tester.pump(const Duration(milliseconds: 500));

    verify(
      mockUserConfigurationController.verificationCodeController(
        email: 'test@example.com',
        registedCode: '1234',
      ),
    ).called(1);
  });
}
