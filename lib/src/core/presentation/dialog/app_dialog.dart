import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/primary_button.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/tertiary_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// Basic 'Window' component. It is often used with characters.
class AppDialog extends StatelessWidget {
  /// Widgets
  final Widget? icon;
  final String? title;
  final String? description;
  final String? okButtonText;
  final String? cancelButtonText;
  final bool? showCloseButton;
  final bool isHorizontalButtons;

  /// Callbacks
  final void Function()? onOkPressed;
  final void Function()? onCancelPressed;

  /// Styles
  final EdgeInsetsGeometry? contentPadding;
  final double? iconSize;
  final TextAlign? textAlign;
  final BorderRadiusGeometry? borderRadius;

  const AppDialog({
    super.key,
    this.icon,
    this.title,
    this.description,
    this.okButtonText,
    this.cancelButtonText,
    this.showCloseButton,
    this.onOkPressed,
    this.onCancelPressed,
    this.contentPadding,
    this.iconSize,
    this.textAlign,
    this.borderRadius,
    this.isHorizontalButtons = true,
  }) : assert(icon != null || title != null || description != null);

  static Future<bool?> show(
    BuildContext context, {
    Widget? icon,
    String? title,
    String? description,
    String? okButtonText,
    String? cancelButtonText,
    bool? showCloseButton,
    void Function()? onOkPressed,
    void Function()? onCancelPressed,
    EdgeInsetsGeometry? contentPadding,
    double? iconSize,
    TextAlign? textAlign,
    BorderRadiusGeometry? borderRadius,
    bool isHorizontalButtons = true,
  }) async {
    return await showDialog<bool?>(
      context: context,
      routeSettings: const RouteSettings(name: 'AppDialog'),
      builder: (context) {
        return AppDialog(
          icon: icon,
          title: title,
          description: description,
          okButtonText: okButtonText,
          cancelButtonText: cancelButtonText,
          showCloseButton: showCloseButton,
          onOkPressed: onOkPressed,
          onCancelPressed: onCancelPressed,
          contentPadding: contentPadding,
          iconSize: iconSize,
          textAlign: textAlign,
          borderRadius: borderRadius,
          isHorizontalButtons: isHorizontalButtons,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0),
      shape: RoundedRectangleBorder(borderRadius: borderRadius ?? BorderRadius.circular(16.0)),
      child: Stack(
        children: [
          if (showCloseButton == true)
            const Positioned(
              top: -8,
              right: -8,
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: CloseButton(color: AppColors.grayDeep2),
              ),
            ),
          Padding(
            padding: contentPadding ?? const EdgeInsets.fromLTRB(24.0, 32.0, 24.0, 24.0),
            child: Column(
              crossAxisAlignment: textAlign == TextAlign.start
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[icon!, const Gap(8.0)],
                if (title != null) ...[
                  Text(
                    title!,
                    textAlign: textAlign ?? TextAlign.center,
                    style: context.appTextTheme.titleSemiBold18?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Gap(16.0),
                ],
                if (description != null) ...[
                  Text(
                    description!,
                    textAlign: textAlign ?? TextAlign.center,
                    style: context.appTextTheme.bodyRegular14?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                if (okButtonText != null || cancelButtonText != null) ...[
                  const Gap(24.0),
                  if (isHorizontalButtons)
                    Row(
                      children: [
                        if (cancelButtonText != null)
                          Expanded(
                            child: TertiaryButton(
                              label: cancelButtonText,
                              onTap: onCancelPressed ?? () => context.router.maybePop(false),
                            ),
                          ),
                        if (okButtonText != null && cancelButtonText != null) const Gap(8.0),
                        if (okButtonText != null)
                          Expanded(
                            child: PrimaryButton(
                              label: okButtonText,
                              onTap: onOkPressed ?? () => context.router.maybePop(true),
                            ),
                          ),
                      ],
                    )
                  else ...[
                    if (cancelButtonText != null)
                      TertiaryButton(
                        label: cancelButtonText,
                        onTap: onCancelPressed ?? () => context.router.maybePop(false),
                      ),
                    if (okButtonText != null && cancelButtonText != null) const Gap(8.0),
                    if (okButtonText != null)
                      PrimaryButton(
                        label: okButtonText,
                        onTap: onOkPressed ?? () => context.router.maybePop(true),
                      ),
                  ],
                ] else
                  const Gap.expand(8.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
