import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Aturan: semua HTTP lewat `appHttp` (lib/core/network/app_http_client.dart). Pemanggilan langsung membuat client
/// tanpa batas waktu sambung dan tanpa batas koneksi; itu penyebab booth "kamera putus" (958 koneksi menggantung).
void main() {
  test('tidak ada pemanggilan HTTP di luar appHttp', () {
    final forbidden = <String, RegExp>{
      'http.get/post/put/head/delete/patch(...)':
          RegExp(r'\bhttp\s*\.\s*(get|post|put|head|delete|patch)\s*\('),
      'http.Client()': RegExp(r'\bhttp\s*\.\s*Client\s*\('),
      'new HttpClient()': RegExp(r'(?<![\w.])HttpClient\s*\('),
      'request.send() (pakai appHttp.send(request))':
          RegExp(r'\b(req|request)\s*\.\s*send\s*\('),
    };
    const allowed = {
      'lib/core/network/app_http_client.dart',
      'lib/core/network/app_http_client_io.dart',
      'lib/core/network/app_http_client_stub.dart',
    };

    final violations = <String>[];
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final path = entity.path.replaceAll(r'\', '/');
      if (allowed.contains(path) ||
          path.endsWith('.g.dart') ||
          path.endsWith('.mapper.dart')) {
        continue;
      }
      final lines = entity.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i].trimLeft();
        if (line.startsWith('//')) continue;
        for (final rule in forbidden.entries) {
          if (rule.value.hasMatch(line)) {
            violations.add('$path:${i + 1}: ${rule.key}');
          }
        }
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
