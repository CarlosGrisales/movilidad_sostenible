import 'package:appimotion_plus/models/trips/autocomplete_place_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GooglePrediction', () {
    test('fromJson creates correct instance', () {
      final json = {
        'placeId': 'abc123',
        'text': {'text': 'Full Address'},
        'structuredFormat': {
          'mainText': {'text': 'Main St'},
          'secondaryText': {'text': 'City, Country'},
        },
      };

      final prediction = GooglePrediction.fromJson(json);

      expect(prediction.placeId, 'abc123');
      expect(prediction.fullText, 'Full Address');
      expect(prediction.mainText, 'Main St');
      expect(prediction.secondaryText, 'City, Country');
    });

    test('fromJson handles missing fields gracefully', () {
      final prediction = GooglePrediction.fromJson({});

      expect(prediction.placeId, '');
      expect(prediction.fullText, '');
      expect(prediction.mainText, '');
      expect(prediction.secondaryText, '');
    });

    test('toJson returns correct map', () {
      final prediction = GooglePrediction(
        placeId: 'xyz789',
        fullText: 'Another Address',
        mainText: 'Another Main',
        secondaryText: 'Another Secondary',
      );

      final json = prediction.toJson();

      expect(json['placeId'], 'xyz789');
      expect(json['text']['text'], 'Another Address');
      expect(json['structuredFormat']['mainText']['text'], 'Another Main');
      expect(json['structuredFormat']['secondaryText']['text'],
          'Another Secondary');
    });
  });
}
