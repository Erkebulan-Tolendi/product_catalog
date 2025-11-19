import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    this.width = 80,
    this.height = 20,
    this.radius = 16,
    this.color,
    this.backgroundColor,
    this.direction,
    this.border,
  });
  final double? width;
  final double? height;
  final double radius;
  final Color? color;
  final Color? backgroundColor;
  final ShimmerDirection? direction;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) =>
  // Shimmer(
  //       color: backgroundColor ?? const Color(0xFFFFFFFF),
  //       colorOpacity: 0.4,
  //       cornerRadius: radius,
  //       direction: direction ?? const ShimmerDirection.fromLeftToRight(),
  //       child: SizedBox(
  //         width: width,
  //         height: height,
  //         child: DecoratedBox(
  //           decoration: BoxDecoration(
  //             border: border,
  //             borderRadius: BorderRadius.all(Radius.circular(radius)),
  //             color: color ?? const Color(0xffEAECED),
  //           ),
  //         ),
  //       ),
  //     );
  Shimmer.fromColors(
    baseColor: backgroundColor ?? const Color(0xffEAECED).withValues(alpha: 0.9),
    highlightColor: color ?? const Color(0xffEAECED).withValues(alpha: 0.3),
    child: SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          color: backgroundColor ?? const Color(0xffEAECED).withValues(alpha: 0.9),
        ),
      ),
    ),
  );
}
