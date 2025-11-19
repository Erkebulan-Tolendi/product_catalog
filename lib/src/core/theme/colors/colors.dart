part of '../resources.dart';

/// {@template app_colors}
/// Colors class for themes which provides direct access with static fields.
/// {@endtemplate}
class AppColors {
  const AppColors._();

  // Success
  static const Color success100 = Color(0xFFE6F9F0);
  static const Color success300 = Color(0xFF9CE7C3);
  static const Color success500 = Color(0xFF07C46A);
  static const Color success700 = Color(0xFF05894A);
  static const Color success900 = Color(0xFF034E2A);

  // Primary
  static const Color primary100 = Color(0xFFFFF4B3);
  static const Color primary300 = Color(0xFFFFE259);
  static const Color primary500 = Color(0xFFEDC501);
  static const Color primary700 = Color(0xFFD1A300);
  static const Color primary900 = Color(0xFF8C6E00);
  static const Color primaryGreen = Color(0xFF36BA5F);

  // Base
  static const Color base50 = Color(0xFFFFFFFF);
  static const Color base100 = Color(0xFFF6F6F6);
  static const Color base200 = Color(0xFFEDEDED);
  static const Color base300 = Color(0xFFD7D7D7);
  static const Color base400 = Color(0xFFB0B0B0);
  static const Color base500 = Color(0xFF959595);
  static const Color base700 = Color(0xFF808080);
  static const Color base800 = Color(0xFF333333);
  static const Color base900 = Color(0xFF000000);

  // Orange
  static const Color orange100 = Color(0xFFFDE7CC);
  static const Color orange300 = Color(0xFFFACF99);
  static const Color orange500 = Color(0xFFF8951D);
  static const Color orange700 = Color(0xFFDD7A00);
  static const Color orange900 = Color(0xFFBA6700);

  // Yellow
  static const Color yellow100 = Color(0xFFFEF4D7);
  static const Color yellow300 = Color(0xFFFDE8AE);
  static const Color yellow500 = Color(0xFFFBC635);
  static const Color yellow700 = Color(0xFFE8B220);
  static const Color yellow900 = Color(0xFFD09D10);

  static const Color situationalLightGray = Color(0xffEAECED);
  static const Color situationalGray = Color(0xffAEAEB2);
  static const Color situationalMuted = Color(0xffD1D1D6);
  static const Color textNeutralPrimary = Color(0xff0F0F0F);
  static const Color textNeutralTertiary = Color(0xff636366);
  static const Color textWarningAccent = Color(0xffFF9500);
  static const Color backgroundInputGrey = Color(0xFFF9F9F9);

  static const Color blueCompleted = Color(0xFF007AFF);
  static const Color greyCanceled = Color(0xFF999999);
  // static const Color secondary = Color(0xFF03532F);
  // static const Color primary80 = Color(0xCC4EBC73); // 80% opacity
  // static const Color primary10 = Color(0x1A4EBC73); // 10% opacity
  // static const Color tertiary = Color(0xffEBFBEF);

  // Additional Freedom Palette
  static const Color success = Color(0xFF34B5AA);
  static const Color alert = Color(0xFFF9B000);
  static const Color error = Color(0xFFE83F29);
  static const Color black = Color(0xFF000000);
  static const Color coolGray = Color(0xFFD9DADA);

  // Gray Freedom Shades
  static const Color gray7 = Color(0xFF565655);
  static const Color gray5 = Color(0xFF868786);
  static const Color gray3 = Color(0xFFB1B2B3);
  static const Color gray1 = Color(0xFFD9DADA);

  // Gray Scale
  static const Color coolBlack = Color(0xFF020913);
  static const Color grayDeep1 = Color(0xFF1A1B2F);
  static const Color grayDeep2 = Color(0xFF2E3B49);
  static const Color grayDeep3 = Color(0xFF465260);
  static const Color grayDeep4 = Color(0xFF626D7C);
  static const Color grayMedium1 = Color(0xFF737C89);
  static const Color grayMedium2 = Color(0xFF9AA5AF);
  static const Color grayMedium3 = Color(0xFFADB5BD);
  static const Color grayMedium4 = Color(0xFFCBCFDA);
  static const Color grayLight1 = Color(0xFFDDE2E5);
  static const Color grayLight2 = Color(0xFFE7EBEE);
  static const Color grayLight3 = Color(0xFFF3F5F6);
  static const Color white = Color(0xFFFFFFFF);

  // Other (from Afisha)
  static const Color background = Color(0xffF7F7F7);

  // Opacity Variants for Black
  static const Color black100 = Color(0xFF000000);
  static const Color black80 = Color(0xCC020913); // 80% opacity
  static const Color black50 = Color(0x80020913); // 50% opacity
  static const Color black40 = Color(0x66020913); // 40% opacity
  static const Color black30 = Color(0x4D020913); // 30% opacity
  static const Color black20 = Color(0x33020913); // 20% opacity
  static const Color black10 = Color(0x1A020913); // 10% opacity
  static const Color black5 = Color(0x0D020913); // 5% opacity

  // Opacity Variants for White
  static const Color white80 = Color(0xCCFFFFFF); // 80% opacity
  static const Color white70 = Color(0xB3FFFFFF); // 70% opacity
  static const Color white50 = Color(0x80FFFFFF); // 50% opacity
  static const Color white40 = Color(0x66FFFFFF); // 40% opacity
  static const Color white20 = Color(0x33FFFFFF); // 20% opacity
  static const Color white10 = Color(0x1AFFFFFF); // 10% opacity
  static const Color white5 = Color(0x0DFFFFFF); // 5% opacity

  // Text Colors
  static const Color textPrimary = Color(0xFF151516);
  static const Color textPrimaryInverted = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF5F6878);
  static const Color textTertiary = Color(0xFFAEB4BF);
  static const Color textOrangeLink = Color(0xFFFF7B0C);
  static const Color redPink = Color(0xFFFF2D55);

  static const Color textWhiteLink = Color(0xFFFFFFFF);
  static const Color textBlackLink = Color(0xFF020913);
  static const Color textGrayDeepLink = Color(0xFF2E3B49);
  static const Color textGrayLink = Color(0xFF626D7C);
  static const Color textNeutralQuaternary = Color(0xFF8E8E93);

  static const Color textNeutralSecondary = Color(0xff3A3A3C);
  // Back Office Button Colors
  // static const Color buttonBgPrimary = Color(0xFFFF7B0C);
  // static const Color buttonBgSecondary = Color(0xFFEDEEF4);
  // static const Color buttonBorderTertiary = Color(0xFFC8CCD6);
  // static const Color buttonContentPrimary = Color(0xFFFFFFFF);
  // static const Color buttonContentSecondary = Color(0xFF5F6878);
  // static const Color buttonContentTertiary = Color(0xFFAEB4BF);
  // static const Color buttonBgPrimaryHover = Color(0xFFFFA53C);
  // static const Color buttonFocus = Color(0xFF3488F3);

  // Logo Colors
  static const Color logo1 = Color(0xFF03532F);
  static const Color logo2 = Color(0xFF4FAF3B);
}

class AppGradients {
  static const List<Color> linearGradient1 = [Color(0xffFFD57B), Color(0xffFCE8E6)];
}
