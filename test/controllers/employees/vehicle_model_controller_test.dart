import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/employees/vehicle_model_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'vehicle_model_controller_test.mocks.dart';

@GenerateMocks([VehicleServices])
void main() {
  late VehicleController vehicleController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final vehicleService = MockVehicleServices();

  final vehicleModel = VehicleModel(
      brand: 'Toyota',
      color: 'Red',
      plate: 'ABC123',
      numberOfSeats: 5,
      usualTransportation: UsualTransportation(
          transportationId: 'defaultId', transportationName: 'defaultName'));

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(
      description: anyNamed('description'),
    )).thenAnswer((_) {});
    vehicleController = VehicleController(
      vehicleService,
      customDialogs,
      customSessionDialogs,
      customProgressDialog,
      appLocalizations,
    );
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(vehicleService);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
    ]);

    expect(container.read(vehicleControllerProvider), isA<VehicleController>());
  });

  group('createVehicle', () {
    test('success', () async {
      when(vehicleService.createVehicleService(any))
          .thenAnswer((_) async => Response('', 200));

      final result =
          await vehicleController.createVehicle(vehicleModel: vehicleModel);

      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('session expired', () async {
      when(vehicleService.createVehicleService(any))
          .thenAnswer((_) async => Response('Error', 401));
      final result =
          await vehicleController.createVehicle(vehicleModel: vehicleModel);
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('handleError', () async {
      when(vehicleService.createVehicleService(any))
          .thenThrow(Exception('Network error'));
      final result =
          await vehicleController.createVehicle(vehicleModel: vehicleModel);
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('updateVehicle', () {
    test('success', () async {
      when(vehicleService.updateVehicleService(any))
          .thenAnswer((_) async => Response('', 200));

      final result = await vehicleController.updateVehicle(vehicleModel);

      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('bad request', () async {
      when(vehicleService.updateVehicleService(any))
          .thenAnswer((_) async => Response('Error', 400));

      final result = await vehicleController.updateVehicle(vehicleModel);

      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('handleError', () async {
      when(vehicleService.updateVehicleService(any))
          .thenThrow(Exception('Network error'));

      final result = await vehicleController.updateVehicle(vehicleModel);

      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('deleteVehicle', () {
    test('success', () async {
      when(vehicleService.deleteVehicleService(any))
          .thenAnswer((_) async => Response('', 200));

      await vehicleController.deleteVehicle(vehicleId: '123');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.approvedAlert(
        description: anyNamed('description'),
      )).called(1);
    });

    test('internal error server', () async {
      when(vehicleService.deleteVehicleService(any))
          .thenAnswer((_) async => Response('Error', 500));

      await vehicleController.deleteVehicle(vehicleId: '123');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('handleError', () async {
      when(vehicleService.deleteVehicleService(any))
          .thenThrow(Exception('Network error'));

      await vehicleController.deleteVehicle(vehicleId: '123');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('getAllVehiclesAll', () {
    final jsonData = {
      'data': [
        vehicleModel.toJson(),
      ]
    };
    test('success', () async {
      when(vehicleService.getVehiclesService())
          .thenAnswer((_) async => Response(jsonEncode(jsonData), 200));

      final result = await vehicleController.getAllVehiclesAll();

      expect(result, isA<List<VehicleModel>>());
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('internal error server', () async {
      when(vehicleService.getVehiclesService())
          .thenAnswer((_) async => Response('Error', 500));

      final result = await vehicleController.getAllVehiclesAll();

      expect(result, isA<List<VehicleModel>>());
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('handleError', () async {
      when(vehicleService.getVehiclesService())
          .thenThrow(Exception('Network error'));

      final result = await vehicleController.getAllVehiclesAll();

      expect(result, isA<List<VehicleModel>>());
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });
}
