import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:appimotion_plus/ui/views/register/register_form_transport.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_expandable.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../init_data.dart';

import 'register_form_transport_test.mocks.dart';

@GenerateMocks([RegisterUserController])
void main() {
  final categories = [
    CategoryClaimsModel(
        categoryId: '1',
        vehicleCategory: '1',
        vehicleTypes: [
          VehicleTypeModel(
              vehicleTypeId: '1',
              transportationName: 'Car',
              transportationPoints: 10,
              numberPassengers: 4)
        ],
        urlIcon: '',
        isShared: true,
        travelMode: ''),
  ];

  final categories2 = [
    CategoryClaimsModel(
        categoryId: '1',
        vehicleCategory: '1',
        vehicleTypes: [
          VehicleTypeModel(
              vehicleTypeId: '1',
              transportationName: 'Car',
              transportationPoints: 10,
              numberPassengers: 4),
          VehicleTypeModel(
              vehicleTypeId: '2',
              transportationName: 'Bus',
              transportationPoints: 20,
              numberPassengers: 50)
        ],
        urlIcon: '',
        isShared: true,
        travelMode: ''),
  ];

  final firstInformationModel = FirstInformationModel(
      userId: 'user_id',
      name: 'name',
      lastName: 'last_name',
      birthDate: '10/11/1999',
      prefix: '+1',
      phone: '11111111',
      genderId: '1');
  final workInformationModel = WorkInformationModel(
      direccion: 'direccion',
      sedeId: '1',
      zoneId: '1',
      dependenciaId: '1',
      worksDays: ['Mon'],
      estadoId: '1',
      ciudadId: '1',
      terminos: true,
      datosPersonles: true);

  late MockRegisterUserController mockRegisterUserController;

  Widget appMock({Widget? child, List<CategoryClaimsModel>? cat}) {
    return MediaQuery(
      data: const MediaQueryData(size: Size(360, 640)),
      child: ProviderScope(
          overrides: [
            registerUserControllerProvider
                .overrideWithValue(mockRegisterUserController),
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
              home: child ??
                  RegisterFirsTransport(
                      futureHeadquarter: cat ?? categories,
                      clientId: 'client_id',
                      firstInformationModel: firstInformationModel,
                      workInformationModel: workInformationModel,
                      email: 'email@example.com'),
            );
          })),
    );
  }

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockRegisterUserController = MockRegisterUserController();
    iniDataTest();
  });

  tearDown(() {
    reset(mockRegisterUserController);
  });

  testWidgets('RegisterFirsTransport widget test', (WidgetTester tester) async {
    await tester.pumpWidget(appMock());

    await tester.ensureVisible(find.byKey(const Key('submitButton')));

    await tester.tap(find.byKey(const Key('submitButton')));

    await tester.tap(find.byType(CustomButtonTransport));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CustomButtonTransport));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CustomButtonTransport));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('submitButton')));
  });

  testWidgets('RegisterFirsTransport with multiple categories',
      (WidgetTester tester) async {
    when(mockRegisterUserController.registerFinalUserController(
      clientId: anyNamed('clientId'),
      codigo: anyNamed('codigo'),
      firstInformation: anyNamed('firstInformation'),
      workInformation: anyNamed('workInformation'),
      vehiclieInformation: anyNamed('vehiclieInformation'),
    )).thenAnswer((_) async => true);
    await tester.pumpWidget(appMock(cat: categories2));

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    final expandedButton = find.byType(ExpandableButton);
    await tester.tap(expandedButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Car'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submitButton')));
  });

  testWidgets('RegisterFirsTransport with multiple categories error',
      (WidgetTester tester) async {
    when(mockRegisterUserController.registerFinalUserController(
      clientId: anyNamed('clientId'),
      codigo: anyNamed('codigo'),
      firstInformation: anyNamed('firstInformation'),
      workInformation: anyNamed('workInformation'),
      vehiclieInformation: anyNamed('vehiclieInformation'),
    )).thenAnswer((_) async => false);
    await tester.pumpWidget(appMock(cat: categories2));

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    final expandedButton = find.byType(ExpandableButton);
    await tester.tap(expandedButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Car'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submitButton')));
  });

  testWidgets('RegisterFirsTransport with multiple categories network error',
      (WidgetTester tester) async {
    when(mockRegisterUserController.registerFinalUserController(
      clientId: anyNamed('clientId'),
      codigo: anyNamed('codigo'),
      firstInformation: anyNamed('firstInformation'),
      workInformation: anyNamed('workInformation'),
      vehiclieInformation: anyNamed('vehiclieInformation'),
    )).thenThrow(Exception('Network error'));
    await tester.pumpWidget(appMock(cat: categories2));

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    final expandedButton = find.byType(ExpandableButton);
    await tester.tap(expandedButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Car'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submitButton')));
  });
}
