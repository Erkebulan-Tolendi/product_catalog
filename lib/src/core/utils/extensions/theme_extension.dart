import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';

/// Extension on [ThemeData] providing utility methods for theme-based value selection.
extension ThemeDataExtension on ThemeData {
  // Usage '''
  //  context.theme.when(dark: () => AppDarkColors.main, light: () =>
  // AppLightColors.main,)
  // ''''
  T when<T>({required T Function() light, required T Function() dark}) {
    switch (brightness) {
      case Brightness.light:
        return light();
      case Brightness.dark:
        return dark();
    }
  }

  /// Returns a value depending on the current theme brightness.
  ///
  /// Parameters:
  /// - [light]: Value to return when the theme is light.
  /// - [dark]: Value to return when the theme is dark.
  ///
  /// Returns the value corresponding to the current theme brightness.
  T whenByValue<T extends Object?>({required T light, required T dark}) {
    switch (brightness) {
      case Brightness.light:
        return light;
      case Brightness.dark:
        return dark;
    }
  }

  /// Returns a value depending on the current theme brightness, with a default fallback.
  ///
  /// Parameters:
  /// - [orElse]: Default value to use if no specific value is provided for the current theme brightness.
  /// - [light]: (Optional) Value to return when the theme is light.
  /// - [dark]: (Optional) Value to return when the theme is dark.
  ///
  /// Returns the value corresponding to the current theme brightness, or [orElse] if not specified.
  T maybeWhenByValue<T extends Object?>({required T orElse, T? light, T? dark}) =>
      whenByValue<T>(light: light ?? orElse, dark: dark ?? orElse);
}

extension ThemeColorExtension on ThemeData {
  Color get neutralGray =>
      brightness == Brightness.light ? DemoLightColors.neutralGray : DemoColors.neutralGray;

  Color get background =>
      brightness == Brightness.light ? DemoLightColors.background : DemoColors.background;

  // Color get inversion => brightness == Brightness.light ? Colors.black : Colors.white;

  // Color get cardBackgroundDark =>
  //     brightness == Brightness.light ? DemoLightColors.cardBackgroundDark : DemoColors.cardBackgroundDark;
}
