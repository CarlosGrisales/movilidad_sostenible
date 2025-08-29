import 'package:appimotion_plus/models/notification/notification_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationModel', () {
    test('fromJson and toJson work correctly', () {
      final json = {
        'statusCode': 200,
        'isSuccess': true,
        'data': [
          {
            'id': '1',
            'detail': {'type': 1, 'typeNotification': 'info'},
            'header': {'title': 'Title', 'subtitle': 'Subtitle'},
            'body': {'content': 'Content'},
            'recipients': {
              'userId': 'user1',
              'email': 'test@example.com',
              'readStatus': 'unread'
            },
            'statusNotification': 'sent',
            'data': {'key': 'value'},
            'additionalData': '2024-06-01'
          }
        ]
      };

      final model = NotificationModel.fromJson(json);

      expect(model.statusCode, 200);
      expect(model.isSuccess, true);
      expect(model.data, isA<List<NotificationData>>());
      expect(model.data!.first.id, '1');
      expect(model.data!.first.detail!.type, 1);
      expect(model.data!.first.detail!.typeNotification, 'info');
      expect(model.data!.first.header!.title, 'Title');
      expect(model.data!.first.header!.subtitle, 'Subtitle');
      expect(model.data!.first.body!.content, 'Content');
      expect(model.data!.first.recipients!.userId, 'user1');
      expect(model.data!.first.recipients!.email, 'test@example.com');
      expect(model.data!.first.recipients!.readStatus, 'unread');
      expect(model.data!.first.statusNotification, 'sent');
      expect(model.data!.first.additionalData, {'key': 'value'});
      expect(model.data!.first.sendDate, '2024-06-01');

      final toJson = model.toJson();
      expect(toJson['statusCode'], 200);
      expect(toJson['isSuccess'], true);
      expect(toJson['date'], isA<List<NotificationData>?>());
    });
  });

  group('NotificationData', () {
    test('fromJson and toJson work correctly', () {
      final json = {
        'id': '2',
        'detail': {'type': 2, 'typeNotification': 'alert'},
        'header': {'title': 'Header', 'subtitle': 'Sub'},
        'body': {'content': 'Body content'},
        'recipients': {
          'userId': 'user2',
          'email': 'user2@example.com',
          'readStatus': 'read'
        },
        'statusNotification': 'delivered',
        'data': {'foo': 'bar'},
        'additionalData': '2024-06-02'
      };

      final data = NotificationData.fromJson(json);

      expect(data.id, '2');
      expect(data.detail!.type, 2);
      expect(data.detail!.typeNotification, 'alert');
      expect(data.header!.title, 'Header');
      expect(data.header!.subtitle, 'Sub');
      expect(data.body!.content, 'Body content');
      expect(data.recipients!.userId, 'user2');
      expect(data.recipients!.email, 'user2@example.com');
      expect(data.recipients!.readStatus, 'read');
      expect(data.statusNotification, 'delivered');
      expect(data.additionalData, {'foo': 'bar'});
      expect(data.sendDate, '2024-06-02');

      final toJson = data.toJson();
      expect(toJson['id'], '2');
      expect(toJson['detail'], isA<Detail?>());
      expect(toJson['header'], isA<Header?>());
      expect(toJson['body'], isA<Body?>());
      expect(toJson['recipients'], isA<Recipients?>());
      expect(toJson['statusNotification'], 'delivered');
      expect(toJson['data'], {'foo': 'bar'});
      expect(toJson['additionalData'], {'foo': 'bar'});
    });
  });

  group('Detail', () {
    test('fromJson and toJson', () {
      final json = {'type': 3, 'typeNotification': 'warning'};
      final detail = Detail.fromJson(json);
      expect(detail.type, 3);
      expect(detail.typeNotification, 'warning');
      expect(detail.toJson(), json);
    });
  });

  group('Header', () {
    test('fromJson and toJson', () {
      final json = {'title': 'T', 'subtitle': 'S'};
      final header = Header.fromJson(json);
      expect(header.title, 'T');
      expect(header.subtitle, 'S');
      expect(header.toJson(), json);
    });
  });

  group('Body', () {
    test('fromJson and toJson', () {
      final json = {'content': 'Test content'};
      final body = Body.fromJson(json);
      expect(body.content, 'Test content');
      expect(body.toJson(), json);
    });
  });

  group('Recipients', () {
    test('fromJson and toJson', () {
      final json = {
        'userId': 'u3',
        'email': 'u3@example.com',
        'readStatus': 'pending'
      };
      final recipients = Recipients.fromJson(json);
      expect(recipients.userId, 'u3');
      expect(recipients.email, 'u3@example.com');
      expect(recipients.readStatus, 'pending');
      expect(recipients.toJson(), json);
    });
  });
}
