import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photos_folder.g.dart';

@riverpod
String photosFolder(Ref ref, String transactionCode) {
  final photosPath =
      ref.read(configurationsNotifierProvider).environment.photosPath;
  final now = DateTime.now();
  final date =
      '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
  return '$photosPath/$date/$transactionCode';
}
