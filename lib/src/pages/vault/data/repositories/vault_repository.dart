import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/vault_model.dart';

class VaultRepository {
  final FlutterSecureStorage _storage;
  static const String _key = 'vault_data';

  VaultRepository({FlutterSecureStorage? storage}) : _storage = storage ?? const FlutterSecureStorage();

  Future<List<PasswordGroup>> getGroups() async {
    final String? data = await _storage.read(key: _key);
    if (data == null) return [];

    try {
      final List<dynamic> jsonList = jsonDecode(data);
      return jsonList.map((e) => PasswordGroup.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveGroups(List<PasswordGroup> groups) async {
    final String data = jsonEncode(groups.map((e) => e.toJson()).toList());
    await _storage.write(key: _key, value: data);
  }
}
