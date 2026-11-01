import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'http.g.dart';

@riverpod
Future<Map<String, String>> requiredHttpHeaders(Ref ref) async {
  final bffApiKey = ref.watch(
      configurationsNotifierProvider.select((v) => v.environment.bffApiKey));
  final deviceIp = ref.watch(
      configurationsNotifierProvider.select((v) => v.environment.deviceIp));

  return {
    'X-API-Key': bffApiKey,
    'X-Referer': deviceIp.isNotEmpty
        ? deviceIp
        : (await getLanIpAddress().onError((_, __) => null)) ?? '',
  };
}
