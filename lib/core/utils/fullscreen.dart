import 'package:flutter/services.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:window_manager/window_manager.dart';
import 'fullscreen_web_stub.dart'
    if (dart.library.html) 'fullscreen_web.dart' as web_fullscreen;

bool _isMobileImmersive = false;

Future<void> toggleFullscreen() async {
  if (isWebPlatform) {
    await web_fullscreen.toggle();
  } else if (isDesktopPlatform) {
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

Future<bool> isFullscreenActive() async {
  if (isWebPlatform) return web_fullscreen.isActive();
  if (isDesktopPlatform) return windowManager.isFullScreen();
  return _isMobileImmersive;
}
