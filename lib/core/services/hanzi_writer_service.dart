import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:easychinese_app/core/network/client_api.dart';
import 'package:easychinese_app/core/utils/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HanziWriterService {
  static late final Map<String, dynamic> jsonData;

  HanziWriterService._();

  static Future<void> init() async {
    final zipPath = 'assets/hanzi-writer-data/all.json.zip';

    try {
      await _loadFromZip(zipPath);
      debugPrint('✓ HanziWriterService init ok');
    } catch (e) {
      debugPrint('Failed to load hanzi data: $e');
      if (e.toString().startsWith('Unable to load')) {
        debugPrint('\n- not found: $zipPath\n');
      }
    }
  }

  static Future<void> _loadFromZip(String zipPath) async {
    // Load zip file from assets
    final zipData = await rootBundle.load(zipPath);
    final zipBytes = zipData.buffer.asUint8List();

    // Extract the archive
    final archive = ZipDecoder().decodeBytes(zipBytes);

    // Find all.json file in the archive
    ArchiveFile? jsonFile;
    for (final file in archive) {
      if (file.name == 'all.json' || file.name.endsWith('/all.json')) {
        jsonFile = file;
        break;
      }
    }

    if (jsonFile == null) {
      throw Exception('all.json not found in zip archive');
    }

    // Read JSON content
    final jsonString = utf8.decode(jsonFile.content as List<int>);
    jsonData = jsonDecode(jsonString);
  }

  static Future<String> downloadStrokeOrder(String character) async {
    if (!isChineseCharacter(character)) {
      throw Exception("Failed to get stroke order for '$character'");
    }

    const baseUrl = 'https://cdn.jsdelivr.net/npm/hanzi-writer-data@2.0.1/';

    try {
      final response = await ClientApi.dio.get('$baseUrl$character.json');
      return jsonEncode(response.data);
    } catch (e) {
      throw Exception("Failed to get stroke order for '$character'");
    }
  }
}
