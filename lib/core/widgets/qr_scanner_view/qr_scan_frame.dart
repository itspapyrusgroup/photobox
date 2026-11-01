import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QrCodeFrame extends StatelessWidget {
  const QrCodeFrame({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: 200.h,
        child: CustomPaint(painter: _QrScanAreaPainter()),
      ),
    );
  }
}

class _QrScanAreaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    const cornerLength = 30.0;
    const radius = 20.0;

    // Top Left Corner
    canvas.drawPath(
      Path()
        ..moveTo(cornerLength + radius, 0)
        ..lineTo(radius, 0)
        ..arcToPoint(const Offset(0, radius),
            radius: const Radius.circular(radius), clockwise: false)
        ..lineTo(0, cornerLength + radius),
      paint,
    );

    // Top Right Corner
    canvas.drawPath(
      Path()
        ..moveTo(size.width - cornerLength - radius, 0)
        ..lineTo(size.width - radius, 0)
        ..arcToPoint(Offset(size.width, radius),
            radius: const Radius.circular(radius))
        ..lineTo(size.width, cornerLength + radius),
      paint,
    );

    // Bottom Left Corner
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - cornerLength - radius)
        ..lineTo(0, size.height - radius)
        ..arcToPoint(Offset(radius, size.height),
            radius: const Radius.circular(radius), clockwise: false)
        ..lineTo(cornerLength + radius, size.height),
      paint,
    );

    // Bottom Right Corner
    canvas.drawPath(
      Path()
        ..moveTo(size.width, size.height - cornerLength - radius)
        ..lineTo(size.width, size.height - radius)
        ..arcToPoint(Offset(size.width - radius, size.height),
            radius: const Radius.circular(radius))
        ..lineTo(size.width - cornerLength - radius, size.height),
      paint,
    );

    // Horizontal Line in the middle
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
