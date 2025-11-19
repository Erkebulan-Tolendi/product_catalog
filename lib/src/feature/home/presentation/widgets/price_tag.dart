import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class PriceTag extends StatelessWidget {
  final String label;
  final Color? bgColor;
  const PriceTag({super.key, required this.label, this.bgColor = AppColors.black});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor ?? AppColors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: context.appTextTheme.captionMedium13?.copyWith(color: AppColors.white),
      ),
    );
  }
}
