import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// A function that builds an icon widget.
typedef IconBuilder =
    Widget Function(Color iconColor, double iconSize, EdgeInsetsGeometry iconContainerPadding);

/// {@template app_button}
/// A custom text button widget that adapts to the platform.
/// {@endtemplate}
abstract class AppButton extends StatelessWidget {
  /// {@macro app_text_button}
  const AppButton({
    super.key,
    required this.label,
    this.onTap,
    this.leading,
    this.trailing,
    this.appButtonSize = AppButtonSize.medium,
    this.width,
    this.isExpanded = true,
    this.allowTapButton,
    this.isLoading = false,
    this.child,
    this.maxLines,
  });

  /// The label for the text button.
  final String? label;

  /// The width of the button.
  final double? width;

  /// Whether the button should expand to the full width.
  final bool isExpanded;

  /// The callback function for the text button.
  final VoidCallback? onTap;

  /// The leading icon for the text button.
  final IconBuilder? leading;

  /// The trailing icon for the text button.
  final IconBuilder? trailing;

  /// The size of the text button.
  final AppButtonSize appButtonSize;

  /// Controls whether the button is tappable.
  final ValueNotifier<bool>? allowTapButton;

  /// Whether the button in loading state.
  final bool isLoading;

  /// Custom child
  final Widget? child;

  ///
  final int? maxLines;

  /// The background color for the text button.
  Color backgroundColor(BuildContext context);

  /// The focus color for the text button.
  Color focusColor(BuildContext context);

  /// The hover color for the text button.
  // Color? hoverColor(BuildContext context);

  /// The disabled color for the text button.
  Color disabledColor(BuildContext context);

  /// The text color for the text button.
  Color textColor(BuildContext context);

  Color? shadowColor(BuildContext context);

  /// The disabled text color for the text button.
  Color disabledTextColor(BuildContext context) {
    return AppColors.white;
    // return context.buttonTheme.primaryDefault;
  }

  /// The default border for the text button.
  BorderSide defaultBorder(BuildContext context) => BorderSide.none;

  /// The focused border for the text button.
  BorderSide focusedBorder(BuildContext context) => BorderSide.none;

  /// The hover border for the text button.
  BorderSide hoverBorder(BuildContext context) => BorderSide.none;

  /// The disabled border for the text button.
  BorderSide disabledBorder(BuildContext context) => BorderSide.none;

  @override
  Widget build(BuildContext context) {
    final btnWidth = width ?? (isExpanded ? double.infinity : null);
    final betweenSpace = switch (appButtonSize) {
      AppButtonSize.small || AppButtonSize.xSmall => AppSpacing.xSmall,
      AppButtonSize.medium => AppSpacing.medium,
      AppButtonSize.large => AppSpacing.large,
      AppButtonSize.xLarge => AppSpacing.xLarge,
    };

    Widget getWidget(bool allowTap) => SizedBox(
      height: appButtonSize.buttonHeight,
      width: btnWidth,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shadowColor: shadowColor(context),
          shape: RoundedRectangleBorder(
            borderRadius: appButtonSize.borderRadius,
            side: defaultBorder(context),
          ),
          backgroundColor: backgroundColor(context),
          foregroundColor: textColor(context),
          disabledBackgroundColor: disabledColor(context),
          // disabledForegroundColor: disabledTextColor(context),
          // minimumSize: Size(btnWidth ?? 0, appButtonSize.buttonHeight),
          // fixedSize: btnWidth != null
          //     ? Size(btnWidth, appButtonSize.buttonHeight)
          //     : Size.fromHeight(appButtonSize.buttonHeight),
          padding: appButtonSize.padding,
        ),
        onPressed: allowTap ? onTap : null,
        child: isLoading
            ? SizedBox.square(
                dimension: appButtonSize.iconSize,
                child: const CircularProgressIndicator.adaptive(),
              )
            : child ??
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leading != null) ...[
                        leading!(
                          onTap != null ? textColor(context) : disabledTextColor(context),
                          appButtonSize.iconSize,
                          appButtonSize.iconContainerPadding,
                        ),
                        SizedBox(width: betweenSpace.toDouble()),
                      ],
                      if (label != null)
                        Expanded(
                          child: Text(
                            label!,
                            textAlign: TextAlign.center,
                            maxLines: maxLines,
                            overflow: TextOverflow.ellipsis,
                            style: switch (appButtonSize) {
                              AppButtonSize.xSmall => context.appTextTheme.titleSemiBold14,
                              AppButtonSize.small => context.appTextTheme.titleSemiBold14,
                              AppButtonSize.medium => context.appTextTheme.titleSemiBold16,
                              AppButtonSize.large => context.appTextTheme.titleSemiBold18,
                              AppButtonSize.xLarge => context.appTextTheme.titleSemiBold22,
                            },
                          ),
                        ),
                      if (trailing != null) ...[
                        SizedBox(width: betweenSpace.toDouble()),
                        trailing!(
                          onTap != null ? textColor(context) : disabledTextColor(context),
                          appButtonSize.iconSize,
                          appButtonSize.iconContainerPadding,
                        ),
                      ],
                    ],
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

/// Enum for button sizes
enum AppButtonSize {
  /// Extra small button size, height: 32, iconSize: 13.33 (16 with padding)
  ///
  /// Icon Container Padding: 1.33
  xSmall(
    buttonHeight: 32,
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    iconSize: 13.33,
    borderRadius: BorderRadius.all(AppRadius.xSmall),
    iconContainerPadding: EdgeInsets.all(1.33),
  ),

  /// Small button size, height: 40, iconSize: 16.67 (20 with padding)
  ///
  /// Icon Container Padding: 1.67
  small(
    buttonHeight: 40,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    iconSize: 16.67,
    borderRadius: BorderRadius.all(AppRadius.small),
    iconContainerPadding: EdgeInsets.all(1.67),
  ),

  /// Medium button size, height: 48, iconSize: 20 (24 with padding)
  ///
  /// Icon Container Padding: 2
  medium(
    buttonHeight: 48,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    iconSize: 20,
    borderRadius: BorderRadius.all(AppRadius.medium),
    iconContainerPadding: EdgeInsets.all(2),
  ),

  /// Large button size, height: 52, iconSize: 23.33  (28 with padding)
  ///
  /// Icon Container Padding: 2.33
  large(
    buttonHeight: 52,
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    iconSize: 23.33,
    borderRadius: BorderRadius.all(AppRadius.large),
    iconContainerPadding: EdgeInsets.all(2.33),
  ),

  /// Extra large button size, height: 64, iconSize: 26.67 (32 with padding)
  ///
  /// Icon Container Padding: 2.67
  xLarge(
    buttonHeight: 64,
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
    iconSize: 26.67,
    borderRadius: BorderRadius.all(AppRadius.xLarge),
    iconContainerPadding: EdgeInsets.all(2.67),
  );

  const AppButtonSize({
    required this.buttonHeight,
    required this.iconSize,
    this.padding,
    required this.borderRadius,
    required this.iconContainerPadding,
  });

  final double buttonHeight;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry iconContainerPadding;
  final double iconSize;
  final BorderRadiusGeometry borderRadius;
}
