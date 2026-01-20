import 'package:flutter/material.dart';

/// A small circular dot separator used between text items.
/// Used in app bar (between CM code and town) and task cards (between time and location).
class DotSeparator extends StatelessWidget {
  final Color color;
  final double size;
  final double opacity;
  final EdgeInsetsGeometry? padding;

  const DotSeparator({
    super.key,
    this.color = Colors.black,
    this.size = 4,
    this.opacity = 0.20,
    this.padding,
  });

  /// White dot for dark backgrounds (app bar)
  const DotSeparator.light({
    super.key,
    this.size = 4,
    this.opacity = 0.20,
    this.padding,
  }) : color = Colors.white;

  /// Black dot for light backgrounds (cards)
  const DotSeparator.dark({
    super.key,
    this.size = 4,
    this.opacity = 0.20,
    this.padding,
  }) : color = Colors.black;

  @override
  Widget build(BuildContext context) {
    final dot = Opacity(
      opacity: opacity,
      child: Container(
        width: size,
        height: size,
        decoration: ShapeDecoration(
          color: color,
          shape: const OvalBorder(),
        ),
      ),
    );

    if (padding != null) {
      return Padding(padding: padding!, child: dot);
    }
    return dot;
  }
}
