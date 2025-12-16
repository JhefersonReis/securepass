import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:secure_pass/src/pages/vault/data/models/vault_model.dart';
import 'package:secure_pass/src/pages/vault/data/repositories/vault_repository.dart';

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late VaultRepository repository;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockStorage = MockFlutterSecureStorage();
    repository = VaultRepository(storage: mockStorage);
  });

  group('VaultRepository', () {
    const key = 'vault_data';
    final groups = [
      PasswordGroup(id: '1', name: 'Group 1', items: []),
    ];
    final jsonString = '[{"id":"1","name":"Group 1","items":[]}]';

    test('getGroups returns empty list when storage is empty', () async {
      when(() => mockStorage.read(key: key)).thenAnswer((_) async => null);

      final result = await repository.getGroups();

      expect(result, isEmpty);
      verify(() => mockStorage.read(key: key)).called(1);
    });

    test('getGroups returns groups when storage has data', () async {
      when(() => mockStorage.read(key: key)).thenAnswer((_) async => jsonString);

      final result = await repository.getGroups();

      expect(result.length, 1);
      expect(result.first.id, '1');
      expect(result.first.name, 'Group 1');
    });

    test('getGroups returns empty list on json error', () async {
      when(() => mockStorage.read(key: key)).thenAnswer((_) async => 'invalid_json');

      final result = await repository.getGroups();

      expect(result, isEmpty);
    });

    test('saveGroups writes data to storage', () async {
      when(
        () => mockStorage.write(
          key: key,
          value: any(named: 'value'),
        ),
      ).thenAnswer((_) async => null);

      await repository.saveGroups(groups);

      verify(
        () => mockStorage.write(
          key: key,
          value: any(named: 'value'),
        ),
      ).called(1);
    });
  });
}
