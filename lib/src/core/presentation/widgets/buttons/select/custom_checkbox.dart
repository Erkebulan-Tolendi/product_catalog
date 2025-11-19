import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/select/check_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class CustomCheckbox extends CheckButton {
  const CustomCheckbox({super.key, 
    required super.size,
    required super.type,
    super.disabled,
    super.label,
    super.onTap,
    super.selected,
  });

  @override
  BorderRadius borderRadius() {
    return const BorderRadius.all(Radius.circular(8));
  }

  @override
  Widget icon() {
    if (type == CheckButtonType.accent) {
      return Icon(Icons.check, size: size.iconSize, color: AppColors.white);
    } else {
      return Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          color: AppColors.white,
        ),
        height: 2,
        width: size.checkboxSqareWidth,
      );
    }
  }
}
