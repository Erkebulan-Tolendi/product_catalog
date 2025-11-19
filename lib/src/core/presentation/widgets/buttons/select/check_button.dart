import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// Defines the sizes for the CheckButton widget.
enum CheckButtonSize {
  /// size: 40, iconSize: 24, innerDotSize: 20;
  xl(size: 40, iconSize: 24, innerDotSize: 20, checkboxSqareWidth: 20),

  /// size: 32, iconSize: 20, innerDotSize: 26;
  l(size: 32, iconSize: 20, innerDotSize: 16, checkboxSqareWidth: 16),

  /// size: 24, iconSize: 16, innerDotSize: 12;
  m(size: 24, iconSize: 16, innerDotSize: 12, checkboxSqareWidth: 14),

  /// size: 16, iconSize: 12, innerDotSize: 8;
  s(size: 16, iconSize: 12, innerDotSize: 8, checkboxSqareWidth: 10);

  const CheckButtonSize({
    required this.size,
    required this.iconSize,
    required this.innerDotSize,
    required this.checkboxSqareWidth,
  });

  final double size;
  final double iconSize;
  final double innerDotSize;
  final double checkboxSqareWidth;
}

/// Defines the types for the CheckButton widget, such as color.
enum CheckButtonType {
  base(
    unselectedColor: AppColors.grayMedium4,
    selectedColor: AppColors.primary500,
    selectedTextColor: AppColors.coolBlack,
    unselectedTextColor: AppColors.grayDeep3,
  ),
  accent(
    unselectedColor: AppColors.primary500,
    selectedColor: AppColors.primary500,
    selectedTextColor: AppColors.coolBlack,
    unselectedTextColor: AppColors.grayDeep3,
  );

  const CheckButtonType({
    required this.unselectedColor,
    required this.selectedColor,
    required this.selectedTextColor,
    required this.unselectedTextColor,
  });

  final Color unselectedColor;

  final Color selectedColor;

  final Color selectedTextColor;

  final Color unselectedTextColor;
}

/// {@template select_button}
/// A customizable radio button.
///
/// This button supports different sizes, types and text
/// {@endtemplate}
abstract class CheckButton extends StatelessWidget {
  /// {@macro select_button}
  const CheckButton({
    required this.size,
    required this.type,
    this.onTap,
    this.label,
    this.selected = false,
    this.disabled = false,
    super.key,
  });

  /// The size of the button, defined by [CheckButtonSize].
  final CheckButtonSize size;

  /// The type of the button, defining its appearance.
  final CheckButtonType type;

  /// The callback function to be executed when the button is tapped.
  final VoidCallback? onTap;

  /// A label of the button
  final String? label;

  /// Define value for is button selected
  final bool selected;

  /// Define value for is button disabled
  final bool disabled;

  /// Custom icon
  Widget icon();

  /// BorderRadius of button
  BorderRadius borderRadius();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        height: size.size,
        width: size.size,
        decoration: BoxDecoration(
          border: getBorder(),
          color: getBgColor(),
          borderRadius: borderRadius(),
        ),
        child: Material(
          borderRadius: borderRadius(),
          color: Colors.transparent,
          child: InkWell(
            onTap: disabled ? null : onTap,
            borderRadius: borderRadius(),
            child: Center(child: selected ? icon() : const SizedBox()),
          ),
        ),
      ),
      if (label != null) ...[const Gap(12), Text(label!, style: getTextStyle(context))],
    ],
  );

  Color? getBgColor() {
    if (selected) return disabled ? AppColors.grayLight1 : type.selectedColor;
    return null;
  }

  BoxBorder? getBorder() {
    if (selected) return null;
    return Border.all(color: disabled ? AppColors.grayLight1 : type.unselectedColor, width: 2);
  }

  TextStyle? getTextStyle(BuildContext context) {
    return switch (size) {
      CheckButtonSize.xl => context.appTextTheme.titleSemiBold14,
      CheckButtonSize.l => context.appTextTheme.titleSemiBold16,
      CheckButtonSize.m => context.appTextTheme.titleSemiBold18,
      CheckButtonSize.s => context.appTextTheme.titleSemiBold22,
    }?.copyWith(color: getTextColor());
  }

  Color? getTextColor() {
    if (disabled) return AppColors.grayMedium3;
    return selected ? type.selectedTextColor : type.unselectedTextColor;
  }
}
