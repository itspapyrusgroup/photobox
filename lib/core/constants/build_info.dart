/// Commit git build ini, diisi saat build: `--dart-define=GIT_SHA=<sha>` (otomatis di
/// scripts/build-linux-ubuntu22.sh). Build lewat `flutter run` biasa bernilai "dev".
const String buildGitSha = String.fromEnvironment('GIT_SHA', defaultValue: 'dev');
