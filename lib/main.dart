import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/app.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';
import 'package:papyrusphotobox/core/widgets/app_initialization_error.dart';
import 'package:papyrusphotobox/core/widgets/app_initialization_pending.dart';
import 'package:papyrusphotobox/core/widgets/app_initializer.dart';
import 'package:papyrusphotobox/features/choose_branch/viewmodel/auth_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_http_server.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/device_configurations/viewmodel/device_configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';
import 'package:window_manager/window_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (isDesktopPlatform) {
    await windowManager.ensureInitialized();
  }

  // Device orientation
  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  final container = ProviderContainer();
  // Pasang sedini mungkin agar error saat inisialisasi juga tercatat.
  final appEvents = AppEventReporter(container)..installErrorHandlers();
  appEventReporter = appEvents;
  final app = ScreenUtilInit(
    designSize: const Size(1194, 834), // iPad Pro 11"
    rebuildFactor: (old, data) {
      // Only rebuild when window height changes because we only use [.h] in the app.
      final windowHeightChanged = old.size.height != data.size.height;
      return windowHeightChanged;
    },
    fontSizeResolver: FontSizeResolvers.height,
    child: AppInitializer(
      silentFuture: () => _initSystemMonitoring(container, appEvents),
      future: () => _initialization(container),
      onLoading: (_) => const AppInitializationPending(),
      onError: (_, error, onRetry) => AppInitializationError(
        error: error,
        onRetry: onRetry,
      ),
      onSuccess: (_) => UncontrolledProviderScope(
        container: container,
        child: const App(),
      ),
    ),
  );

  runApp(app);
}

Future<void> _initSystemMonitoring(
  ProviderContainer container,
  AppEventReporter appEvents,
) async {
  // Lets the app start before monitoring
  await Future.delayed(const Duration(seconds: 5));
  unawaited(appEvents.start());
  if (kIsWeb) return;
  return container
      .read(systemMonitoringViewmodelProvider.notifier)
      .startMonitoring();
}

Future<void> _initialization(ProviderContainer container) async {
  if (kIsWeb) {
    dotenv.testLoad(
      mergeWith: {
        'APP_ENV': const String.fromEnvironment(
          'APP_ENV',
          defaultValue: 'production',
        ),
      },
    );
  } else {
    await dotenv.load(fileName: ".env", isOptional: true);
  }

  if (isLinuxPlatform) {
    await LinuxGPhoto2HttpServer.start();
  }

  await container.read(sharedPrefsNotifierProvider.notifier).init();
  await Future.wait([
    container.read(authViewmodelProvider.notifier).loadCurrentAuth(),
    container
        .read(deviceConfigurationsViewmodelProvider.notifier)
        .loadDeviceConfigurations(),
    container
        .read(configurationsViewmodelProvider.notifier)
        .loadConfigurations(),
  ]);

  // Licenses
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/google_fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts'], license);
  });
}
