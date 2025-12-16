import 'dart:io';
import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../pages/vault/data/models/vault_model.dart';
import 'package:uuid/uuid.dart';

class CsvService {
  Future<List<PasswordItem>> pickAndImportCsv() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null) {
        File file = File(result.files.single.path!);
        final input = file.openRead();
        final fields = await input.transform(utf8.decoder).transform(const CsvToListConverter()).toList();

        if (fields.isEmpty) return [];

        List<PasswordItem> importedItems = [];

        // Check for header and skip if present
        int startIndex = 0;
        if (fields.isNotEmpty) {
          final firstRow = fields.first.map((e) => e.toString().toLowerCase().trim()).toList();
          if (firstRow.contains('name') && firstRow.contains('password')) {
            startIndex = 1;
          }
        }

        for (int i = startIndex; i < fields.length; i++) {
          final row = fields[i];
          if (row.length < 2) continue;

          String name = row.isNotEmpty ? row[0].toString() : 'Unknown';
          String url = row.length > 1 ? row[1].toString() : '';
          String username = row.length > 2 ? row[2].toString() : '';
          String password = row.length > 3 ? row[3].toString() : '';
          String note = row.length > 4 ? row[4].toString() : '';

          if (name.isEmpty && password.isEmpty) continue;

          importedItems.add(
            PasswordItem(
              id: const Uuid().v4(),
              name: name,
              url: url,
              username: username,
              password: password,
              note: note,
            ),
          );
        }

        return importedItems;
      }
      return [];
    } catch (e) {
      throw Exception('Error importing CSV: $e');
    }
  }

  Future<void> exportToCsv(List<PasswordItem> items) async {
    List<List<dynamic>> rows = [];
    rows.add(['name', 'url', 'username', 'password', 'note']);

    for (var item in items) {
      rows.add([
        item.name,
        item.url ?? '',
        item.username ?? '',
        item.password,
        item.note ?? '',
      ]);
    }

    String csv = const ListToCsvConverter().convert(rows);

    final directory = await getTemporaryDirectory();
    final path = '${directory.path}/passwords.csv';
    final file = File(path);
    await file.writeAsString(csv);

    await SharePlus.instance.share(ShareParams(files: [XFile(path)], text: 'My SecurePass Export'));
  }
}
