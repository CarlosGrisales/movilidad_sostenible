import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/userscore_service.dart';
import '../../init_data.dart';
import 'userscore_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late UserscoreService userScoreService;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockClient = MockClient();
    userScoreService = UserscoreService(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(UserscoreService(), isA<UserscoreService>());
  });

  group('getUserScore', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await userScoreService.gettopincurrentcampaign();

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await userScoreService.gettopincurrentcampaign(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
