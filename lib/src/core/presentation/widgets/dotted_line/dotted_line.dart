import 'package:flutter/material.dart';

class DottedLine extends StatelessWidget {
  final double height;
  final Color color;
  final double dotWidth;
  final double dotSpacing;

  const DottedLine({
    super.key,
    this.height = 1,
    this.color = Colors.black,
    this.dotWidth = 5.0,
    this.dotSpacing = 3.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, height),
      painter: DottedLinePainter(color: color, dotWidth: dotWidth, dotSpacing: dotSpacing),
    );
  }
}

class DottedLinePainter extends CustomPainter {
  final Color color;
  final double dotWidth;
  final double dotSpacing;

  DottedLinePainter({required this.color, required this.dotWidth, required this.dotSpacing});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.height
      ..strokeCap = StrokeCap.round;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dotWidth, size.height / 2),
        paint,
      );
      startX += dotWidth + dotSpacing;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
