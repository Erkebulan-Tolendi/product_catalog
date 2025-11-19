import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/app_button.dart';
import 'package:product_catalog/src/core/utils/extensions/context_extension.dart';

/// {@template primary_button}
/// A custom primary button widget that adapts to the platform.
/// {@endtemplate}
class PrimaryButton extends AppButton {
  /// {@macro primary_button}
  const PrimaryButton({
    super.key,
    required super.label,
    super.onTap,
    super.leading,
    super.trailing,
    super.appButtonSize,
    super.isExpanded,
    super.width,
    super.allowTapButton,
    super.isLoading,
    super.maxLines,
  });

  @override
  Color backgroundColor(BuildContext context) {
    return context.buttonTheme.primaryDefault;
  }

  @override
  Color disabledColor(BuildContext context) {
    return context.buttonTheme.primaryDisabled;
  }

  @override
  Color focusColor(BuildContext context) {
    return context.buttonTheme.primaryFocused;
  }

  @override
  Color textColor(BuildContext context) {
    return context.buttonTheme.primaryText;
  }

  @override
  Color? shadowColor(BuildContext context) {
    return null;
  }
}
