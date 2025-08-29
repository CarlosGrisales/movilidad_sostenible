import 'package:appimotion_plus/services/identity/authentication_with_entraid.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import 'authentication_with_entraid_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  final client = MockClient();
  late AuthenticationMicrosoftAPIService microsoftAuthService;
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    microsoftAuthService =
        AuthenticationMicrosoftAPIService(httpClient: client);
  });

  test('AuthenticationMicrosoftAPIService should be created', () {
    expect(AuthenticationMicrosoftAPIService(),
        isA<AuthenticationMicrosoftAPIService>());
  });

  test('loginUserMicrosoftService should return a token', () async {
    when(client.post(any, headers: anyNamed('headers'), body: anyNamed('body')))
        .thenAnswer((_) async => http.Response('', 200));
    final response = await microsoftAuthService.loginUserMicrosoftService(
        token: 'test_token');
    expect(response, isNotNull);
    verify(client.post(any,
            headers: anyNamed('headers'), body: anyNamed('body')))
        .called(1);
  });

  test('loginUserMicrosoftService exception handling', () async {
    when(client.post(any, headers: anyNamed('headers'), body: anyNamed('body')))
        .thenThrow(Exception('Network error'));
    expect(
        () async => await microsoftAuthService.loginUserMicrosoftService(
            token: 'test_token'),
        throwsA(isA<Exception>()));
  });
}
