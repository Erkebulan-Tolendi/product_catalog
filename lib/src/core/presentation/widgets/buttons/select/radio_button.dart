import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/select/check_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class RadioButton extends CheckButton {
  const RadioButton({super.key, 
    required super.size,
    required super.type,
    super.disabled,
    super.label,
    super.onTap,
    super.selected,
  });

  @override
  BorderRadius borderRadius() {
    return const BorderRadius.all(Radius.circular(100));
  }

  @override
  Widget icon() {
    if (type == CheckButtonType.accent) {
      return Icon(Icons.check, size: size.iconSize, color: AppColors.white);
    } else {
      return Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(100)),
          color: disabled ? AppColors.grayLight3 : AppColors.white,
        ),
        height: size.innerDotSize,
        width: size.innerDotSize,
      );
    }
  }
}
