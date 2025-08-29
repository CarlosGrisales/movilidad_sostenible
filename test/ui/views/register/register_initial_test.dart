import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/ui/views/register/register_initial.dart';
import 'package:appimotion_plus/ui/views/register/widgets/register_initial_form.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'register_initial_test.mocks.dart';

@GenerateMocks([RegisterUserController])
void main() {
  late MockRegisterUserController mockRegisterUserController;
  Widget appMock({Widget? child, double width = 400}) {
    return MediaQuery(
      data: MediaQueryData(size: Size(width, 800)),
      child: ProviderScope(
          overrides: [
            registerUserControllerProvider
                .overrideWithValue(mockRegisterUserController),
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
              home: child ?? const RegisterInitial(),
            );
          })),
    );
  }

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
  });

  tearDown(() {
    reset(mockRegisterUserController);
  });

  testWidgets('renders RegisterInitial when not logged in screen > 600',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock(width: 800));
    expect(find.byType(RegisterInitial), findsOneWidget);
    expect(find.byType(Placeholder), findsOneWidget);
  });

  testWidgets('renders RegisterInitial when not logged',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    final text = find.descendant(
        of: find.byType(CustomTextField), matching: find.text(''));
    expect(text, findsOneWidget);

    expect(find.byType(RegisterInitial), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
    expect(find.byType(RegisterInitialForm), findsOneWidget);
  });

  testWidgets('renders RegisterInitial error empty email',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    expect(find.byType(RegisterInitial), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
    expect(find.byType(RegisterInitialForm), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    final text = find.descendant(
        of: find.byType(CustomTextField),
        matching: find.text('El correo es obligatorio'));
    expect(text, findsOneWidget);
  });

  testWidgets('renders RegisterInitial invalid email format',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    expect(find.byType(RegisterInitial), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
    expect(find.byType(RegisterInitialForm), findsOneWidget);

    await tester.enterText(
        find.byType(CustomTextField), 'invalid-email-format');

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    final text = find.descendant(
        of: find.byType(CustomTextField), matching: find.text('Invalid email'));
    expect(text, findsOneWidget);
  });

  testWidgets('renders RegisterInitial valid email',
      (WidgetTester tester) async {
    when(mockRegisterUserController.registerInitialUserController(
            email: anyNamed('email')))
        .thenAnswer((_) async {});
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    expect(find.byType(RegisterInitial), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
    expect(find.byType(RegisterInitialForm), findsOneWidget);

    await tester.enterText(
        find.byType(CustomTextField), 'valid.email@example.com');

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    verify(mockRegisterUserController.registerInitialUserController(
        email: 'valid.email@example.com'));
  });
}
