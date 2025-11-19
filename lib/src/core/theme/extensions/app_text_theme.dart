import 'package:flutter/material.dart';

@immutable
class AppTextTheme extends ThemeExtension<AppTextTheme> {
  // Body Styles
  final TextStyle? bodyMedium18;
  final TextStyle? bodyRegular18;
  final TextStyle? bodyMedium16;
  final TextStyle? bodyRegular16;
  final TextStyle? bodyMedium14;
  final TextStyle? bodyRegular14;

  // Caption Styles
  final TextStyle? captionRegular11;
  final TextStyle? captionMedium11;
  final TextStyle? captionRegular13;
  final TextStyle? captionMedium13;

  // Title Styles
  final TextStyle? titleSemiBold14;
  final TextStyle? titleBold14;
  final TextStyle? titleSemiBold16;
  final TextStyle? titleBold16;
  final TextStyle? titleSemiBold18;
  final TextStyle? titleBold18;
  final TextStyle? titleSemiBold20;
  final TextStyle? titleBold20;
  final TextStyle? titleBold22;
  final TextStyle? titleSemiBold22;
  final TextStyle? titleSemiBold24;
  final TextStyle? bold28;
  final TextStyle? bold32;

  const AppTextTheme({
    // Body Styles
    this.bodyRegular18,
    this.bodyMedium18,
    this.bodyMedium16,
    this.bodyRegular16,
    this.bodyMedium14,
    this.bodyRegular14,

    // Caption Styles
    this.captionRegular11,
    this.captionMedium11,
    this.captionRegular13,
    this.captionMedium13,

    // Title Styles
    this.titleSemiBold14,
    this.titleBold14,
    this.titleSemiBold16,
    this.titleBold16,
    this.titleSemiBold18,
    this.titleBold18,
    this.titleSemiBold20,
    this.titleBold20,
    this.titleSemiBold24,
    this.titleSemiBold22,
    this.titleBold22,
    this.bold28,
    this.bold32,
  });

  const AppTextTheme.fallback()
    : this(
        // Body Styles
        bodyRegular18: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.33,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bodyMedium18: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          height: 1.33,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bodyMedium16: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 1.375,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bodyRegular16: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.375,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bodyMedium14: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.42,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bodyRegular14: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.42,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),

        // Caption Styles
        captionRegular11: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
          height: 1.18,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        captionMedium11: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          height: 1.18,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        captionRegular13: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          height: 1.38,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        captionMedium13: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          height: 1.38,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),

        // Title Styles
        titleSemiBold14: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.42,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleBold14: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.42,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleSemiBold16: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 1.375,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleBold16: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.375,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleSemiBold18: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.33,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleBold18: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1.33,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleSemiBold20: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.30,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleBold20: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.30,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleSemiBold24: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 1.25,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleSemiBold22: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 1.27,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        titleBold22: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.30,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bold28: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.21,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
        bold32: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 1,
          fontStyle: FontStyle.normal,
          decoration: TextDecoration.none,
          letterSpacing: 0,
        ),
      );

  @override
  AppTextTheme copyWith({
    // Body Styles
    TextStyle? bodyMedium18,
    TextStyle? bodyRegular18,
    TextStyle? bodyMedium16,
    TextStyle? bodyRegular16,
    TextStyle? bodyMedium14,
    TextStyle? bodyRegular14,

    // Caption Styles
    TextStyle? captionRegular11,
    TextStyle? captionMedium11,
    TextStyle? captionRegular13,
    TextStyle? captionMedium13,

    // Title Styles
    TextStyle? titleSemiBold14,
    TextStyle? titleBold14,
    TextStyle? titleSemiBold16,
    TextStyle? titleBold16,
    TextStyle? titleSemiBold18,
    TextStyle? titleBold18,
    TextStyle? titleSemiBold22,
    TextStyle? titleSemiBold24,
    TextStyle? titleBold22,
    TextStyle? bold28,
    TextStyle? bold32,
  }) {
    return AppTextTheme(
      // Body Styles
      bodyRegular18: bodyRegular18 ?? this.bodyRegular18,
      bodyMedium18: bodyMedium18 ?? this.bodyMedium18,
      bodyMedium16: bodyMedium16 ?? this.bodyMedium16,
      bodyRegular16: bodyRegular16 ?? this.bodyRegular16,
      bodyMedium14: bodyMedium14 ?? this.bodyMedium14,
      bodyRegular14: bodyRegular14 ?? this.bodyRegular14,

      // Caption Styles
      captionRegular11: captionRegular11 ?? this.captionRegular11,
      captionMedium11: captionMedium11 ?? this.captionMedium11,
      captionRegular13: captionRegular13 ?? this.captionRegular13,
      captionMedium13: captionMedium13 ?? this.captionMedium13,

      // Title Styles
      titleSemiBold14: titleSemiBold14 ?? this.titleSemiBold14,
      titleBold14: titleBold14 ?? this.titleBold14,
      titleSemiBold16: titleSemiBold16 ?? this.titleSemiBold16,
      titleBold16: titleBold16 ?? this.titleBold16,
      titleSemiBold18: titleSemiBold18 ?? this.titleSemiBold18,
      titleBold18: titleBold18 ?? this.titleBold18,
      titleSemiBold24: titleSemiBold24 ?? this.titleSemiBold24,
      titleSemiBold22: titleSemiBold22 ?? this.titleSemiBold22,
      titleBold22: titleBold22 ?? this.titleBold22,
      bold28: bold28 ?? this.bold28,
      bold32: bold32 ?? this.bold32,
    );
  }

  @override
  AppTextTheme lerp(AppTextTheme? other, double t) {
    if (other is! AppTextTheme) return this;
    return AppTextTheme(
      // Body Styles
      bodyRegular18: TextStyle.lerp(bodyRegular18, other.bodyRegular18, t),
      bodyMedium18: TextStyle.lerp(bodyMedium18, other.bodyMedium18, t),
      bodyMedium16: TextStyle.lerp(bodyMedium16, other.bodyMedium16, t),
      bodyRegular16: TextStyle.lerp(bodyRegular16, other.bodyRegular16, t),
      bodyMedium14: TextStyle.lerp(bodyMedium14, other.bodyMedium14, t),
      bodyRegular14: TextStyle.lerp(bodyRegular14, other.bodyRegular14, t),

      // Caption Styles
      captionRegular11: TextStyle.lerp(captionRegular11, other.captionRegular11, t),
      captionMedium11: TextStyle.lerp(captionMedium11, other.captionMedium11, t),
      captionRegular13: TextStyle.lerp(captionRegular13, other.captionRegular13, t),
      captionMedium13: TextStyle.lerp(captionMedium13, other.captionMedium13, t),

      // Title Styles
      titleSemiBold14: TextStyle.lerp(titleSemiBold14, other.titleSemiBold14, t),
      titleBold14: TextStyle.lerp(titleBold14, other.titleBold14, t),
      titleSemiBold16: TextStyle.lerp(titleSemiBold16, other.titleSemiBold16, t),
      titleBold16: TextStyle.lerp(titleBold16, other.titleBold16, t),
      titleSemiBold18: TextStyle.lerp(titleSemiBold18, other.titleSemiBold18, t),
      titleBold18: TextStyle.lerp(titleBold18, other.titleBold18, t),
      titleSemiBold24: TextStyle.lerp(titleSemiBold24, other.titleSemiBold24, t),
      titleSemiBold22: TextStyle.lerp(titleSemiBold22, other.titleSemiBold22, t),
      titleBold22: TextStyle.lerp(titleBold22, other.titleBold22, t),
      bold28: TextStyle.lerp(bold28, other.bold28, t),
      bold32: TextStyle.lerp(bold32, other.bold32, t),
    );
  }
}
