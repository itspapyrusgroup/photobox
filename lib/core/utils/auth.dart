import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';
import 'package:papyrusphotobox/features/choose_branch/viewmodel/auth_viewmodel.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/device_configurations/viewmodel/device_configurations_viewmodel.dart';

Future<void> logout(WidgetRef ref) async {
  ref.read(authViewmodelProvider.notifier).logout();
  ref.read(configurationsViewmodelProvider.notifier).logout();
  ref.read(deviceConfigurationsViewmodelProvider.notifier).logout();
  await ref.read(sharedPrefsNotifierProvider.notifier).clearAll();
}
