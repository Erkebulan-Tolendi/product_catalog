import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/dialog/app_dialog.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class InfoDialog extends StatelessWidget {
  /// Widgets
  final IconData? icon;
  final String? title;
  final String? description;
  final String? okButtonText;
  final String? cancelButtonText;

  /// Callbacks
  final void Function()? onOkPressed;
  final void Function()? onCancelPressed;

  /// Styles
  final EdgeInsetsGeometry? contentPadding;
  final List<Color>? iconGradientColors;
  final double? iconSize;
  final TextAlign? textAlign;

  const InfoDialog({
    super.key,
    this.icon,
    this.title,
    this.description,
    this.okButtonText,
    this.cancelButtonText,
    this.onOkPressed,
    this.onCancelPressed,
    this.contentPadding,
    this.iconGradientColors,
    this.iconSize,
    this.textAlign,
  }) : assert(icon != null || title != null || description != null),
       assert(okButtonText != null || cancelButtonText != null);

  static Future<bool?> show(
    BuildContext context, {
    IconData? icon,
    String? title,
    String? description,
    String? okButtonText,
    String? cancelButtonText,
    void Function()? onOkPressed,
    void Function()? onCancelPressed,
    EdgeInsetsGeometry? contentPadding,
    List<Color>? iconGradientColors,
    double? iconSize,
    TextAlign? textAlign,
  }) async {
    return await showDialog<bool?>(
      context: context,
      routeSettings: const RouteSettings(name: 'InfoDialog'),
      builder: (context) {
        return InfoDialog(
          icon: icon,
          title: title,
          description: description,
          okButtonText: okButtonText,
          cancelButtonText: cancelButtonText,
          onOkPressed: onOkPressed,
          onCancelPressed: onCancelPressed,
          contentPadding: contentPadding,
          iconGradientColors: iconGradientColors,
          iconSize: iconSize,
          textAlign: textAlign,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      icon: ShaderMask(
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: iconGradientColors ?? const [AppColors.grayLight2, AppColors.grayMedium4],
          ).createShader(bounds);
        },
        child: IconContainer(
          icon!,
          size: iconSize ?? 56.0,
          color: Colors.white, // Use white so gradient shows through
        ),
      ),
      title: title,
      description: description,
      okButtonText: okButtonText,
      cancelButtonText: cancelButtonText,
      showCloseButton: false,
      onOkPressed: onOkPressed,
      onCancelPressed: onCancelPressed,
      contentPadding: contentPadding,
      iconSize: iconSize,
      textAlign: textAlign,
    );
  }
}
