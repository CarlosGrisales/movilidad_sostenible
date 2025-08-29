import 'package:appimotion_plus/services/identity/authentication_with_appimotion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import 'authentication_with_appimotion_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  final client = MockClient();
  late AuthenticationAppimotionService authenticationAppimotionService;
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    authenticationAppimotionService =
        AuthenticationAppimotionService(httpClient: client);
  });

  test('AuthenticationAppimotionService should be created', () {
    expect(AuthenticationAppimotionService(),
        isA<AuthenticationAppimotionService>());
  });

  test('loginMobileAppsServices should return a token', () async {
    when(client.get(any, headers: anyNamed('headers')))
        .thenAnswer((_) async => http.Response('{"token": "test_token"}', 200));
    final response =
        await authenticationAppimotionService.loginMobileAppsServices();
    expect(response, isNotNull);
    verify(client.get(any, headers: anyNamed('headers'))).called(1);
  });

  test('loginMobileAppsServices exception handling', () async {
    when(client.get(any, headers: anyNamed('headers')))
        .thenThrow(Exception('Network error'));
    expect(
        () async =>
            await authenticationAppimotionService.loginMobileAppsServices(),
        throwsA(isA<Exception>()));
  });
}
