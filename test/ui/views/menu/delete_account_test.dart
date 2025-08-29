import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/ui/views/menu/delete_account.dart';
import 'package:appimotion_plus/ui/views/login/login_view.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';

import 'delete_account_test.mocks.dart';

@GenerateMocks([RegisterUserController])
void main() {
  late MockRegisterUserController mockRegisterUserController;

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
    RendererBinding.instance.renderViews;
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsBinding.instance.renderView.configuration =
        new TestViewConfiguration(size: const Size(1200.0, 1980.0));
  });

  tearDown(() {
    reset(mockRegisterUserController);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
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
            home: child ?? const DeleteAccount(),
          );
        }));
  }

  testWidgets('DeleteAccount renders correctly', (WidgetTester tester) async {
    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Verificar que el título "Delete account" se renderiza

    // Verificar que el botón de eliminación se renderiza
    expect(find.byType(ElevatedButton), findsOneWidget);

    // Verificar que el ícono de advertencia se renderiza
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('DeleteAccount shows confirmation dialog on delete button press',
      (WidgetTester tester) async {
    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Presionar el botón de eliminación
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // Verificar que el cuadro de diálogo de confirmación se muestra
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('DeleteAccount navigates to LoginView on delete confirmation',
      (WidgetTester tester) async {
    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Presionar el botón de eliminación
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // Confirmar la eliminación
    await tester.tap(find.text(
        AppLocalizations.of(tester.element(find.byType(AlertDialog)))!.delete));
    await tester.pumpAndSettle();

    // Verificar que se navega a LoginView
    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('DeleteAccount cancels deletion when cancel button is pressed',
      (WidgetTester tester) async {
    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Presionar el botón de eliminación
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // Presionar el botón de cancelar
    await tester.tap(find.text(
        AppLocalizations.of(tester.element(find.byType(AlertDialog)))!.cancel));
    await tester.pumpAndSettle();

    // Verificar que el cuadro de diálogo se cierra
    expect(find.byType(AlertDialog), findsNothing);
  });
}
