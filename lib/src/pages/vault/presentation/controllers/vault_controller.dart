import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/services/auth_service.dart';
import '../../data/models/vault_model.dart';
import '../../data/repositories/vault_repository.dart';

class VaultController extends GetxController {
  final VaultRepository _repository;
  final AuthService _authService;

  VaultController({VaultRepository? repository, AuthService? authService})
    : _repository = repository ?? VaultRepository(),
      _authService = authService ?? AuthService();

  final RxBool isLocked = true.obs;
  final RxList<PasswordGroup> groups = <PasswordGroup>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> unlockVault() async {
    isLoading.value = true;
    final authenticated = await _authService.authenticate();
    if (authenticated) {
      isLocked.value = false;
      await loadData();
    }
    isLoading.value = false;
  }

  Future<void> loadData() async {
    groups.value = await _repository.getGroups();
  }

  Future<void> addGroup(String name) async {
    final newGroup = PasswordGroup(
      id: const Uuid().v4(),
      name: name,
      items: [],
    );
    groups.add(newGroup);
    await _repository.saveGroups(groups);
  }

  Future<void> deleteGroup(String id) async {
    groups.removeWhere((g) => g.id == id);
    await _repository.saveGroups(groups);
  }

  Future<void> addPassword(String groupId, PasswordItem item) async {
    final groupIndex = groups.indexWhere((g) => g.id == groupId);
    if (groupIndex != -1) {
      groups[groupIndex].items.add(item);
      groups.refresh();
      await _repository.saveGroups(groups);
    }
  }

  Future<void> deletePassword(String groupId, String itemId) async {
    final groupIndex = groups.indexWhere((g) => g.id == groupId);
    if (groupIndex != -1) {
      groups[groupIndex].items.removeWhere((i) => i.id == itemId);
      groups.refresh();
      await _repository.saveGroups(groups);
    }
  }

  Future<void> updatePassword(String groupId, PasswordItem item, {String? newGroupId}) async {
    final groupIndex = groups.indexWhere((g) => g.id == groupId);
    if (groupIndex != -1) {
      // If newGroupId is provided and different, move the item
      if (newGroupId != null && newGroupId != groupId) {
        final newGroupIndex = groups.indexWhere((g) => g.id == newGroupId);
        if (newGroupIndex != -1) {
          // Remove from old group
          groups[groupIndex].items.removeWhere((i) => i.id == item.id);
          // Add to new group
          groups[newGroupIndex].items.add(item);
          groups.refresh();
          await _repository.saveGroups(groups);
        }
      } else {
        // Just update in the same group
        final itemIndex = groups[groupIndex].items.indexWhere((i) => i.id == item.id);
        if (itemIndex != -1) {
          groups[groupIndex].items[itemIndex] = item;
          groups.refresh();
          await _repository.saveGroups(groups);
        }
      }
    }
  }

  Future<void> importPasswords(String groupName, List<PasswordItem> newItems) async {
    // Check if group exists
    int groupIndex = groups.indexWhere((g) => g.name == groupName);

    if (groupIndex == -1) {
      // Create group
      final newGroup = PasswordGroup(
        id: const Uuid().v4(),
        name: groupName,
        items: [],
      );
      groups.add(newGroup);
      groupIndex = groups.length - 1;
    }

    // Add items
    groups[groupIndex].items.addAll(newItems);
    groups.refresh();
    await _repository.saveGroups(groups);
  }

  Future<void> updateGroup(String id, String newName) async {
    final index = groups.indexWhere((g) => g.id == id);
    if (index != -1) {
      groups[index].name = newName;
      groups.refresh();
      await _repository.saveGroups(groups);
    }
  }
}
