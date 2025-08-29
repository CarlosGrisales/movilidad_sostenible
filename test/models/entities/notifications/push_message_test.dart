import 'package:appimotion_plus/models/entities/notifications/push_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PushMessage', () {
    test('should create an instance with required fields', () {
      final now = DateTime.now();
      final message = PushMessage(
        messageId: '123',
        title: 'Test Title',
        body: 'Test Body',
        sentDate: now,
      );

      expect(message.messageId, '123');
      expect(message.title, 'Test Title');
      expect(message.body, 'Test Body');
      expect(message.sentDate, now);
      expect(message.data, isNull);
      expect(message.imageUrl, isNull);
    });

    test('should create an instance with all fields', () {
      final now = DateTime.now();
      final data = {'key': 'value'};
      final message = PushMessage(
        messageId: '456',
        title: 'Another Title',
        body: 'Another Body',
        sentDate: now,
        data: data,
        imageUrl: 'https://example.com/image.png',
      );

      expect(message.messageId, '456');
      expect(message.title, 'Another Title');
      expect(message.body, 'Another Body');
      expect(message.sentDate, now);
      expect(message.data, data);
      expect(message.imageUrl, 'https://example.com/image.png');
    });

    test('toString returns expected string', () {
      final now = DateTime.parse('2024-01-01T12:00:00.000');
      final message = PushMessage(
        messageId: '789',
        title: 'Title',
        body: 'Body',
        sentDate: now,
        data: {'foo': 'bar'},
        imageUrl: 'img.png',
      );

      final str = message.toString();
      expect(str, contains('messageId: 789'));
      expect(str, contains('title: Title'));
      expect(str, contains('body: Body'));
      expect(str, contains('sentDate: 2024-01-01 12:00:00.000'));
      expect(str, contains('data: {foo: bar}'));
      expect(str, contains('imageUrl: img.png'));
    });
  });
}
