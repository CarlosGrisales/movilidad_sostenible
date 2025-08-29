import 'dart:convert';
import 'package:appimotion_plus/models/manegement/module_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ModuleModel', () {
    test('fromJson and toJson work correctly with valid data', () {
      final jsonData = {
        "statusCode": 200,
        "isSuccess": true,
        "data": [
          {
            "moduleName": "Test Module",
            "moduleCode": 1,
            "isActive": true,
          },
          {
            "moduleName": "Another Module",
            "moduleCode": 2,
            "isActive": false,
          }
        ],
        "message": "Success",
        "errors": ["Error1", "Error2"]
      };

      final model = ModuleModel.fromJson(jsonData);

      expect(model.statusCode, 200);
      expect(model.isSuccess, true);
      expect(model.data.length, 2);
      expect(model.data[0].moduleName, "Test Module");
      expect(model.data[1].isActive, false);
      expect(model.message, "Success");
      expect(model.errors, ["Error1", "Error2"]);
      expect(moduleResponseFromJson(jsonEncode(jsonData)), isA<ModuleModel>());

      final toJson = model.toJson();
      expect(toJson["statusCode"], 200);
      expect(toJson["isSuccess"], true);
      expect(toJson["data"][0]["moduleName"], "Test Module");
      expect(toJson["data"][1]["moduleCode"], 2);
      expect(toJson["message"], "Success");
      expect(toJson["errors"], ["Error1", "Error2"]);
      expect(moduleResponseToJson(model), jsonEncode(jsonData));
    });

    test('fromJson handles missing fields and nulls', () {
      final jsonData = {
        // statusCode missing
        // isSuccess missing
        "data": null,
        // message missing
        "errors": null
      };

      final model = ModuleModel.fromJson(jsonData);

      expect(model.statusCode, 0);
      expect(model.isSuccess, false);
      expect(model.data, isEmpty);
      expect(model.message, '');
      expect(model.errors, isEmpty);
    });

    test('moduleResponseFromJson and moduleResponseToJson work as expected',
        () {
      const jsonString = '''
      {
        "statusCode": 201,
        "isSuccess": false,
        "data": [
          {"moduleName": "X", "moduleCode": 99, "isActive": true}
        ],
        "message": "msg",
        "errors": []
      }
      ''';

      final model = moduleResponseFromJson(jsonString);
      expect(model.statusCode, 201);
      expect(model.isSuccess, false);
      expect(model.data.length, 1);
      expect(model.data[0].moduleName, "X");
      expect(model.message, "msg");
      expect(model.errors, isEmpty);

      final encoded = moduleResponseToJson(model);
      final decoded = json.decode(encoded);
      expect(decoded["statusCode"], 201);
      expect(decoded["data"][0]["moduleCode"], 99);
    });
  });

  group('ModuleData', () {
    test('fromJson and toJson work correctly', () {
      final jsonData = {
        "moduleName": "ModuleA",
        "moduleCode": 10,
        "isActive": true,
      };

      final data = ModuleData.fromJson(jsonData);
      expect(data.moduleName, "ModuleA");
      expect(data.moduleCode, 10);
      expect(data.isActive, true);

      final toJson = data.toJson();
      expect(toJson["moduleName"], "ModuleA");
      expect(toJson["moduleCode"], 10);
      expect(toJson["isActive"], true);
    });

    test('fromJson handles missing fields', () {
      final data = ModuleData.fromJson({});
      expect(data.moduleName, '');
      expect(data.moduleCode, 0);
      expect(data.isActive, false);
    });
  });
}
