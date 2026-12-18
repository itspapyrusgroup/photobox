import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/routes/routes.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      routerConfig: router,
      title: 'Papyrus Photobox',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: StudioColors.ink,
          primary: StudioColors.ink,
          surface: StudioColors.paper,
        ),
        scaffoldBackgroundColor: StudioColors.paper,
        // Konsep UI "Studio Kertas"; judul besar memakai DMSerifDisplay (lihat StudioText).
        fontFamily: 'PlusJakartaSans',
        // TODO: Implement font scaling
        // textTheme: Theme.of(context).textTheme.apply(fontSizeFactor: 1.h),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: GoTransitions.fade,
            TargetPlatform.fuchsia: GoTransitions.fade,
            TargetPlatform.iOS: GoTransitions.fade,
            TargetPlatform.linux: GoTransitions.fade,
            TargetPlatform.macOS: GoTransitions.fade,
            TargetPlatform.windows: GoTransitions.fade,
          },
        ),
        useMaterial3: true,
        visualDensity: VisualDensity.compact,
      ),
      scrollBehavior: TouchscreenScrollBehavior(),
      debugShowCheckedModeBanner: Env.APP_ENV == 'development',
    );
  }
}
