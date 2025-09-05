import 'dart:io';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

/// Backup box file
Future<void> backupBox(String boxName, String destPath) async {
  final dir = await getApplicationDocumentsDirectory();
  final sourceFile = File(p.join(dir.path, '$boxName.hive'));
  final destFile = File(destPath);

  if (await sourceFile.exists()) {
    // Đảm bảo box đóng để không bị corrupt
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box(boxName).close();
    }
    await sourceFile.copy(destFile.path);
  } else {
    throw Exception('Box file not found for $boxName');
  }
}

/// Restore box file
Future<void> restoreBox(String boxName, String backupPath) async {
  final dir = await getApplicationDocumentsDirectory();
  final targetFile = File(p.join(dir.path, '$boxName.hive'));
  final backupFile = File(backupPath);

  if (!await backupFile.exists()) {
    throw Exception('Backup file not found: $backupPath');
  }

  if (Hive.isBoxOpen(boxName)) {
    await Hive.box(boxName).close();
  }
  await backupFile.copy(targetFile.path);
  await Hive.openBox(boxName); // mở lại để sẵn dùng
}
