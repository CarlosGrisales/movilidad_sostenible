import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/userscore_controller.dart';
import 'package:appimotion_plus/models/employees/topincurrentcampaign.dart';
import 'package:appimotion_plus/ui/views/menu/ambassadors.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_sized_text_box.dart';
import 'package:appimotion_plus/ui/widgets/custom_modifiable.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'ambassadors_test.mocks.dart';

@GenerateMocks([UserScoreController])
void main() {
  late MockUserScoreController mockUserScoreController;

  setUp(() {
    mockUserScoreController = MockUserScoreController();
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  tearDown(() {
    reset(mockUserScoreController);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        userScoreControllerProvider.overrideWithValue(mockUserScoreController),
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
        home: child ?? const Ambassadors(),
      ),
    );
  }

  testWidgets('Ambassadors renders correctly with empty list',
      (WidgetTester tester) async {
    // Configurar el mock para devolver una lista vacía
    when(mockUserScoreController.gettopincurrentcampaign())
        .thenAnswer((_) async => []);

    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Esperar a que se complete el frame
    await tester.pumpAndSettle();

    // Verificar que el widget muestra un CustomText (subtítulo) y no hay CustomSizedTextBox
    expect(find.byType(CustomText), findsWidgets);
    expect(find.byType(SizedTextBox), findsNothing);
  });

  testWidgets('Ambassadors renders top 3 users correctly',
      (WidgetTester tester) async {
    // Configurar el mock para devolver una lista con 3 usuarios
    when(mockUserScoreController.gettopincurrentcampaign()).thenAnswer(
      (_) async => [
        Topincurrentcampaign(name: 'User 1', accumulatedPoints: 100.0),
        Topincurrentcampaign(name: 'User 2', accumulatedPoints: 80.0),
        Topincurrentcampaign(name: 'User 3', accumulatedPoints: 60.0),
      ],
    );

    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Esperar a que se complete el frame
    await tester.pumpAndSettle();

    // Verificar que hay exactamente 3 CustomSizedTextBox para los 3 usuarios principales
    expect(find.byType(SizedTextBox), findsNWidgets(3));
  });

  testWidgets('Ambassadors renders additional users in list',
      (WidgetTester tester) async {
    // Configurar el mock para devolver una lista con más de 3 usuarios
    when(mockUserScoreController.gettopincurrentcampaign()).thenAnswer(
      (_) async => [
        Topincurrentcampaign(name: 'User 1', accumulatedPoints: 100.0),
        Topincurrentcampaign(name: 'User 2', accumulatedPoints: 80.0),
        Topincurrentcampaign(name: 'User 3', accumulatedPoints: 60.0),
        Topincurrentcampaign(name: 'User 4', accumulatedPoints: 50.0),
        Topincurrentcampaign(name: 'User 5', accumulatedPoints: 40.0),
      ],
    );

    // Renderizar el widget
    await tester.pumpWidget(appMock());

    // Esperar a que se complete el frame
    await tester.pumpAndSettle();

    // Verificar que hay 3 CustomSizedTextBox para los 3 usuarios principales
    expect(find.byType(SizedTextBox), findsNWidgets(3));

    // Verificar que hay 2 Modifiable widgets para los usuarios adicionales
    expect(find.byType(Modifiable), findsNWidgets(2));
  });
}
