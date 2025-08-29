import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/user_configuration.dart';

import '../../init_data.dart';

import 'user_configuration_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late UserConfiguracionService userConfiguracionService;
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });
  setUp(() {
    mockClient = MockClient();
    userConfiguracionService = UserConfiguracionService(httpClient: mockClient);
  });
  tearDown(() {
    reset(mockClient);
  });
  test('instance creation', () {
    expect(UserConfiguracionService(), isA<UserConfiguracionService>());
  });

  group('verificationCodeService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await userConfiguracionService.verificationCodeService(
        registedCode: '123456',
        email: 'test@example.com',
      );

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await userConfiguracionService.verificationCodeService(
          registedCode: '123456',
          email: 'test@example.com',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('resendverificationService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await userConfiguracionService.resendverificationService(
        email: 'test@example.com',
      );

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await userConfiguracionService.resendverificationService(
          email: 'test@example.com',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });
}
