import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:url_launcher/url_launcher.dart';

String getEnv(String key) {
  return dotenv.env[key] ?? '';
}

double getAppPaddingBottom(BuildContext context) {
  const double maxPb = 24;
  double pb = MediaQuery.of(context).padding.bottom;

  if (pb > maxPb) {
    return maxPb;
  }

  return pb;
}

String? encodeQueryParameters(Map<String, String> params) {
  return params.entries
      .map(
        (MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
      )
      .join('&');
}

Future<void> openEmail(String email, {String? subject}) async {
  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: email,
    query: encodeQueryParameters(<String, String>{'subject': subject ?? ''}),
  );

  await launchUrl(emailLaunchUri);
}

bool isChineseCharacter(String char) {
  final chineseRegex = RegExp(
    r'[\u3400-\u4DBF\u4E00-\u9FFF\uF900-\uFAFF]'
    r'|[\u{20000}-\u{2A6DF}]'
    r'|[\u{2A700}-\u{2B73F}]'
    r'|[\u{2B740}-\u{2B81F}]'
    r'|[\u{2B820}-\u{2CEAF}]',
    unicode: true,
  );

  return chineseRegex.hasMatch(char);
}

String removeOrdinalNumber(String input) {
  // Sử dụng regular expression để tìm và loại bỏ phần trong ngoặc đơn chứa số thứ tự
  final regex = RegExp(r'\s*\(\d+(?:st|nd|rd|th)\)');
  return input.replaceAll(regex, '');
}

String shortMd5(String input) {
  final bytes = utf8.encode(input);
  final digest = md5.convert(bytes);
  return digest.toString().substring(0, 8); // chỉ lấy 8 ký tự đầu
}
