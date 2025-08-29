import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/employees/vehicle_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/vehicle_model_service.dart';
import '../../init_data.dart';
import 'vehicle_model_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late VehicleServices vehicleModelService;
  final data = VehicleModel(
    brand: 'Test Brand',
    color: 'Test Color',
    plate: 'ABC123',
    numberOfSeats: 1,
    usualTransportation: UsualTransportation(
      transportationId: 'defaultId',
      transportationName: 'defaultName',
    ),
  );

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockClient = MockClient();
    vehicleModelService = VehicleServices(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(VehicleServices(), isA<VehicleServices>());
  });

  group('createVehicleService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await vehicleModelService.createVehicleService(data);
      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(() async => await vehicleModelService.createVehicleService(data),
          throwsA(isA<Exception>()));
    });
  });

  group('getVehiclesService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await vehicleModelService.getVehiclesService();

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await vehicleModelService.getVehiclesService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('deleteVehicleService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await vehicleModelService.deleteVehicleService('ABC123');

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await vehicleModelService.deleteVehicleService('ABC123'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateVehicleService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await vehicleModelService.updateVehicleService(data);

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await vehicleModelService.updateVehicleService(data),
        throwsA(isA<Exception>()),
      );
    });
  });
}
