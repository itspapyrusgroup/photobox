import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photos_folder.g.dart';

@riverpod
String photosFolder(Ref ref, String transactionCode) {
  final configuredPhotosPath = ref.watch(
    configurationsNotifierProvider.select(
      (configurations) => configurations.environment.photosPath,
    ),
  );
  if (configuredPhotosPath.trim().isEmpty) {
    throw StateError('Photos Path cannot be empty.');
  }

  final photosPath = kIsWeb
      ? _resolveWebPhotosPath(configuredPhotosPath)
      : _resolvePhotosPath(configuredPhotosPath);
  final now = DateTime.now();
  final date =
      '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
  return p.join(photosPath, date, transactionCode);
}

String _resolveWebPhotosPath(String configuredPath) {
  final normalizedPath =
      p.posix.normalize(configuredPath.replaceAll(r'\', '/'));
  final relativePath = normalizedPath.replaceFirst(RegExp(r'^/+'), '');
  if (relativePath.isEmpty ||
      relativePath == '.' ||
      relativePath == '..' ||
      relativePath.startsWith('../') ||
      RegExp(r'^[A-Za-z]:').hasMatch(relativePath)) {
    throw StateError(
      'On web, Photos Path must be a relative folder, such as "photobox".',
    );
  }
  return relativePath;
}

String _resolvePhotosPath(String configuredPath) {
  if (kIsWeb || !Platform.isLinux) return configuredPath;

  final normalizedPath = p.normalize(configuredPath);
  if (!p.isAbsolute(normalizedPath) ||
      normalizedPath == p.rootPrefix(normalizedPath) ||
      p.dirname(normalizedPath) != p.rootPrefix(normalizedPath)) {
    return configuredPath;
  }

  final home = Platform.environment['HOME'];
  if (home == null || home.isEmpty) {
    throw StateError('HOME is not set; cannot resolve "$configuredPath".');
  }
  return p.join(home, p.basename(normalizedPath));
}
