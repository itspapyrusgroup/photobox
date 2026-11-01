import 'dart:io';

/// Retrieves the WSL username folder name from a Windows-hosted Flutter app.
///
/// [distro] is an optional parameter to specify a WSL distribution (e.g., 'Ubuntu-22.04').
/// If not provided, the default WSL distribution is used.
///
/// Returns the username as a string if successful, or throws an exception on failure.
/// The username can be used to construct paths like '\\wsl$\<distro>\home\<username>\'.
Future<String> getWslUsername({String? distro}) async {
  // Construct the WSL command arguments
  List<String> args = [];
  if (distro != null) {
    args.addAll(['--distribution', distro]);
  }
  args.add('whoami');

  // Execute 'wsl' command from Windows
  final result = await Process.run('wsl', args, runInShell: true);

  // Check the command's exit code and return the username
  if (result.exitCode == 0) {
    return result.stdout
        .trim(); // Username (e.g., 'john'), trimmed of whitespace
  } else {
    throw Exception('Failed to get WSL username: ${result.stderr}');
  }
}

Future<String> getWslUserPath() async {
  try {
    String username = await getWslUsername();
    String distro = 'Ubuntu';
    String imagePath =
        (r'/wsl$/' + distro + r'/home/' + username).replaceAll(r'/', r'//');

    final dir = Directory(imagePath);
    if (await dir.exists()) {
      return imagePath;
    } else {
      throw Exception('Directory not found: $imagePath');
    }
  } catch (e) {
    // Handle errors (e.g., WSL not installed, invalid distro)
    rethrow;
  }
}
