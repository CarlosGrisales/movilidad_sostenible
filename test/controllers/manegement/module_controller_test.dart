import 'package:appimotion_plus/models/manegement/module_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/manegement/module_controller.dart';
import 'package:appimotion_plus/services/manegement/module_services.dart';

import 'package:http/http.dart';

import 'module_controller_test.mocks.dart';

@GenerateMocks([ModuleServices])
void main() {
  late ModuleController moduleController;
  late MockModuleServices mockModuleServices;

  setUp(() {
    mockModuleServices = MockModuleServices();
    moduleController = ModuleController(mockModuleServices);
  });

  tearDown(() {
    reset(mockModuleServices);
  });

  test('init provider', () {
    final container = ProviderContainer();
    expect(container.read(moduleControllerProvider), isA<ModuleController>());
  });

  group('getModuleController', () {
    test('should return a ModuleModel when successful', () async {
      const responseBody = '''
      {
        "id": "1",
        "name": "Module 1",
        "description": "This is a test module"
      }
      ''';

      when(mockModuleServices.getmoduleInformationService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await moduleController.getModuleController();

      expect(result, isA<ModuleModel>());
    });

    test('should return null when failed with unknown error', () async {
      when(mockModuleServices.getmoduleInformationService())
          .thenAnswer((_) async => Response('{"message": "Error"}', 500));

      final result = await moduleController.getModuleController();

      expect(result, isNull);
    });

    test('should handle exceptions gracefully', () async {
      when(mockModuleServices.getmoduleInformationService())
          .thenThrow(Exception('Network error'));

      final result = await moduleController.getModuleController();

      expect(result, isNull);
    });
  });
}
