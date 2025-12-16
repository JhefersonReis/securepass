import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:secure_pass/src/core/services/auth_service.dart';
import 'package:secure_pass/src/pages/vault/data/models/vault_model.dart';
import 'package:secure_pass/src/pages/vault/data/repositories/vault_repository.dart';
import 'package:secure_pass/src/pages/vault/presentation/controllers/vault_controller.dart';

class MockVaultRepository extends Mock implements VaultRepository {}

class MockAuthService extends Mock implements AuthService {}

void main() {
  late VaultController controller;
  late MockVaultRepository mockRepository;
  late MockAuthService mockAuthService;

  setUp(() {
    mockRepository = MockVaultRepository();
    mockAuthService = MockAuthService();
    controller = VaultController(
      repository: mockRepository,
      authService: mockAuthService,
    );
  });

  tearDown(() {
    Get.reset();
  });

  group('VaultController', () {
    final group = PasswordGroup(id: '1', name: 'Work', items: []);
    final groups = [group];

    test('initial state is correct', () {
      expect(controller.isLocked.value, true);
      expect(controller.groups, isEmpty);
      expect(controller.isLoading.value, false);
    });

    test('unlockVault loads data on success', () async {
      when(() => mockAuthService.authenticate()).thenAnswer((_) async => true);
      when(() => mockRepository.getGroups()).thenAnswer((_) async => groups);

      await controller.unlockVault();

      expect(controller.isLocked.value, false);
      expect(controller.groups.length, 1);
      verify(() => mockAuthService.authenticate()).called(1);
      verify(() => mockRepository.getGroups()).called(1);
    });

    test('unlockVault remains locked on failure', () async {
      when(() => mockAuthService.authenticate()).thenAnswer((_) async => false);

      await controller.unlockVault();

      expect(controller.isLocked.value, true);
      expect(controller.groups, isEmpty);
      verify(() => mockAuthService.authenticate()).called(1);
      verifyNever(() => mockRepository.getGroups());
    });

    test('addGroup adds group and saves', () async {
      when(() => mockRepository.saveGroups(any())).thenAnswer((_) async {});

      await controller.addGroup('New Group');

      expect(controller.groups.length, 1);
      expect(controller.groups.first.name, 'New Group');
      verify(() => mockRepository.saveGroups(any())).called(1);
    });

    test('deleteGroup removes group and saves', () async {
      controller.groups.add(group);
      when(() => mockRepository.saveGroups(any())).thenAnswer((_) async {});

      await controller.deleteGroup('1');

      expect(controller.groups, isEmpty);
      verify(() => mockRepository.saveGroups(any())).called(1);
    });
  });
}
