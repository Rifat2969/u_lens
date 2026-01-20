import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A custom painter that draws diagonal stripes pattern
class DiagonalStripesPainter extends CustomPainter {
  final Color stripeColor;
  final double stripeWidth;
  final double stripeSpacing;
  final double opacity;
  final Path? clipPath;

  const DiagonalStripesPainter({
    this.stripeColor = Colors.white,
    this.stripeWidth = 2.0,
    this.stripeSpacing = 6.0,
    this.opacity = 0.20,
    this.clipPath,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (clipPath != null) canvas.clipPath(clipPath!);

    final paint = Paint()
      ..color = stripeColor.withAlpha((opacity * 255).round())
      ..strokeWidth = stripeWidth
      ..style = PaintingStyle.stroke;

    final diagonal = size.width + size.height;
    final count = (diagonal / stripeSpacing).ceil();

    // Draw lines at -45° angle (top-right to bottom-left)
    for (int i = -count; i < count; i++) {
      final d = i * stripeSpacing;
      canvas.drawLine(Offset(size.width + d, 0), Offset(d, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant DiagonalStripesPainter old) =>
      old.stripeColor != stripeColor ||
      old.stripeWidth != stripeWidth ||
      old.stripeSpacing != stripeSpacing ||
      old.opacity != opacity ||
      old.clipPath != clipPath;

  /// Creates arc clip path for circular progress stripes (includes rounded caps)
  static Path createArcClipPath({
    required Offset center,
    required double radius,
    required double strokeWidth,
    required double startAngle,
    required double sweepAngle,
    double step = 0.02,
  }) {
    final inner = radius - strokeWidth / 2;
    final outer = radius + strokeWidth / 2;
    final end = startAngle + sweepAngle;
    final capRadius = strokeWidth / 2;

    // Start cap center point
    final startCapCenter = Offset(
      center.dx + radius * math.cos(startAngle),
      center.dy + radius * math.sin(startAngle),
    );

    // End cap center point
    final endCapCenter = Offset(
      center.dx + radius * math.cos(end),
      center.dy + radius * math.sin(end),
    );

    // Create arc path
    final arcPath = Path();
    for (double a = startAngle; a <= end; a += step) {
      final p = Offset(center.dx + inner * math.cos(a), center.dy + inner * math.sin(a));
      a == startAngle ? arcPath.moveTo(p.dx, p.dy) : arcPath.lineTo(p.dx, p.dy);
    }
    for (double a = end; a >= startAngle; a -= step) {
      final p = Offset(center.dx + outer * math.cos(a), center.dy + outer * math.sin(a));
      arcPath.lineTo(p.dx, p.dy);
    }
    arcPath.close();

    // Create cap paths
    final startCapPath = Path()
      ..addOval(Rect.fromCircle(center: startCapCenter, radius: capRadius));
    final endCapPath = Path()
      ..addOval(Rect.fromCircle(center: endCapCenter, radius: capRadius));

    // Combine all paths using union operation
    var combinedPath = Path.combine(PathOperation.union, arcPath, startCapPath);
    combinedPath = Path.combine(PathOperation.union, combinedPath, endCapPath);

    return combinedPath;
  }
}
