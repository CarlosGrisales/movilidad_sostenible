import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/point_user_service.dart';

import '../../init_data.dart';

import 'point_user_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late PointsService pointUserService;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockClient = MockClient();
    pointUserService = PointsService(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(PointsService(), isA<PointsService>());
  });

  test('getUserCampaignService response on success', () async {
    final mockResponse = http.Response('{"points":100}', 200);

    when(mockClient.get(
      any,
      headers: anyNamed('headers'),
    )).thenAnswer((_) async => mockResponse);

    final response = await pointUserService.getUserCampaignService();

    expect(response.statusCode, 200);
    expect(response.body, contains('points'));
  });

  test('getUserCampaignService throws Exception on error', () async {
    when(mockClient.get(
      any,
      headers: anyNamed('headers'),
    )).thenThrow(Exception('Network error'));

    expect(
      () async => await pointUserService.getUserCampaignService(),
      throwsA(isA<Exception>()),
    );
  });
}
