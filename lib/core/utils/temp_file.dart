import 'temp_file_stub.dart'
    if (dart.library.io) 'temp_file_io.dart' as implementation;

Future<void> deleteTemporaryFile(String path) =>
    implementation.deleteTemporaryFile(path);
