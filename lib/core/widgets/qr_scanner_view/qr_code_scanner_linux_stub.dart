import 'package:flutter/material.dart';

class QrCodeScannerLinux extends StatelessWidget {
  const QrCodeScannerLinux({
    super.key,
    this.width,
    this.height,
    this.onQrCodeFound,
  });

  final double? width;
  final double? height;
  final void Function(String value)? onQrCodeFound;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        height: height,
        child: const Center(child: Text('Linux camera scanner is unavailable.')),
      );
}
