import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_prefs_notifier.g.dart';

@Riverpod(keepAlive: true)
class SharedPrefsNotifier extends _$SharedPrefsNotifier {
  @override
  SharedPreferences? build() {
    return null;
  }

  Future<void> init() async {
    state = await SharedPreferences.getInstance();
  }

  /// Completes with true once the user preferences for the app has been cleared.
  Future<bool?> clearAll() async {
    return state?.clear();
  }
}
