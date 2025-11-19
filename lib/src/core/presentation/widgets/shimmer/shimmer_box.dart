import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

part 'animation.dart';
part 'animator.dart';
part 'shimmer.dart';

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    this.width = 80,
    this.height = 16,
    this.radius = 12,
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
  Widget build(BuildContext context) => Shimmer(
    color:
        backgroundColor ??
        context.theme.whenByValue(light: const Color(0xFFFFFFFF), dark: const Color(0xFF000000)),
    colorOpacity: 0.4,
    cornerRadius: radius,
    direction: direction ?? const ShimmerDirection.fromLeftToRight(),
    child: SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: border,
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          color:
              color ??
              context.theme.whenByValue(
                light: const Color(0xffEAECED),
                dark: const Color(0xff505051),
              ),
        ),
      ),
    ),
  );
}
