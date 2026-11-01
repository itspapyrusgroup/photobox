import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_code_scanner_universal.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_code_scanner_linux_stub.dart'
    if (dart.library.io)
        'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_code_scanner_linux.dart';

class QrScannerView extends StatelessWidget {
  const QrScannerView({
    super.key,
    this.width,
    this.height,
    this.onQrCodeFound,
  });

  final double? width;
  final double? height;
  final void Function(String value)? onQrCodeFound;

  @override
  Widget build(BuildContext context) {
    return isLinuxPlatform
        ? QrCodeScannerLinux(
            key: key,
            width: width,
            height: height,
            onQrCodeFound: onQrCodeFound,
          )
        : QrCodeScannerUniversal(
            key: key,
            width: width,
            height: height,
            onQrCodeFound: onQrCodeFound,
          );
  }
}
