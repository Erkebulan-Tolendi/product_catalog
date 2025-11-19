import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';
import 'package:product_catalog/src/core/constant/generated/fonts.gen.dart';
// import 'package:product_catalog/src/core/constant/generated/fonts.gen.dart';
import 'package:product_catalog/src/core/theme/extensions/app_button_theme.dart';
import 'package:product_catalog/src/core/theme/extensions/app_text_theme.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// {@template app_theme}
/// An immutable class that holds properties needed
/// to build a [ThemeData] for the app.
/// {@endtemplate}
@immutable
final class AppTheme with Diagnosticable {
  /// {@macro app_theme}
  AppTheme({required this.themeMode, this.seed})
    : darkTheme = ThemeData(
        fontFamily: FontFamily.sFPro,
        colorScheme: ColorScheme.fromSeed(
          seedColor: DemoColors.mainColor,
          secondary: DemoColors.accent,
          brightness: Brightness.dark,
          error: DemoColors.red,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: DemoColors.background,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
          scrolledUnderElevation: 0.0,
        ),
        scaffoldBackgroundColor: DemoColors.background,
        iconTheme: const IconThemeData(color: tempColor),
        tabBarTheme: TabBarThemeData(
          labelColor: tempColor,
          unselectedLabelColor: tempColor.withValues(alpha: 0.5),
          indicatorColor: tempColor,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: AppColors.situationalLightGray,
          hintStyle: TextStyle(
            fontSize: 16,
            color: AppColors.textNeutralQuaternary,
            letterSpacing: -1,
          ),
          errorStyle: TextStyle(fontSize: 14, color: AppColors.primary500, letterSpacing: -1),
          // counterStyle: TextStyle(
          //   fontSize: 11,
          //   color: AppLightColors.base500,
          // ),
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary100, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary500),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary500),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.situationalLightGray, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.situationalLightGray, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            // borderSide: BorderSide(color: AppColors.situationalLightGray),
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: DemoColors.mainColor,
            foregroundColor: Colors.black,
            disabledForegroundColor: Colors.black,
            disabledBackgroundColor: DemoColors.primary40,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: DemoColors.mainColor,
            foregroundColor: Colors.black,
            disabledForegroundColor: Colors.black,
            disabledBackgroundColor: DemoColors.primary40,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xff37393F),
          unselectedItemColor: Color(0xff8B8B91),
          selectedItemColor: Color(0xffE5E6EB),
        ),
        extensions: const [AppButtonTheme.light(), AppTextTheme.fallback()],
        cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
          primaryColor: AppColors.textNeutralSecondary,
          textTheme: CupertinoTextThemeData(
            primaryColor: AppColors.textNeutralSecondary,
            textStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            actionTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            tabLabelTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navActionTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navLargeTitleTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navTitleTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            pickerTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            dateTimePickerTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
          ),
        ),
      ),
      lightTheme = ThemeData(
        // colorSchemeSeed: seed,
        fontFamily: FontFamily.sFPro,
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary500,
          // secondary: AppColors.primaryTiketon,
          // surface: AppLightColors.base100,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
        ),
        brightness: Brightness.light,
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: AppColors.primary500,
            disabledBackgroundColor: AppColors.primary300,
            disabledForegroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
        ),
        extensions: const [AppButtonTheme.light(), AppTextTheme.fallback()],
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: AppColors.background,
          modalBarrierColor: AppColors.black40,
          showDragHandle: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: AppColors.situationalLightGray,
          hintStyle: TextStyle(
            fontSize: 16,
            color: AppColors.textNeutralQuaternary,
            letterSpacing: -1,
          ),
          errorStyle: TextStyle(fontSize: 14, color: AppColors.primary500, letterSpacing: -1),
          // counterStyle: TextStyle(
          //   fontSize: 11,
          //   color: AppLightColors.base500,
          // ),
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary100, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary500),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary500),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.situationalLightGray, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.situationalLightGray, width: 0.5),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            // borderSide: BorderSide(color: AppColors.situationalLightGray),
          ),
        ),

        /// Scrollbar Theme not works for IOS Platform
        /// To check in IOS just add platform: TargetPlatform.android to ThemeData
        scrollbarTheme: const ScrollbarThemeData(
          trackVisibility: WidgetStatePropertyAll(true),
          thumbColor: WidgetStatePropertyAll(AppColors.grayMedium4),
          thickness: WidgetStatePropertyAll(4),
          crossAxisMargin: 4,
          mainAxisMargin: 4,
          minThumbLength: 40,
          radius: Radius.circular(100),
        ),
        cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
          primaryColor: AppColors.textNeutralSecondary,
          textTheme: CupertinoTextThemeData(
            primaryColor: AppColors.textNeutralSecondary,
            textStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            actionTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            tabLabelTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navActionTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navLargeTitleTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            navTitleTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            pickerTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
            dateTimePickerTextStyle: TextStyle(
              color: AppColors.textNeutralSecondary,
              fontFamily: FontFamily.sFPro,
            ),
          ),
        ),
      );

  /// The type of theme to use.
  final ThemeMode themeMode;

  /// The seed color to generate the [ColorScheme] from.
  final Color? seed;

  /// The dark [ThemeData] for this [AppTheme].
  final ThemeData darkTheme;

  /// The light [ThemeData] for this [AppTheme].
  final ThemeData lightTheme;

  /// The default [AppTheme].
  static final defaultTheme = AppTheme(themeMode: ThemeMode.system, seed: Colors.blue);

  /// The [ThemeData] for this [AppTheme].
  /// This is computed based on the [themeMode].
  ThemeData computeTheme() {
    switch (themeMode) {
      case ThemeMode.light:
        return lightTheme;
      case ThemeMode.dark:
        return darkTheme;
      case ThemeMode.system:
        return PlatformDispatcher.instance.platformBrightness == Brightness.dark
            ? darkTheme
            : lightTheme;
    }
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ColorProperty('seed', seed));
    properties.add(EnumProperty<ThemeMode>('type', themeMode));
    properties.add(DiagnosticsProperty<ThemeData>('lightTheme', lightTheme));
    properties.add(DiagnosticsProperty<ThemeData>('darkTheme', darkTheme));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppTheme && seed == other.seed && themeMode == other.themeMode;

  @override
  int get hashCode => Object.hash(seed, themeMode);
}
