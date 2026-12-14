import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/routes/routes.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final homeTheme = ref.watch(homeThemeProvider(branchId)).valueOrNull ??
        HomeTheme.defaults;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: homeTheme.primary,
    ).copyWith(
      primary: homeTheme.primary,
      surface: homeTheme.surface,
      onSurface: homeTheme.text,
    );

    return MaterialApp.router(
      routerConfig: router,
      title: 'Papyrus Photobox',
      theme: ThemeData(
        colorScheme: colorScheme,
        scaffoldBackgroundColor: homeTheme.surface,
        textTheme: ThemeData.light().textTheme.apply(
              fontFamily: 'Lexend',
              bodyColor: homeTheme.text,
              displayColor: homeTheme.text,
            ),
        fontFamily: 'Lexend',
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
