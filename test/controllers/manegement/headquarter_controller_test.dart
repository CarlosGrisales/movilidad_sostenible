import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/manegement/headquarter_controller.dart';
import 'package:appimotion_plus/services/manegement/headquarter_services.dart';

import 'package:http/http.dart';

import '../../init_data.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'headquarter_controller_test.mocks.dart';

@GenerateMocks([HeadquarterServices])
void main() {
  late HeadquarterController headquarterController;
  late MockHeadquarterServices mockHeadquarterServices;
  final mockCustomDialogs = CustomDialogsTesting.customDialogsProvider;
  final mockCustomProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    mockHeadquarterServices = MockHeadquarterServices();

    when(mockCustomProgressDialog.show()).thenAnswer((_) {});
    when(mockCustomProgressDialog.dissmiss()).thenAnswer((_) {});
    when(mockCustomDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(mockCustomDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});

    headquarterController = HeadquarterController(
      mockHeadquarterServices,
      mockCustomDialogs,
      mockCustomProgressDialog,
    );
  });

  tearDown(() {
    reset(mockHeadquarterServices);
    reset(mockCustomDialogs);
    reset(mockCustomProgressDialog);
  });

  test('init provider', () {
    final container = ProviderContainer(
      overrides: [
        customDialogsProvider.overrideWithValue(mockCustomDialogs),
        customProgressDialogProvider
            .overrideWithValue(mockCustomProgressDialog),
      ],
    );
    expect(container.read(headquarterControllerProvider),
        isA<HeadquarterController>());
  });

  group('headquarterVerifyController', () {
    test('should return a list of headquarters when successful', () async {
      const responseBody = '''
{
  "data": [
    {
      "id": "1",
      "headquartersName": "HQ 1",
      "area": [
        {
          "areaId": "1",
          "areaName": "Area 1",
          "isActive": true
        }
      ],
      "headquarterZone": {
        "zoneId": "1",
        "country": "Country 1",
        "countryState": {
          "stateId": "1",
          "state": "State 1",
          "cities": {
            "cityId": "1",
            "cityName": "City 1"
          }
        }
      }
    }
  ]
}
''';

      const zoneResponseBody = '''
{
  "data": {
    "zoneId": "1",
    "country": "Country 1",
    "countryState": {
      "stateId": "1",
      "state": "State 1",
      "cities": {
        "cityId": "1",
        "cityName": "City 1"
      }
    }
  }
}
''';

      const areaResponseBody = '''
{
  "data": [
    {
      "areaId": "1",
      "areaName": "Area 1",
      "isActive": true
    },
    {
      "areaId": "2",
      "areaName": "Area 2",
      "isActive": false
    }
  ]
}
''';

      when(mockHeadquarterServices.headquarterGetService(
              clientId: anyNamed('clientId')))
          .thenAnswer((_) async => Response(responseBody, 200));
      when(mockHeadquarterServices.headquarterZoneService(
              headquarterId: anyNamed('headquarterId')))
          .thenAnswer((_) async => Response(zoneResponseBody, 200));
      when(mockHeadquarterServices.headquarterAreaService(
              clientId: anyNamed('clientId')))
          .thenAnswer((_) async => Response(areaResponseBody, 200));

      final result = await headquarterController.headquarterVerifyController(
          clientId: '123');

      expect(result, isA<List<HeadquartersModel>>());
      expect(result.first.headquartersName, 'HQ 1');
      expect(result.first.areas.length, 2);
      expect(result.first.headquartersZone?.zoneId, '1');
    });

    test('should handle exceptions', () async {
      when(mockHeadquarterServices.headquarterGetService(
              clientId: anyNamed('clientId')))
          .thenThrow(Exception('Network error'));

      expect(
        () async => await headquarterController.headquarterVerifyController(
            clientId: '123'),
        throwsException,
      );
    });
  });

  group('getHeadquarterFavoritePlaceController', () {
    test('should return a list of favorite places when successful', () async {
      const responseBody = '''
{
  "data": [
    {
      "id": "1",
      "latitude": 37.7749,
      "longitude": -122.4194,
      "addressDestination": "123 Main St, San Francisco, CA",
      "namePlace": "Favorite Place 1"
    },
    {
      "id": "2",
      "latitude": 37.7749,
      "longitude": -122.4194,
      "address": "456 Elm St, San Francisco, CA",
      "headquartersName": "Headquarters 2"
    }
  ]
}
''';

      when(mockHeadquarterServices.getHeadquarterFavoriteLocations())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result =
          await headquarterController.getHeadquarterFavoritePlaceController();

      expect(result, isA<List<FavoritePlaceModel>>());
      expect(result.first.namePlace, 'Favorite Place 1');
    });

    test('should return an empty list when failed', () async {
      const responseBody = '{"message": "Error"}';

      when(mockHeadquarterServices.getHeadquarterFavoriteLocations())
          .thenAnswer((_) async => Response(responseBody, 400));

      final result =
          await headquarterController.getHeadquarterFavoritePlaceController();

      expect(result, isEmpty);
    });

    test('should handle exceptions', () async {
      when(mockHeadquarterServices.getHeadquarterFavoriteLocations())
          .thenThrow(Exception('Network error'));

      final result =
          await headquarterController.getHeadquarterFavoritePlaceController();

      expect(result, isEmpty);
    });
  });
}
