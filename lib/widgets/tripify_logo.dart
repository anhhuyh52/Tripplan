import 'package:flutter/material.dart';

class TripifyLogo extends StatelessWidget {
  final double size;
  final Color color;

  const TripifyLogo({
    super.key,
    this.size = 100,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _TripifyLogoPainter(color: color),
    );
  }
}

class _TripifyLogoPainter extends CustomPainter {
  final Color color;

  _TripifyLogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Drawing the tulip/leaf logo logic
    // Simplified into 3 parts: Left petal, Middle bulb/stem, Right petal
    final width = size.width;
    final height = size.height;

    // Left petal
    final leftPath = Path()
      ..moveTo(width * 0.45, height * 0.95)
      ..quadraticBezierTo(width * 0.1, height * 0.8, width * 0.1, height * 0.4)
      ..quadraticBezierTo(width * 0.1, height * 0.1, width * 0.4, height * 0.15)
      ..close();
    canvas.drawPath(leftPath, paint);

    // Right petal
    final rightPath = Path()
      ..moveTo(width * 0.55, height * 0.95)
      ..quadraticBezierTo(width * 0.9, height * 0.8, width * 0.9, height * 0.4)
      ..quadraticBezierTo(width * 0.9, height * 0.1, width * 0.6, height * 0.15)
      ..close();
    canvas.drawPath(rightPath, paint);

    // Middle bulb / stem (simplified as a rounded column with top circle)
    final stemPath = Path()
      ..moveTo(width * 0.48, height * 0.95)
      ..lineTo(width * 0.52, height * 0.95)
      ..lineTo(width * 0.52, height * 0.4)
      ..lineTo(width * 0.48, height * 0.4)
      ..close();
    canvas.drawPath(stemPath, paint);

    // Top circle of the stem
    canvas.drawCircle(Offset(width * 0.5, height * 0.2), width * 0.12, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
