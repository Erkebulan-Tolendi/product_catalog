import 'dart:ui';

import 'package:flutter/material.dart';

class BlurWrapper extends StatelessWidget {
  const BlurWrapper({super.key, this.blur, required this.child});

  /// Blur value
  final double? blur;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (blur == null) return child;
    return RepaintBoundary(
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: blur!, sigmaY: blur!), child: child),
    );
  }
}
