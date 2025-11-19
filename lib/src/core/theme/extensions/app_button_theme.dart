import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// {@template app_button_theme}
/// Theme class which provides configuration of buttons
/// {@endtemplate}
class AppButtonTheme extends ThemeExtension<AppButtonTheme> {
  /// {@macro app_button_theme}
  const AppButtonTheme({
    required this.primaryText,
    required this.primaryDefault,
    required this.primaryHover,
    required this.primaryFocused,
    required this.primaryDisabled,
    required this.secondaryDefault,
    required this.secondaryDisabled,
    required this.secondaryFocused,
    required this.secondaryHover,
    required this.primaryTextOnBrand,
  });

  /// {@macro app_button_theme}
  const AppButtonTheme.light()
    : this(
        primaryText: AppColors.white,
        primaryDefault: AppColors.primary500,
        primaryHover: AppColors.primary500,
        primaryFocused: AppColors.primary500,
        primaryDisabled: AppColors.primary300,
        secondaryDefault: AppColors.white,
        secondaryDisabled: AppColors.white,
        secondaryFocused: AppColors.white,
        secondaryHover: AppColors.white,
        primaryTextOnBrand: AppColors.grayDeep2,
      );

  /// The color of the primary text.
  final Color primaryText;

  /// The color of the primary button default.
  final Color primaryDefault;

  /// The color of the primary button hover.
  final Color primaryHover;

  /// The color of the primary button focused.
  final Color primaryFocused;

  /// The color of the primary button disabled.
  final Color primaryDisabled;

  /// The color of the secondary button default.
  final Color secondaryDefault;

  /// The color of the secondary button focused.
  final Color secondaryFocused;

  /// The color of the secondary button hover.
  final Color secondaryHover;

  /// The color of the secondary button disabled.
  final Color secondaryDisabled;

  final Color primaryTextOnBrand;

  @override
  ThemeExtension<AppButtonTheme> copyWith({
    Color? primaryText,
    Color? primaryDefault,
    Color? primaryHover,
    Color? primaryFocused,
    Color? primaryDisabled,
    Color? secondaryDefault,
    Color? secondaryDisabled,
    Color? secondaryFocused,
    Color? secondaryHover,
    Color? primaryTextOnBrand,
  }) {
    return AppButtonTheme(
      primaryText: primaryText ?? this.primaryText,
      primaryDefault: primaryDefault ?? this.primaryDefault,
      primaryHover: primaryHover ?? this.primaryHover,
      primaryFocused: primaryFocused ?? this.primaryFocused,
      primaryDisabled: primaryDisabled ?? this.primaryDisabled,
      secondaryDefault: secondaryDefault ?? this.secondaryDefault,
      secondaryDisabled: secondaryDisabled ?? this.secondaryDisabled,
      secondaryFocused: secondaryFocused ?? this.secondaryFocused,
      secondaryHover: secondaryHover ?? this.secondaryHover,
      primaryTextOnBrand: primaryTextOnBrand ?? this.primaryTextOnBrand,
    );
  }

  @override
  ThemeExtension<AppButtonTheme> lerp(covariant ThemeExtension<AppButtonTheme>? other, double t) {
    if (other is! AppButtonTheme) {
      return this;
    }

    return AppButtonTheme(
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      primaryDefault: Color.lerp(primaryDefault, other.primaryDefault, t)!,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t)!,
      primaryFocused: Color.lerp(primaryFocused, other.primaryFocused, t)!,
      primaryDisabled: Color.lerp(primaryDisabled, other.primaryDisabled, t)!,
      secondaryDefault: Color.lerp(secondaryDefault, other.secondaryDefault, t)!,
      secondaryDisabled: Color.lerp(secondaryDisabled, other.secondaryDisabled, t)!,
      secondaryFocused: Color.lerp(secondaryFocused, other.secondaryFocused, t)!,
      secondaryHover: Color.lerp(secondaryHover, other.secondaryHover, t)!,
      primaryTextOnBrand: Color.lerp(primaryTextOnBrand, other.primaryTextOnBrand, t)!,
    );
  }
}
