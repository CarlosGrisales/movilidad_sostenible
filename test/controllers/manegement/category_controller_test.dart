import 'dart:convert';

import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/services/manegement/category_services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../init_data.dart';
import 'category_controller_test.mocks.dart';

@GenerateMocks([CategoryServices])
void main() {
  late CategoryController categoryController;
  final MockCategoryServices mockCategoryServices = MockCategoryServices();

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    categoryController = CategoryController(mockCategoryServices);
  });

  tearDown(() {
    reset(mockCategoryServices); // Resetea el mock correctamente
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      categoryControllerProvider.overrideWithValue(categoryController),
    ]);
    final controller = container.read(categoryControllerProvider);

    expect(controller, isA<CategoryController>());
  });

  group('categoryVerifyController', () {
    test('should return a list of categories when successful', () async {
      when(mockCategoryServices.getCategoryService(
        clienteId: anyNamed('clienteId'),
        idCountry: anyNamed('idCountry'),
        idState: anyNamed('idState'),
        idCity: anyNamed('idCity'),
      )).thenAnswer((_) async => Response(
          jsonEncode({
            'data': [json]
          }),
          200));

      final result = await categoryController.categoryVerifyController(
        clienteId: '',
        email: '',
        firstInformationModel: FirstInformationModel(
          userId: '',
          name: '',
          lastName: '',
          birthDate: '',
          prefix: '',
          phone: '',
          genderId: '',
        ),
        workInformationModel: WorkInformationModel(
          zoneId: '',
          estadoId: '',
          ciudadId: '',
          direccion: '',
          sedeId: '',
          dependenciaId: '',
          worksDays: [],
          terminos: false,
          datosPersonles: false,
        ),
      );

      expect(result, isA<List<CategoryClaimsModel>>());
    });

    test('data is null', () async {
      when(mockCategoryServices.getCategoryService(
        clienteId: anyNamed('clienteId'),
        idCountry: anyNamed('idCountry'),
        idState: anyNamed('idState'),
        idCity: anyNamed('idCity'),
      )).thenAnswer((_) async => Response(jsonEncode({'data': null}), 200));

      final result = await categoryController.categoryVerifyController(
        clienteId: '',
        email: '',
        firstInformationModel: FirstInformationModel(
          userId: '',
          name: '',
          lastName: '',
          birthDate: '',
          prefix: '',
          phone: '',
          genderId: '',
        ),
        workInformationModel: WorkInformationModel(
          zoneId: '',
          estadoId: '',
          ciudadId: '',
          direccion: '',
          sedeId: '',
          dependenciaId: '',
          worksDays: [],
          terminos: false,
          datosPersonles: false,
        ),
      );

      expect(result, isEmpty);
    });

    test('network error', () async {
      when(mockCategoryServices.getCategoryService(
        clienteId: anyNamed('clienteId'),
        idCountry: anyNamed('idCountry'),
        idState: anyNamed('idState'),
        idCity: anyNamed('idCity'),
      )).thenThrow(Exception('Network error'));

      final result = await categoryController.categoryVerifyController(
        clienteId: '',
        email: '',
        firstInformationModel: FirstInformationModel(
          userId: '',
          name: '',
          lastName: '',
          birthDate: '',
          prefix: '',
          phone: '',
          genderId: '',
        ),
        workInformationModel: WorkInformationModel(
          zoneId: '',
          estadoId: '',
          ciudadId: '',
          direccion: '',
          sedeId: '',
          dependenciaId: '',
          worksDays: [],
          terminos: false,
          datosPersonles: false,
        ),
      );

      expect(result, isEmpty);
    });

    test('should return an empty list when failed', () async {
      when(mockCategoryServices.getCategoryService(
        clienteId: anyNamed('clienteId'),
        idCountry: anyNamed('idCountry'),
        idState: anyNamed('idState'),
        idCity: anyNamed('idCity'),
      )).thenAnswer((_) async => Response('{"message": "Error"}', 400));

      final result = await categoryController.categoryVerifyController(
        clienteId: '123',
        email: 'test@example.com',
        firstInformationModel: FirstInformationModel(
            userId: '',
            name: '',
            lastName: '',
            birthDate: '',
            prefix: '',
            phone: '',
            genderId: ''),
        workInformationModel: WorkInformationModel(
          zoneId: '1',
          estadoId: '2',
          ciudadId: '3',
          direccion: '',
          sedeId: '',
          dependenciaId: '',
          worksDays: [],
          terminos: true,
          datosPersonles: true,
        ),
      );

      expect(result, isEmpty);
    });

    test('should handle exceptions', () async {
      when(mockCategoryServices.getCategoryService(
        clienteId: anyNamed('clienteId'),
        idCountry: anyNamed('idCountry'),
        idState: anyNamed('idState'),
        idCity: anyNamed('idCity'),
      )).thenThrow(Exception('Network error'));

      final result = await categoryController.categoryVerifyController(
        clienteId: '123',
        email: 'test@example.com',
        firstInformationModel: FirstInformationModel(
            userId: '',
            name: '',
            lastName: '',
            birthDate: '',
            prefix: '',
            phone: '',
            genderId: ''),
        workInformationModel: WorkInformationModel(
          zoneId: '1',
          estadoId: '2',
          ciudadId: '3',
          direccion: '',
          sedeId: '',
          dependenciaId: '',
          worksDays: [],
          terminos: true,
          datosPersonles: true,
        ),
      );

      expect(result, isEmpty);
    });
  });

  group('categoryVerifyClaimsController', () {
    test('should return a list of claims when successful', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Claim 1"}]}';

      when(mockCategoryServices.getCategoryClaimsService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await categoryController.categoryVerifyClaimsController();

      expect(result, isA<List<CategoryClaimsModel>>());
    });

    test('should return an empty list when failed', () async {
      when(mockCategoryServices.getCategoryClaimsService())
          .thenAnswer((_) async => Response('{"message": "Error"}', 400));

      final result = await categoryController.categoryVerifyClaimsController();

      expect(result, isEmpty);
    });

    test('should handle exceptions', () async {
      when(mockCategoryServices.getCategoryClaimsService())
          .thenThrow(Exception('Network error'));

      final result = await categoryController.categoryVerifyClaimsController();

      expect(result, isEmpty);
    });
  });

  group('vehicleVerifyClaimsController', () {
    test('should return a list of vehicle types when successful', () async {
      const responseBody =
          '{"data": [{"vehicleTypes": [{"id": "1", "name": "Vehicle Type 1"}]}]}';

      when(mockCategoryServices.getCategoryClaimsService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await categoryController.vehicleVerifyClaimsController();

      expect(result, isA<List<VehicleTypeModel>>());
    });

    test('should return a list of vehicle types when null', () async {
      const responseBody = '{"data": [{"vehicleTypes": null}]}';

      when(mockCategoryServices.getCategoryClaimsService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await categoryController.vehicleVerifyClaimsController();

      expect(result, isEmpty);
    });

    test('should return an empty list when failed', () async {
      when(mockCategoryServices.getCategoryClaimsService())
          .thenAnswer((_) async => Response('{"message": "Error"}', 400));

      final result = await categoryController.vehicleVerifyClaimsController();

      expect(result, isEmpty);
    });

    test('should handle exceptions', () async {
      when(mockCategoryServices.getCategoryClaimsService())
          .thenThrow(Exception('Network error'));

      final result = await categoryController.vehicleVerifyClaimsController();

      expect(result, isEmpty);
    });
  });

  group('categorySuggestedController', () {
    test('should return a list of suggested vehicles when successful',
        () async {
      const responseBody = '{"data": [{"id": "1", "name": "Vehicle 1"}]}';

      when(mockCategoryServices.categorySuggestedService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await categoryController.categorySuggestedController(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
      );

      expect(result, isA<List<VehicleSuggestedModel>>());
    });

    test('should throw an exception when failed', () async {
      when(mockCategoryServices.categorySuggestedService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
      )).thenAnswer((_) async => Response('{"message": "Error"}', 400));

      expect(
        () async => await categoryController.categorySuggestedController(
          origin: const LatLng(37.7749, -122.4194),
          destination: const LatLng(37.7749, -122.4194),
        ),
        throwsException,
      );
    });

    test('should handle exceptions', () async {
      when(mockCategoryServices.categorySuggestedService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await categoryController.categorySuggestedController(
          origin: const LatLng(37.7749, -122.4194),
          destination: const LatLng(37.7749, -122.4194),
        ),
        throwsException,
      );
    });
  });
}
