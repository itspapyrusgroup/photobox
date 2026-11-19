import 'package:flutter/services.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:window_manager/window_manager.dart';

bool _isMobileImmersive = false;

Future<void> toggleFullscreen() async {
  if (isDesktopPlatform) {
    final isFullscreen = await windowManager.isFullScreen();
    await windowManager.setFullScreen(!isFullscreen);
  } else if (isMobilePlatform) {
    _isMobileImmersive = !_isMobileImmersive;
    await SystemChrome.setEnabledSystemUIMode(
      _isMobileImmersive
          ? SystemUiMode.immersiveSticky
          : SystemUiMode.edgeToEdge,
    );
  }
}
