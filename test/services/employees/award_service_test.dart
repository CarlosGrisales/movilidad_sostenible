import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/award_service.dart';

import '../../init_data.dart';
import 'award_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('AwardService', () {
    late MockClient mockClient;
    late AwardService awardService;

    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      iniDataTest();
    });

    setUp(() {
      mockClient = MockClient();
      awardService = AwardService(httpClient: mockClient);
    });

    tearDown(() {
      reset(mockClient);
    });

    test('instance creation', () {
      expect(AwardService(), isA<AwardService>());
    });

    test('userRedeemAward returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response =
          await awardService.userRedeemAward('campaign123', 'award456');

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('userRedeemAward throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async =>
            await awardService.userRedeemAward('campaign123', 'award456'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
