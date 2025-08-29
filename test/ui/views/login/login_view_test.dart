import 'package:appimotion_plus/config/providers/firebase_notifications_provider.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/identity/authentication_appimotion_controller.dart';
import 'package:appimotion_plus/ui/views/login/widgets/login_form.dart';
import 'package:appimotion_plus/ui/views/register/register_initial.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'login_view_test.mocks.dart';

class MockNotificationsNotifier extends StateNotifier<NotificationsState>
    with Mock
    implements NotificationsNotifier {
  MockNotificationsNotifier() : super(const NotificationsState());
}

@GenerateMocks(
    [CustomNavigator, SuperAdminController, AuthenticationAppimotionController])
void main() {
  const channel = MethodChannel('dev.fluttercommunity.plus/package_info');
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            channel,
            (methodCall) async => {
                  'getAll': {
                    'appName': 'Appimotion Plus',
                    'packageName': 'com.inteia.appimotion_plus',
                    'version': '1.0.0',
                    'buildNumber': '1',
                    'buildSignature': 'signature',
                    'installerStore': null,
                    'installTime': '2025-10-01T00:00:00Z',
                    'updateTime': '2025-10-01T00:00:00Z',
                  },
                });
  });

  late MockCustomNavigator mockNavigator;
  late MockSuperAdminController mockVerifyVersion;
  late MockNotificationsNotifier mockNotificationsProvider;
  late MockAuthenticationAppimotionController
      mockAuthenticationAppimotionController;

  Widget appMock({Widget? child, double width = 400}) {
    return MediaQuery(
      data: MediaQueryData(size: Size(width, 800)),
      child: ProviderScope(
          overrides: [
            superAdminControllerProvider.overrideWithValue(mockVerifyVersion),
            customNavigatorProvider.overrideWithValue(mockNavigator),
            authenticationAppimotionControllerProvider
                .overrideWithValue(mockAuthenticationAppimotionController),
            notificationsProvider.overrideWith(
              (ref) => mockNotificationsProvider,
            )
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
              routes: {
                NavigationBarView.routeName: (context) =>
                    const SizedBox(key: Key('NavigationBarView')),
                RegisterInitial.routeName: (context) =>
                    const SizedBox(key: Key('RegisterInitial')),
              },
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData(
                primarySwatch: Colors.blue,
                textTheme: Theme.of(context).textTheme,
              ),
              home: child ?? const LoginView(),
            );
          })),
    );
  }

  setUp(() {
    mockNavigator = MockCustomNavigator();
    mockVerifyVersion = MockSuperAdminController();
    mockNotificationsProvider = MockNotificationsNotifier();
    mockAuthenticationAppimotionController =
        MockAuthenticationAppimotionController();
  });

  tearDown(() {
    reset(mockNavigator);
    reset(mockVerifyVersion);
    reset(mockNotificationsProvider);
    reset(mockAuthenticationAppimotionController);
  });
  testWidgets('LoginView renders correctly with width > 600',
      (WidgetTester tester) async {
    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock(width: 800));

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.byType(Placeholder), findsOneWidget);
  });

  testWidgets('LoginView renders correctly with width <= 600',
      (WidgetTester tester) async {
    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.byType(LoginForm), findsOneWidget);
  });

  testWidgets('LoginView renders success dialog when showSuccessDialog is true',
      (WidgetTester tester) async {
    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock(
        child: const LoginView(
      showSuccessDialog: true,
    )));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('LoginForm login with Microsoft button',
      (WidgetTester tester) async {
    when(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'Microsoft'))
        .thenAnswer((_) async => (
              true,
              const UserAppimotion(id: '123'),
              const GetUserModel(
                  name: 'John', lastName: 'Doe', position: 'Developer')
            ));

    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    final loginButton = find.byKey(const Key('loginWithMicrosoftButton'));
    expect(loginButton, findsOneWidget);

    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    verify(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'Microsoft'))
        .called(1);
    expect(find.byKey(const Key('NavigationBarView')), findsOneWidget);
  });

  testWidgets('LoginForm login with ADFS button', (WidgetTester tester) async {
    when(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'ADFS'))
        .thenAnswer((_) async => (
              true,
              const UserAppimotion(id: '123'),
              const GetUserModel(
                  name: 'John', lastName: 'Doe', position: 'Developer')
            ));

    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    final loginButton = find.byKey(const Key('loginWithADFSButton'));
    expect(loginButton, findsOneWidget);

    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    verify(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'ADFS'))
        .called(1);
    expect(find.byKey(const Key('NavigationBarView')), findsOneWidget);
  });

  testWidgets('LoginView renders correctly with maintenance window',
      (WidgetTester tester) async {
    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => true);
    await tester.pumpWidget(appMock());

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.byType(LoginForm), findsOneWidget);
    final loginButtonADFS = find.byKey(const Key('loginWithADFSButton'));

    expect(loginButtonADFS, findsOneWidget);
    await tester.ensureVisible(loginButtonADFS);
    await tester.pumpAndSettle();
    await tester.tap(loginButtonADFS);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    final loginButtonMicrosoft =
        find.byKey(const Key('loginWithMicrosoftButton'));
    expect(loginButtonMicrosoft, findsOneWidget);
    await tester.ensureVisible(loginButtonMicrosoft);
    await tester.pumpAndSettle();
    await tester.tap(loginButtonMicrosoft);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    final registerButton = find.byKey(const Key('registerButton'));
    expect(registerButton, findsOneWidget);
    await tester.ensureVisible(registerButton);
    await tester.pumpAndSettle();
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(LoginForm), findsOneWidget);
  });

  testWidgets('LoginForm login error with ADFS button',
      (WidgetTester tester) async {
    when(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'ADFS'))
        .thenAnswer((_) async => (false, null, null));

    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    final loginButton = find.byKey(const Key('loginWithADFSButton'));
    expect(loginButton, findsOneWidget);

    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    verify(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'ADFS'))
        .called(1);
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.byType(LoginForm), findsOneWidget);
  });

  testWidgets('LoginForm login error with Microsoft button',
      (WidgetTester tester) async {
    when(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'Microsoft'))
        .thenAnswer((_) async => (false, null, null));

    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    final loginButton = find.byKey(const Key('loginWithMicrosoftButton'));
    expect(loginButton, findsOneWidget);

    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    verify(mockAuthenticationAppimotionController.loginUserAppimotionController(
            loginType: 'Microsoft'))
        .called(1);
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.byType(LoginForm), findsOneWidget);
  });

  testWidgets('register button navigates to RegisterInitial',
      (WidgetTester tester) async {
    when(mockVerifyVersion.maintenanceWindowController())
        .thenAnswer((_) async => false);
    await tester.pumpWidget(appMock());

    final registerButton = find.byKey(const Key('registerButton'));
    expect(registerButton, findsOneWidget);

    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('RegisterInitial')), findsOneWidget);
  });
}
