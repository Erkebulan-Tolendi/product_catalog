import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// Defines the sizes for the SelectButton widget.
enum SelectButtonSize {
  /// size: 40, padding: 8
  s(height: 40, padding: EdgeInsets.all(8)),

  /// size: 32, padding: 4
  xs(height: 32, padding: EdgeInsets.all(4));

  const SelectButtonSize({required this.height, required this.padding});

  final double height;
  final EdgeInsetsGeometry padding;
}

/// Defines the types for the SelectButton widget, such as unselectedBackgroundColor, selectedBackgroundColor, unselectedIconColor, selectedIconColor and border color if exists.
enum SelectButtonType {
  white(
    unselectedBackgroundColor: AppColors.white,
    selectedBackgroundColor: AppColors.primary500,
    unselectedIconColor: AppColors.primary500,
    selectedIconColor: AppColors.white,
  ),
  gray(
    unselectedBackgroundColor: Colors.transparent,
    borderColor: AppColors.grayMedium4,
    selectedBackgroundColor: AppColors.primary500,
    unselectedIconColor: AppColors.primary500,
    selectedIconColor: AppColors.white,
  );

  const SelectButtonType({
    required this.unselectedBackgroundColor,
    required this.selectedBackgroundColor,
    required this.unselectedIconColor,
    required this.selectedIconColor,
    this.borderColor,
  });

  final Color unselectedBackgroundColor;
  final Color selectedBackgroundColor;
  final Color? borderColor;
  final Color selectedIconColor;
  final Color unselectedIconColor;
}

/// {@template select_button}
/// A customizable select button.
///
/// This button supports different sizes, types, and custom content
/// {@endtemplate}
class SelectButton extends StatelessWidget {
  /// {@macro select_button}
  const SelectButton({
    required this.selectButtonSize,
    required this.type,
    this.onTap,
    this.onTrailingTap,
    this.trailingBuilder,
    this.leadingBuilder,
    required this.label,
    this.selected = false,
    this.borderRadius,
    super.key,
  });

  /// The size of the button, defined by [SelectButtonSize].
  final SelectButtonSize selectButtonSize;

  /// The type of the button, defining its appearance, such as background color and blur.
  final SelectButtonType type;

  /// The callback function to be executed when the button is tapped.
  final VoidCallback? onTap;

  /// The callback function to be executed when the button is tapped.
  final VoidCallback? onTrailingTap;

  /// A builder function to define the content of the trailing.
  final Widget Function(Color iconColor, double iconSize)? trailingBuilder;

  /// A builder function to define the content of the leading.
  final Widget Function(Color iconColor, double iconSize)? leadingBuilder;

  /// A label of the button
  final String label;

  /// Define value for is button selected
  final bool selected;

  /// Border Radius
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: selectButtonSize.height,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? const BorderRadius.all(Radius.circular(32)),
        border: (type.borderColor != null && !selected)
            ? Border.all(color: type.borderColor!)
            : null,
        color: selected ? type.selectedBackgroundColor : type.unselectedBackgroundColor,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: borderRadius ?? const BorderRadius.all(Radius.circular(32)),
        child: InkWell(
          borderRadius: borderRadius ?? const BorderRadius.all(Radius.circular(32)),
          onTap: onTap,
          child: Padding(
            padding: selectButtonSize.padding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: leadingBuilder != null
                      ? Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: leadingBuilder!(
                            selected ? type.selectedIconColor : type.unselectedIconColor,
                            20,
                          ),
                        )
                      : const SizedBox(),
                ),
                Text(
                  label,
                  style: context.appTextTheme.titleSemiBold14?.copyWith(
                    color: selected ? AppColors.white : AppColors.textGrayDeepLink,
                  ),
                ),
                if (trailingBuilder != null)
                  SizedBox(
                    width: 26,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: IconButton(
                        onPressed: onTrailingTap,
                        padding: const EdgeInsets.all(4),
                        constraints: const BoxConstraints(maxHeight: 24, maxWidth: 24),
                        icon: trailingBuilder!(
                          selected ? type.selectedIconColor : type.unselectedIconColor,
                          16,
                        ),
                      ),
                    ),
                  )
                else
                  const Gap(8),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
