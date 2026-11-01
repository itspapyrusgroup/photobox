import 'package:flutter/foundation.dart';

bool get isWebPlatform => kIsWeb;

bool get isAndroidPlatform =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

bool get isIosPlatform => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

bool get isMobilePlatform => isAndroidPlatform || isIosPlatform;

bool get isWindowsPlatform =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

bool get isLinuxPlatform =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

bool get isDesktopPlatform => isWindowsPlatform || isLinuxPlatform;

/// Browser builds use the customer flow, while Windows keeps the booth flow.
bool get isCustomerPlatform => isMobilePlatform || isWebPlatform;
