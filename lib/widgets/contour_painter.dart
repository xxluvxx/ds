import 'package:flutter/material.dart';

/// Draws subtle topographic contour lines across the Goals card background.
class ContourPainter extends CustomPainter {
  const ContourPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x28FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final w = size.width;
    final h = size.height;

    final paths = [
      Path()
        ..moveTo(w * 0.42, -h * 0.1)
        ..cubicTo(w * 0.35, h * 0.35, w * 0.58, h * 0.55, w * 0.52, h * 1.1),
      Path()
        ..moveTo(w * 0.58, -h * 0.1)
        ..cubicTo(w * 0.48, h * 0.25, w * 0.72, h * 0.48, w * 0.66, h * 1.1),
      Path()
        ..moveTo(w * 0.74, -h * 0.1)
        ..cubicTo(w * 0.62, h * 0.22, w * 0.86, h * 0.42, w * 0.80, h * 1.1),
      Path()
        ..moveTo(w * 0.88, -h * 0.1)
        ..cubicTo(w * 0.76, h * 0.18, w * 0.96, h * 0.42, w * 0.94, h * 1.1),
      Path()
        ..moveTo(w * 0.18, h * 0.65)
        ..cubicTo(w * 0.26, h * 0.42, w * 0.40, h * 0.88, w * 0.48, h * 1.1),
      Path()
        ..moveTo(w * 0.04, h * 0.15)
        ..cubicTo(w * 0.22, h * 0.02, w * 0.30, h * 0.38, w * 0.16, h * 0.58)
        ..cubicTo(w * 0.04, h * 0.76, -w * 0.05, h * 0.95, w * 0.08, h * 1.1),
    ];

    for (final path in paths) {
      canvas.drawPath(path, paint);
    }

    // Concentric contour loop on the upper right
    final ovalCenter = Offset(w * 0.84, h * 0.34);
    canvas.drawOval(
      Rect.fromCenter(center: ovalCenter, width: w * 0.24, height: h * 0.42),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: ovalCenter, width: w * 0.13, height: h * 0.22),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant ContourPainter oldDelegate) => false;
}
