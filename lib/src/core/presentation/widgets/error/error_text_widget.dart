import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class ErrorTextWidget extends StatelessWidget {
  const ErrorTextWidget({super.key, this.text});
  final String? text;

  @override
  Widget build(BuildContext context) {
    if (text == null) return const SizedBox();

    return Text(text!, style: context.appTextTheme.bodyRegular14?.copyWith(color: AppColors.primary500));
  }
}
