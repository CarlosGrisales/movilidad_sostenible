import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:appimotion_plus/services/super_admin/super_admin_service.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:http/http.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';

import 'super_admin_controller_test.mocks.dart';

@GenerateMocks([SuperAdminServices, UserDataPrefs])
void main() {
  late ProviderContainer container;
  late MockSuperAdminServices mockSuperAdminServices;
  late MockUserDataPrefs mockUserDataPrefs;

  setUp(() {
    // Inicializa los mocks
    mockSuperAdminServices = MockSuperAdminServices();
    mockUserDataPrefs = MockUserDataPrefs();

    // Inicializa el contenedor de Riverpod con overrides para los mocks
    container = ProviderContainer(overrides: [
      customDialogsProvider
          .overrideWithValue(CustomDialogsTesting.customDialogsProvider),
      customProgressDialogProvider
          .overrideWithValue(CustomDialogsTesting.customProgressDialogProvider),
      customSessionDialogsProvider
          .overrideWithValue(CustomDialogsTesting.customSessionDialogsProvider),
      appLocalizationsProvider.overrideWithValue(MockAppLocalizations()),
      userDataPrefsProvider.overrideWithValue(mockUserDataPrefs),
      superAdminControllerProvider.overrideWithProvider(
        Provider((ref) {
          return SuperAdminController(
            mockSuperAdminServices,
            ref.watch(customDialogsProvider),
            ref.watch(appLocalizationsProvider),
            ref.watch(customProgressDialogProvider),
            ref.watch(customSessionDialogsProvider),
            ref.watch(userDataPrefsProvider),
          );
        }),
      ),
    ]);
  });

  tearDown(() {
    reset(mockSuperAdminServices);
    reset(mockUserDataPrefs);
    container.dispose();
  });

  test(
      'superAdminControllerProvider should return a valid SuperAdminController',
      () {
    // Leer el proveedor
    final superAdminController = container.read(superAdminControllerProvider);

    // Verificar que el proveedor devuelva una instancia válida de SuperAdminController
    expect(superAdminController, isA<SuperAdminController>());
  });

  group('genderVerifyController', () {
    test('should return a list of GenderModel when successful', () async {
      const responseBody = '''
      {
        "data": [
          {
            "id": "1",
            "name": "Male",
            "urlIcon": "icon_url",
            "isActive": true
          },
          {
            "id": "2",
            "name": "Female",
            "urlIcon": "icon_url",
            "isActive": false
          }
        ]
      }
      ''';

      when(mockSuperAdminServices.getGenderService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final superAdminController = container.read(superAdminControllerProvider);
      final result = await superAdminController.genderVerifyController();

      expect(result, isA<List<GenderModel>>());
      expect(result.length, 2);
      expect(result.first.id, '1');
      expect(result.first.name, 'Male');
      expect(result.first.isActive, true);
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"data": []}';

      when(mockSuperAdminServices.getGenderService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final superAdminController = container.read(superAdminControllerProvider);
      final result = await superAdminController.genderVerifyController();

      expect(result, isEmpty);
    });

    test('should handle network errors gracefully', () async {
      when(mockSuperAdminServices.getGenderService())
          .thenThrow(Exception('Network error'));

      final superAdminController = container.read(superAdminControllerProvider);

      expect(() async => await superAdminController.genderVerifyController(),
          throwsException);
    });
  });

  group('prefixVerificationController', () {
    test('should return a list of PrefixModel when successful', () async {
      const responseBody = '''
      {
        "data": [
          {
            "id": "1",
            "country": "USA",
            "prefix": "+1"
          },
          {
            "id": "2",
            "country": "Canada",
            "prefix": "+1"
          }
        ]
      }
      ''';

      when(mockSuperAdminServices.getPrefixService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final superAdminController = container.read(superAdminControllerProvider);
      final result = await superAdminController.prefixVerificationController();

      expect(result, isA<List<PrefixModel>>());
      expect(result.length, 2);
      expect(result.first.id, '1');
      expect(result.first.country, 'USA');
      expect(result.first.prefix, '+1');
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"data": []}';

      when(mockSuperAdminServices.getPrefixService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final superAdminController = container.read(superAdminControllerProvider);
      final result = await superAdminController.prefixVerificationController();

      expect(result, isEmpty);
    });

    test('should handle network errors gracefully', () async {
      when(mockSuperAdminServices.getPrefixService())
          .thenThrow(Exception('Network error'));

      final superAdminController = container.read(superAdminControllerProvider);

      expect(
          () async => await superAdminController.prefixVerificationController(),
          throwsException);
    });
  });

  group('maintenanceWindowController', () {
    test('should return true and show error dialog when maintenance is active',
        () async {
      const responseBody = '''
    {
      "data": {
        "maintenance": true
      },
      "message": "Maintenance is active"
    }
    ''';

      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenAnswer((_) async => Response(responseBody, 200));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      expect(result, true);
      verify(container.read(customDialogsProvider).errorAlert(
            title: "¡Ups!",
            description: "Maintenance is active",
          )).called(1);
    });

    test('should return false when maintenance is not active', () async {
      const responseBody = '''
    {
      "data": {
        "maintenance": false
      }
    }
    ''';

      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenAnswer((_) async => Response(responseBody, 200));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      expect(result, false);
    });

    test('should handle 401 error gracefully', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenAnswer((_) async => Response('', 401));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      expect(result, false);
    });

    test('should handle 500 error gracefully', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenAnswer((_) async => Response('', 500));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      // Verificar que `dissmiss` se haya llamado una vez
      verify(container.read(customProgressDialogProvider).dissmiss()).called(4);

      // Verificar el resultado
      expect(result, false);
    });

    test('network error', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenThrow(Exception('Network error'));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      verify(container.read(customProgressDialogProvider).dissmiss()).called(1);
      expect(result, false);
    });

    test('should handle 409 error gracefully', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.maintenanceWindowService())
          .thenAnswer((_) async => Response('', 409));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.maintenanceWindowController();

      expect(result, false);
    });
  });

  group('getDestinationZonesController', () {
    test('should return Zones object when successful', () async {
      const responseBody = '''
    {
      "data": {
        "zoneId": "1",
        "country": "Country 1",
        "countryState": {
          "stateId": "2",
          "state": "State 1",
          "city": {
            "cityId": "3",
            "cityName": "City 1"
          }
        }
      }
    }
    ''';

      // Configurar el mock del servicio
      when(mockSuperAdminServices.getZonesService(
        country: anyNamed('country'),
        state: anyNamed('state'),
        city: anyNamed('city'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.getDestinationZonesController(
        data: ['Country 1', 'State 1', 'City 1'],
      );

      expect(result, isA<Zones>());
      expect(result?.zone.zoneId, '1');
      expect(result?.zone.country, 'Country 1');
      expect(result?.zone.countryState.stateId, '2');
      expect(result?.zone.countryState.state, 'State 1');
      expect(result?.zone.countryState.city.cityId, '3');
      expect(result?.zone.countryState.city.cityName, 'City 1');
    });

    test('should return null when response is empty', () async {
      const responseBody = '{}';

      // Configurar el mock del servicio
      when(mockSuperAdminServices.getZonesService(
        country: anyNamed('country'),
        state: anyNamed('state'),
        city: anyNamed('city'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método y verificar el resultado
      final result = await superAdminController.getDestinationZonesController(
        data: ['Country 1', 'State 1', 'City 1'],
      );

      expect(result, isNull);
    });
  });

  group('getUserZonesController', () {
    test('should set user zones when successful', () async {
      const responseBody = '''
    {
      "data": {
        "zoneId": "1",
        "country": "Country 1",
        "countryState": {
          "stateId": "2",
          "state": "State 1",
          "city": {
            "cityId": "3",
            "cityName": "City 1"
          }
        }
      }
    }
    ''';

      // Configurar el mock del servicio
      when(mockSuperAdminServices.getZonesService(
        country: anyNamed('country'),
        state: anyNamed('state'),
        city: anyNamed('city'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      // Configurar los mocks de UserDataPrefs
      when(mockUserDataPrefs.isUserInZone(any)).thenAnswer((_) async => true);
      when(mockUserDataPrefs.setZoneId(any)).thenAnswer((_) async => true);
      when(mockUserDataPrefs.setZoneName(any)).thenAnswer((_) async => true);

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método
      await superAdminController.getUserZonesController(
        data: ['Country 1', 'State 1', 'City 1'],
      );

      // Verificar las interacciones con los mocks
      verify(mockUserDataPrefs.isUserInZone(true)).called(1);
      verify(mockUserDataPrefs.setZoneId(['1', '2', '3'])).called(1);
      verify(mockUserDataPrefs.setZoneName(['Country 1', 'State 1', 'City 1']))
          .called(1);
    });

    test('should handle 404 response gracefully', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.getZonesService(
        country: anyNamed('country'),
        state: anyNamed('state'),
        city: anyNamed('city'),
      )).thenAnswer((_) async => Response('', 404));

      // Configurar los mocks de UserDataPrefs
      when(mockUserDataPrefs.isUserInZone(any)).thenAnswer((_) async => true);
      when(mockUserDataPrefs.deleteZoneId()).thenAnswer((_) async => true);
      when(mockUserDataPrefs.deleteZoneName()).thenAnswer((_) async => true);

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método
      await superAdminController.getUserZonesController(
        data: ['Country 1', 'State 1', 'City 1'],
      );

      // Verificar las interacciones con los mocks
      verify(mockUserDataPrefs.isUserInZone(false)).called(1);
      verify(mockUserDataPrefs.deleteZoneId()).called(1);
      verify(mockUserDataPrefs.deleteZoneName()).called(1);

      // Verificar que se haya mostrado el diálogo de error
      verify(container.read(customDialogsProvider).errorAlert(
            title: container
                .read(appLocalizationsProvider)
                .zones_controller_dialog_error_title_text,
            description: container
                .read(appLocalizationsProvider)
                .zones_controller_dialog_error_description_text,
          )).called(1);
    });

    test('network error', () async {
      // Configurar el mock del servicio
      when(mockSuperAdminServices.getZonesService(
        country: anyNamed('country'),
        state: anyNamed('state'),
        city: anyNamed('city'),
      )).thenThrow(Exception('Network error'));

      // Obtener el controlador desde el proveedor
      final superAdminController = container.read(superAdminControllerProvider);

      // Ejecutar el método
      await superAdminController.getUserZonesController(
        data: ['Country 1', 'State 1', 'City 1'],
      );

      // Verificar que no haya lanzado excepciones
      verifyNever(mockUserDataPrefs.isUserInZone(any));
    });
  });
}
