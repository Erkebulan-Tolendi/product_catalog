import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/app_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// {@template tertiary_button}
/// A custom tertiary button widget that adapts to the platform.
/// {@endtemplate}
///
class TertiaryButton extends AppButton {
  /// {@macro tertiary_button}
  const TertiaryButton({
    super.key,
    required super.label,
    super.onTap,
    super.leading,
    super.trailing,
    super.appButtonSize,
    super.isExpanded,
    super.width,
    super.allowTapButton,
  });

  @override
  Color backgroundColor(BuildContext context) {
    return AppColors.grayLight3;
  }

  @override
  Color disabledColor(BuildContext context) {
    return AppColors.grayLight3;
  }

  @override
  Color focusColor(BuildContext context) {
    return Colors.transparent;
  }

  @override
  Color textColor(BuildContext context) {
    return AppColors.grayDeep2;
  }

  @override
  Color? shadowColor(BuildContext context) {
    return Colors.transparent;
  }

  @override
  Color disabledTextColor(BuildContext context) {
    return AppColors.grayMedium3;
  }
}
