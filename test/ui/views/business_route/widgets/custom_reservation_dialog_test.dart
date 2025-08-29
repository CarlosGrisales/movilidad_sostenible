import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_reservation_dialog.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_popup3.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';

class MockRegisterUserController extends Mock
    implements RegisterUserController {}

void main() {
  late MockRegisterUserController mockRegisterUserController;

  setUp(() {
    mockRegisterUserController = MockRegisterUserController();
    when(mockRegisterUserController.getUserInfoController()).thenAnswer(
      (_) async =>
          const GetUserModel(name: 'Test User', lastName: '', position: ''),
    );
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        registerUserControllerProvider
            .overrideWithValue(mockRegisterUserController),
      ],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  testWidgets('should display customDialogReservationDetails correctly',
      (WidgetTester tester) async {
    // Renderizar el widget
    await tester.pumpWidget(appMock(
      child: Builder(
        builder: (BuildContext context) {
          return ElevatedButton(
            onPressed: () {
              customDialogReservationDetails(
                context,
                nameRoute: 'Route Name',
                timeEnd: '10:00 PM',
                initialRouteName: 'Start Point',
                finishRouteName: 'End Point',
                initialRouteTime: '8:00 AM',
                finishRouteTime: '10:00 PM',
              );
            },
            child: const Text('Show Dialog'),
          );
        },
      ),
    ));

    // Tocar el botón para mostrar el diálogo
    await tester.tap(find.text('Show Dialog'));
    await tester.pumpAndSettle();

    // Verificar que el diálogo se muestra
    expect(find.byType(RoundPopup3), findsOneWidget);

    // Verificar que los elementos esperados están presentes
    expect(find.text('Route Name'), findsOneWidget);
    expect(find.text('Start Point'), findsOneWidget);
    expect(find.text('End Point'), findsOneWidget);
    expect(find.text('8:00 AM'), findsOneWidget);
    expect(find.text('10:00 PM'), findsOneWidget);

    // Verificar que el ícono SVG se muestra
    expect(find.byType(SvgPicture), findsWidgets);
  });
}
