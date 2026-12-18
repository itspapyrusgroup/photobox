import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

/// Batas waktu membuka koneksi TCP (bukan batas waktu respons). Setelah ini socket ditutup oleh `dart:io`.
const appHttpConnectionTimeout = Duration(seconds: 10);

/// Koneksi keep-alive yang menganggur ditutup setelah ini. Harus LEBIH PENDEK dari keep-alive server: Node.js (BFF di
/// Local Server) memakai 5 detik. Bila client memakai ulang koneksi yang baru saja ditutup server, permintaan gagal
/// "Connection closed before full header was received".
const appHttpIdleTimeout = Duration(seconds: 4);

/// Batas koneksi bersamaan per host. Permintaan lebih dari ini menunggu giliran, tidak membuka socket baru.
const appHttpMaxConnectionsPerHost = 10;

http.Client createAppHttpClient() {
  final client = HttpClient()
    ..connectionTimeout = appHttpConnectionTimeout
    ..idleTimeout = appHttpIdleTimeout
    ..maxConnectionsPerHost = appHttpMaxConnectionsPerHost;
  return IOClient(client);
}
