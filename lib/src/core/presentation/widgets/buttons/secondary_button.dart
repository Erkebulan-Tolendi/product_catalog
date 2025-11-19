import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/app_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// {@template secondary_button}
/// A custom secondary button widget that adapts to the platform.
/// {@endtemplate}
///
class SecondaryButton extends AppButton {
  /// {@macro secondary_button}
  const SecondaryButton({
    super.key,
    required super.label,
    super.onTap,
    super.leading,
    super.trailing,
    super.appButtonSize,
    super.isExpanded,
    super.width,
    super.allowTapButton,
    super.child,
    this.ownBackgroundColor,
    this.ownShadowColor,
  });

  /// Own background color
  final Color? ownBackgroundColor;

  /// Own shadow color
  final Color? ownShadowColor;

  @override
  Color backgroundColor(BuildContext context) {
    return ownBackgroundColor ?? context.buttonTheme.secondaryDefault;
  }

  @override
  Color disabledColor(BuildContext context) {
    return context.buttonTheme.secondaryDisabled;
  }

  @override
  Color focusColor(BuildContext context) {
    return context.buttonTheme.secondaryFocused;
  }

  @override
  Color textColor(BuildContext context) {
    return context.buttonTheme.primaryTextOnBrand;
  }

  @override
  Color? shadowColor(BuildContext context) {
    return ownShadowColor;
  }

  @override
  Color disabledTextColor(BuildContext context) {
    return AppColors.grayMedium3;
  }
}
