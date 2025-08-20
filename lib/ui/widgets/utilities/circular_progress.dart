import 'package:flutter/material.dart';

///
/// [CircularProgress]
///
class CircularProgress extends StatelessWidget {
  /// background color
  final Color? backgroundColor;

  /// track color
  final Animation<Color>? valueColor;

  /// track width
  final double? strokeWidth;

  /// track position
  final double? value;

  ///
  /// Constructor
  ///
  const CircularProgress({
    super.key,
    this.value,
    this.backgroundColor,
    this.strokeWidth = 3.0,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      value: value,
      strokeWidth: strokeWidth ?? 3.0,
      backgroundColor: backgroundColor ?? Colors.white,
      valueColor:
          valueColor ?? AlwaysStoppedAnimation<Color>(Color(0xFF0E6C93)),
    );
  }
}
