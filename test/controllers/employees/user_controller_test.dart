import 'dart:ui';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'user_controller_test.mocks.dart';

import '../../init_data.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';

@GenerateMocks([RegisterUserServices, CustomNavigator, SuperAdminController])
void main() {
  late RegisterUserController registerUserController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final customNavigator = MockCustomNavigator();
  final userServices = MockRegisterUserServices();

  final clientJson = {"clientId": "c1", "socialReason": "Test Company"};

  final genderUserJson = {
    "genderUserId": "g1",
    "name": "Male",
    "urlIcon": "http://icon.url"
  };

  final usualTransportationJson = {
    "transportationId": "t1",
    "transportationName": "Car"
  };

  final headquartersJson = {
    "headquartersId": "hq1",
    "headquartersName": "HQ Name",
    "area": [
      {"areaId": "a1", "areaName": "Area 1", "isActive": true},
      {"areaId": "a2", "areaName": "Area 2", "isActive": false}
    ],
    "headquarterZone": {
      "zoneId": "z1",
      "country": "Country",
      "countryState": {
        "state": "State",
        "stateId": "s1",
        "cities": {"cityId": "c1", "cityName": "City"}
      }
    }
  };

  final userZoneJson = {
    "zoneId": "z1",
    "country": "Country",
    "countryState": {
      "state": "State",
      "stateId": "s1",
      "cities": {"cityId": "c1", "cityName": "City"}
    }
  };

  final userProfileJson = {
    "data": {
      "id": "u1",
      "isAdministrator": true,
      "isUser": false,
      "creationDate": "2024-01-01",
      "client": clientJson,
      "vehicles": ["Car", "Bike"],
      "usualTransportation": usualTransportationJson,
      "clientHeadquarters": headquartersJson,
      "userZone": userZoneJson,
      "genderUser": genderUserJson,
      "email": "user@email.com",
      "userName": "John",
      "userLastname": "Doe",
      "isOperator": true,
      "daysWorkWeek": ["Monday", "Tuesday"],
      "address": "123 Main St",
      "birthDate": "1990-01-01",
      "telephoneNumber": "123456789",
      "language": "en",
      "telephonePrefix": "+1"
    }
  };

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(
            description: anyNamed('description'),
            onPressed: anyNamed('onPressed')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});

    registerUserController = RegisterUserController(
      userServices,
      customDialogs,
      customProgressDialog,
      appLocalizations,
      customSessionDialogs,
      customNavigator,
    );
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
  });

  test('init provider', () {
    final container = ProviderContainer(
      overrides: [
        customNavigatorProvider.overrideWithValue(customNavigator),
        customDialogsProvider.overrideWithValue(customDialogs),
        customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
        customProgressDialogProvider.overrideWithValue(customProgressDialog),
        appLocalizationsProvider.overrideWithValue(appLocalizations),
      ],
    );

    expect(
      container.read(registerUserControllerProvider),
      isA<RegisterUserController>(),
    );
  });

  group('registerInitialUserController', () {
    test('successful registration', () async {
      when(userServices.createUserService(email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"Message": "Success"}', 200));
      when(customNavigator.push(const RegisterVerificationCode(email: '')))
          .thenReturn(null);
      await registerUserController.registerInitialUserController(email: '');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customNavigator.push(any)).called(1);
    });

    test('failed registration', () async {
      when(userServices.createUserService(email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"Message": "Error"}', 422));

      when(customNavigator.push(any)).thenReturn(null);

      await registerUserController.registerInitialUserController(email: '');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(title: "¡Hey!", description: 'Error'))
          .called(1);
    });

    test('registration not found', () async {
      when(userServices.createUserService(email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"Message": "Error"}', 404));

      when(customNavigator.push(any)).thenReturn(null);

      await registerUserController.registerInitialUserController(email: '');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(title: "¡Ups!", description: 'Error'))
          .called(1);
    });

    test('registration error', () async {
      when(userServices.createUserService(email: anyNamed('email')))
          .thenThrow(Exception('Network error'));

      when(customNavigator.push(any)).thenReturn(null);

      await registerUserController.registerInitialUserController(email: '');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('clientIdVerifyController', () {
    test('successful client ID verification', () async {
      when(userServices.getUserByEmailService(email: anyNamed('email')))
          .thenAnswer((_) async => Response(
              '{"data":{"client": {"clientId": "12345"}, "id": "67890"}}',
              200));

      final response =
          await registerUserController.clientIdVerifyController(email: '');
      expect(response, isA<Map<String, dynamic>>());
      expect(response!['clientId'], '12345');
      expect(response['userId'], '67890');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('failed client ID verification', () async {
      when(userServices.getUserByEmailService(email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"Message": "Error"}', 404));

      final response =
          await registerUserController.clientIdVerifyController(email: '');
      expect(response, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });

    test('client ID verification error', () async {
      when(userServices.getUserByEmailService(email: anyNamed('email')))
          .thenThrow(Exception('Network error'));

      final response =
          await registerUserController.clientIdVerifyController(email: '');
      expect(response, isNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('getUserInfoController', () {
    final json = {
      'data': {
        'userName': 'John',
        'userLastname': 'Doe',
        'clientHeadquarters': {
          'area': {'areaName': 'Engineering'}
        }
      }
    };
    test('successful user info retrieval', () async {
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response(jsonEncode(json), 200));
      final user = await registerUserController.getUserInfoController();
      expect(user, isA<GetUserModel>());
    });

    test('failed user info retrieval', () async {
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('{"Message": "Error"}', 404));

      final user = await registerUserController.getUserInfoController();
      expect(user, isNull);

      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });

    test('user info retrieval error', () async {
      when(userServices.getUserByTokenService())
          .thenThrow(Exception('Network error'));

      final user = await registerUserController.getUserInfoController();
      expect(user, isNull);

      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('deleteUserController', () {
    test('successful user deletion', () async {
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('{"data": {"id":"12345"}}', 200));
      when(userServices.deleteUserService(id: '12345'))
          .thenAnswer((_) async => Response('', 200));

      await registerUserController.deleteUserController();

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.approvedAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('failed user deletion', () async {
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('{"data": {"id":"12345"}}', 200));
      when(userServices.deleteUserService(id: '12345'))
          .thenAnswer((_) async => Response('', 404));

      await registerUserController.deleteUserController();

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('user deletion error', () async {
      when(userServices.getUserByTokenService())
          .thenThrow(Exception('Network error'));

      await registerUserController.deleteUserController();

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('getUserProfileMobile', () {
    test('successful user profile retrieval', () async {
      // Configurar mocks
      when(userServices.getUserProfileMobileService())
          .thenAnswer((_) async => Response(jsonEncode(userProfileJson), 200));

      // Ejecutar el método
      final userProfile = await registerUserController.getUserProfileMobile();

      // Verificar que se haya llamado al servicio
      verify(userServices.getUserProfileMobileService()).called(1);

      // Verificar que el resultado sea el esperado
      // Verificar que el resultado sea el esperado
      expect(userProfile, isNotNull);
      expect(userProfile?.id, 'u1'); // Ajustar para que coincida con el mock
      expect(userProfile?.userName, 'John');
      expect(userProfile?.email, 'user@email.com');
    });

    test('failed user profile retrieval', () async {
      // Configurar mocks
      when(userServices.getUserProfileMobileService())
          .thenAnswer((_) async => Response('{"Message": "Error"}', 404));

      // Ejecutar el método
      final userProfile = await registerUserController.getUserProfileMobile();

      // Verificar que se haya llamado al servicio
      verify(userServices.getUserProfileMobileService()).called(1);

      // Verificar que se haya mostrado el diálogo de error
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);

      // Verificar que el resultado sea nulo
      expect(userProfile, isNull);
    });

    test('user profile retrieval error', () async {
      // Configurar mocks
      when(userServices.getUserProfileMobileService())
          .thenThrow(Exception('Network error'));

      // Ejecutar el método
      final userProfile = await registerUserController.getUserProfileMobile();

      // Verificar que se haya llamado al servicio
      verify(userServices.getUserProfileMobileService()).called(1);

      // Verificar que el resultado sea nulo
      expect(userProfile, isNull);
    });

    test('user profile unauthorized', () async {
      // Configurar mocks
      when(userServices.getUserProfileMobileService()).thenAnswer(
          (_) async => Response('{"Message": "Unauthorized"}', 401));

      // Ejecutar el método
      final userProfile = await registerUserController.getUserProfileMobile();

      // Verificar que se haya llamado al servicio
      verify(userServices.getUserProfileMobileService()).called(1);

      // Verificar que se haya mostrado el diálogo de sesión expirada
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);

      // Verificar que el resultado sea nulo
      expect(userProfile, isNull);
    });
  });

  group('updateUserProfileController', () {
    final workInformation = WorkInformationModel(
      direccion: 'Test Address',
      sedeId: 'Test Sede',
      zoneId: 'Test Zone',
      dependenciaId: 'Test Dependencia',
      worksDays: ['Monday', 'Tuesday'],
      estadoId: 'Test Estado',
      ciudadId: 'Test Ciudad',
      terminos: true,
      datosPersonles: true,
    );

    final firstInformation = FirstInformationModel(
      birthDate: '1990-01-01',
      genderId: '1',
      name: 'John',
      lastName: 'Doe',
      prefix: '+1',
      phone: '123456789',
      userId: 'u1',
    );

    test('successful user profile update', () async {
      // Configurar mocks
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('{"data":{}}', 200));
      when(userServices.updateUserProfileService(
        userId: anyNamed('userId'),
        name: anyNamed('name'),
        lastName: anyNamed('lastName'),
        birthDate: anyNamed('birthDate'),
        prefix: anyNamed('prefix'),
        phone: anyNamed('phone'),
        genderId: anyNamed('genderId'),
        address: anyNamed('address'),
        sedeId: anyNamed('sedeId'),
        dependenciaId: anyNamed('dependenciaId'),
        worksDays: anyNamed('worksDays'),
      )).thenAnswer((_) async => Response('{"Message": "Success"}', 200));

      when(customNavigator.pushReplacementNamed(any,
              arguments: anyNamed('arguments')))
          .thenReturn(null);

      // Ejecutar el método
      await registerUserController.updateUserProfileController(
        workInformation: workInformation,
        dependency: 'Test Dependency',
        firstInformation: firstInformation,
        userId: 'u1',
      );

      // Esperar a que se complete el Future.delayed
      await Future.delayed(const Duration(milliseconds: 300));

      // Capturar el callback del diálogo de éxito
      final captured = verify(customDialogs.approvedAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
        onPressed: captureAnyNamed('onPressed'),
      )).captured;

      // Ejecutar el callback
      final onPressedCaptor = captured.first as VoidCallback;
      onPressedCaptor();

      // Verificar que se haya llamado a pushReplacementNamed
      verify(customNavigator.pushReplacementNamed(
        NavigationBarView.routeName,
        arguments: anyNamed('arguments'),
      )).called(1);
    });

    test('user profile update error by token', () async {
      // Configurar mocks
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('', 400));

      // Ejecutar el método
      await registerUserController.updateUserProfileController(
        workInformation: workInformation,
        dependency: 'Test Dependency',
        firstInformation: firstInformation,
        userId: 'u1',
      );

      await Future.delayed(const Duration(milliseconds: 300));

      // Verificar que se haya mostrado el diálogo de error
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });

    test('user profile update error during update', () async {
      // Configurar mocks
      when(userServices.getUserByTokenService())
          .thenAnswer((_) async => Response('{"data":{}}', 200));
      when(userServices.updateUserProfileService(
        userId: anyNamed('userId'),
        name: anyNamed('name'),
        lastName: anyNamed('lastName'),
        birthDate: anyNamed('birthDate'),
        prefix: anyNamed('prefix'),
        phone: anyNamed('phone'),
        genderId: anyNamed('genderId'),
        address: anyNamed('address'),
        sedeId: anyNamed('sedeId'),
        dependenciaId: anyNamed('dependenciaId'),
        worksDays: anyNamed('worksDays'),
      )).thenAnswer((_) async => Response('{"Message": "Error"}', 400));

      // Ejecutar el método
      await registerUserController.updateUserProfileController(
        workInformation: workInformation,
        dependency: 'Test Dependency',
        firstInformation: firstInformation,
        userId: 'u1',
      );

      // Verificar que se haya mostrado el diálogo de progreso
      verify(customProgressDialog.show()).called(1);

      // Verificar que se haya cerrado el diálogo de progreso
      verify(customProgressDialog.dissmiss()).called(1);

      // Verificar que se haya mostrado el diálogo de error
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });

    test('user profile update exception', () async {
      // Configurar mocks
      when(userServices.getUserByTokenService())
          .thenThrow(Exception('Network error'));

      // Ejecutar el método
      await registerUserController.updateUserProfileController(
        workInformation: workInformation,
        dependency: 'Test Dependency',
        firstInformation: firstInformation,
        userId: 'u1',
      );

      // Verificar que se haya cerrado el diálogo de progreso
      verify(customProgressDialog.dissmiss()).called(1);

      // Verificar que se haya registrado el error
      verifyNever(customDialogs.approvedAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
        onPressed: anyNamed('onPressed'),
      ));
    });
  });

  group('registerFinalUserController', () {
    final firstInformation = FirstInformationModel(
      birthDate: '1990-01-01',
      genderId: 'g1',
      name: 'John',
      lastName: 'Doe',
      prefix: '+1',
      phone: '123456789',
      userId: 'u1',
    );
    final workInformation = WorkInformationModel(
      direccion: '123 Main St',
      sedeId: 'hq1',
      zoneId: 'z1',
      dependenciaId: 'dep1',
      worksDays: ['Monday', 'Tuesday'],
      estadoId: 'state1',
      ciudadId: 'city1',
      terminos: true,
      datosPersonles: false,
    );
    test('successful final user registration', () async {
      when(userServices.registerFinalUserService(
        birthDate: anyNamed('birthDate'),
        datosPersonles: anyNamed('datosPersonles'),
        dependenciaId: anyNamed('dependenciaId'),
        direccion: anyNamed('direccion'),
        genderId: anyNamed('genderId'),
        lastName: anyNamed('lastName'),
        name: anyNamed('name'),
        phone: anyNamed('phone'),
        prefix: anyNamed('prefix'),
        sedeId: anyNamed('sedeId'),
        terminos: anyNamed('terminos'),
        userId: anyNamed('userId'),
        usualTranportationId: anyNamed('usualTranportationId'),
        worksDays: anyNamed('worksDays'),
        codigo: anyNamed('codigo'),
        clientId: anyNamed('clientId'),
      )).thenAnswer((_) async => Response('', 200));

      final result = await registerUserController.registerFinalUserController(
        clientId: 'clientId',
        firstInformation: firstInformation,
        workInformation: workInformation,
        codigo: '123456',
        vehiclieInformation: 'transportationId',
      );

      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('failed final user registration', () async {
      when(userServices.registerFinalUserService(
        birthDate: anyNamed('birthDate'),
        datosPersonles: anyNamed('datosPersonles'),
        dependenciaId: anyNamed('dependenciaId'),
        direccion: anyNamed('direccion'),
        genderId: anyNamed('genderId'),
        lastName: anyNamed('lastName'),
        name: anyNamed('name'),
        phone: anyNamed('phone'),
        prefix: anyNamed('prefix'),
        sedeId: anyNamed('sedeId'),
        terminos: anyNamed('terminos'),
        userId: anyNamed('userId'),
        usualTranportationId: anyNamed('usualTranportationId'),
        worksDays: anyNamed('worksDays'),
        codigo: anyNamed('codigo'),
        clientId: anyNamed('clientId'),
      )).thenAnswer((_) async => Response('', 422));

      final result = await registerUserController.registerFinalUserController(
        clientId: 'clientId',
        firstInformation: firstInformation,
        workInformation: workInformation,
        codigo: '123456',
        vehiclieInformation: 'transportationId',
      );

      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: "¡Ups!", description: anyNamed('description')))
          .called(1);
    });

    test('final user registration error', () async {
      when(userServices.registerFinalUserService(
        birthDate: anyNamed('birthDate'),
        datosPersonles: anyNamed('datosPersonles'),
        dependenciaId: anyNamed('dependenciaId'),
        direccion: anyNamed('direccion'),
        genderId: anyNamed('genderId'),
        lastName: anyNamed('lastName'),
        name: anyNamed('name'),
        phone: anyNamed('phone'),
        prefix: anyNamed('prefix'),
        sedeId: anyNamed('sedeId'),
        terminos: anyNamed('terminos'),
        userId: anyNamed('userId'),
        usualTranportationId: anyNamed('usualTranportationId'),
        worksDays: anyNamed('worksDays'),
        codigo: anyNamed('codigo'),
        clientId: anyNamed('clientId'),
      )).thenThrow(Exception('Network error'));

      final result = await registerUserController.registerFinalUserController(
        clientId: 'clientId',
        firstInformation: firstInformation,
        workInformation: workInformation,
        codigo: '123456',
        vehiclieInformation: 'transportationId',
      );

      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('updateFirebaseTokenController', () {
    test('successful token update', () async {
      when(userServices.updateFirebaseTokenService(
        deviceId: anyNamed('deviceId'),
        deviceType: anyNamed('deviceType'),
        osVersion: anyNamed('osVersion'),
      )).thenAnswer((_) async => Response('', 200));

      await registerUserController.updateFirebaseTokenController(
        deviceId: 'deviceId',
        deviceType: 'deviceType',
        osVersion: 'osVersion',
      );
      verify(userServices.updateFirebaseTokenService(
        deviceId: 'deviceId',
        deviceType: 'deviceType',
        osVersion: 'osVersion',
      )).called(1);
    });

    test('token update error', () async {
      when(userServices.updateFirebaseTokenService(
        deviceId: anyNamed('deviceId'),
        deviceType: anyNamed('deviceType'),
        osVersion: anyNamed('osVersion'),
      )).thenThrow(Exception('Network error'));

      await registerUserController.updateFirebaseTokenController(
        deviceId: 'deviceId',
        deviceType: 'deviceType',
        osVersion: 'osVersion',
      );

      verify(userServices.updateFirebaseTokenService(
        deviceId: 'deviceId',
        deviceType: 'deviceType',
        osVersion: 'osVersion',
      )).called(1);
    });
  });

  group('deleteFirebaseTokenController', () {
    test('successful token deletion', () async {
      when(userServices.deleteFirebaseTokenService())
          .thenAnswer((_) async => Response('', 200));

      await registerUserController.deleteFirebaseTokenController();

      verify(userServices.deleteFirebaseTokenService()).called(1);
    });

    test('token deletion error', () async {
      when(userServices.deleteFirebaseTokenService())
          .thenThrow(Exception('Network error'));

      await registerUserController.deleteFirebaseTokenController();

      verify(userServices.deleteFirebaseTokenService()).called(1);
    });
  });
}
