import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class CustomEscButton extends StatelessWidget {
  final Function()? onTap;
  final double height;
  final double width;
  final double iconSize;
  final Color? bgColor;
  final Color? iconColor;

  const CustomEscButton({
    super.key,
    this.onTap,
    this.height = 24,
    this.width = 24,
    this.bgColor,
    this.iconColor,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: bgColor ?? AppColors.situationalLightGray,
      ),
      child: Material(
        borderRadius: BorderRadius.circular(50),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap:
              onTap ??
              () {
                context.router.maybePop();
              },
          child: Icon(Icons.close_rounded, size: iconSize, color: iconColor ?? AppColors.black),
        ),
      ),
    );
  }
}
