import 'package:http/http.dart' as http;

import 'package:papyrusphotobox/core/network/app_http_client_stub.dart'
    if (dart.library.io) 'package:papyrusphotobox/core/network/app_http_client_io.dart'
    as implementation;

/// Satu-satunya HTTP client aplikasi. SEMUA permintaan HTTP wajib lewat sini (`appHttp.get(...)`,
/// `appHttp.send(request)`), jangan `http.get(...)`, `http.Client()`, atau `request.send()`.
///
/// Alasannya (kejadian desember 2026: booth desktop "kamera putus" karena 958 koneksi menggantung):
/// - Batas waktu SAMBUNG di tingkat socket, sehingga koneksi ke alamat yang tidak menjawab benar-benar ditutup.
///   `Future.timeout(...)` saja hanya berhenti menunggu; socket-nya tetap terbuka.
/// - Batas jumlah koneksi per host: berapa pun bug di pemanggil, jumlah socket tetap terbatas (sisanya antre).
/// - Koneksi dipakai ulang (keep-alive), tidak membuka koneksi/TLS baru di setiap permintaan.
///
/// `close()` sengaja tidak berbuat apa-apa: client ini hidup selama aplikasi berjalan.
final http.Client appHttp = _SharedClient(implementation.createAppHttpClient());

class _SharedClient extends http.BaseClient {
  _SharedClient(this._inner);

  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _inner.send(request);

  @override
  void close() {
    // Client bersama tidak boleh ditutup oleh satu pemanggil.
  }
}
