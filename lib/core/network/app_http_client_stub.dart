import 'package:http/http.dart' as http;

/// Web: browser sendiri yang membatasi dan menutup koneksi.
http.Client createAppHttpClient() => http.Client();
