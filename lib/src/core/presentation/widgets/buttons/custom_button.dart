import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.onPressed,
    required this.style,
    required this.child,
    super.key,
    this.width,
    this.height,
    this.text = '',
    this.isExpanded = true,
    this.onLongPress,
    this.allowTapButton,
  });
  final Widget? child;
  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final double? width;
  final double? height;
  final String text;
  final bool isExpanded;
  final VoidCallback? onLongPress;
  final ValueNotifier<bool>? allowTapButton;

  @override
  Widget build(BuildContext context) {
    Widget getWidget(bool allowTap) => SizedBox(
      width: width ?? (isExpanded ? double.infinity : null),
      height: height,
      child: ElevatedButton(
        onPressed: allowTap ? onPressed : null,
        onLongPress: onLongPress,
        style: style,
        child:
            child ??
            Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: context.deviceSize.maybeWhenByValue(orElse: 16, smallPhone: 14),
              ),
              textAlign: TextAlign.center,
            ),
      ),
    );

    if (allowTapButton != null) {
      return ValueListenableBuilder(
        valueListenable: allowTapButton!,
        builder: (context, v, c) => getWidget(v),
      );
    }

    return getWidget(true);
  }
}

class CustomButtonStyles {
  const CustomButtonStyles._();

  static ButtonStyle primaryButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor,
    Color? foregroundColor = Colors.white,
    Color? disabledForegroundColor = AppColors.primary300,
    Color? disabledBackgroundColor,
    Color? shadowColor,
    EdgeInsetsGeometry? padding,
    BorderSide side = BorderSide.none,
  }) => ElevatedButton.styleFrom(
    fixedSize: Size.fromHeight(height),
    foregroundColor: foregroundColor,
    backgroundColor: backgroundColor ?? AppColors.primary500,
    disabledForegroundColor: disabledForegroundColor,
    // disabledBackgroundColor: disabledBackgroundColor ?? context.theme.mainColor.withOpacity(0.4),
    elevation: elevation,
    // shadowColor: shadowColor ?? context.theme.background50,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      side: side,
    ),
    padding: padding,
  );

  static ButtonStyle lightGreenButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor,
    Color? foregroundColor = AppColors.primary500,
    Color? disabledForegroundColor = Colors.white,
    Color? disabledBackgroundColor,
    Color? shadowColor,
    EdgeInsetsGeometry? padding,
    BorderSide side = BorderSide.none,
  }) => ElevatedButton.styleFrom(
    fixedSize: Size.fromHeight(height),
    foregroundColor: foregroundColor,
    backgroundColor: backgroundColor ?? const Color(0x1A22AB6A),
    disabledForegroundColor: disabledForegroundColor,
    // disabledBackgroundColor: disabledBackgroundColor ?? context.theme.mainColor.withOpacity(0.4),
    elevation: elevation,
    // shadowColor: shadowColor ?? context.theme.background50,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      side: side,
    ),
    padding: padding,
  );

  static ButtonStyle secondaryButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.green,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: Colors.green),
      ),
    );
  }

  static ButtonStyle whiteWithGreenBorders(
    BuildContext context, {
    EdgeInsets? padding,
    Color foregroundColor = Colors.black,
  }) => ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: foregroundColor,
    disabledBackgroundColor: Colors.white10,
    disabledForegroundColor: Colors.black38,
    padding: padding,
    elevation: 0,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      side: BorderSide(width: 1.6, color: AppColors.primary500),
    ),
  );
}
