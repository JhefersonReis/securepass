import 'package:flutter_test/flutter_test.dart';
import 'package:secure_pass/src/pages/vault/data/models/vault_model.dart';

void main() {
  group('PasswordItem', () {
    test('fromJson creates correct instance', () {
      final json = {
        'id': '1',
        'name': 'Google',
        'password': 'password123',
        'username': 'user@gmail.com',
        'url': 'google.com',
        'note': 'My note',
      };

      final item = PasswordItem.fromJson(json);

      expect(item.id, '1');
      expect(item.name, 'Google');
      expect(item.password, 'password123');
      expect(item.username, 'user@gmail.com');
      expect(item.url, 'google.com');
      expect(item.note, 'My note');
    });

    test('toJson creates correct map', () {
      final item = PasswordItem(
        id: '1',
        name: 'Google',
        password: 'password123',
        username: 'user@gmail.com',
        url: 'google.com',
        note: 'My note',
      );

      final json = item.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Google');
      expect(json['password'], 'password123');
      expect(json['username'], 'user@gmail.com');
      expect(json['url'], 'google.com');
      expect(json['note'], 'My note');
    });
  });

  group('PasswordGroup', () {
    test('fromJson creates correct instance', () {
      final json = {
        'id': 'g1',
        'name': 'Work',
        'items': [
          {
            'id': '1',
            'name': 'Slack',
            'password': 'pass',
          },
        ],
      };

      final group = PasswordGroup.fromJson(json);

      expect(group.id, 'g1');
      expect(group.name, 'Work');
      expect(group.items.length, 1);
      expect(group.items.first.name, 'Slack');
    });

    test('toJson creates correct map', () {
      final group = PasswordGroup(
        id: 'g1',
        name: 'Work',
        items: [
          PasswordItem(id: '1', name: 'Slack', password: 'pass'),
        ],
      );

      final json = group.toJson();

      expect(json['id'], 'g1');
      expect(json['name'], 'Work');
      expect((json['items'] as List).length, 1);
    });
  });
}
