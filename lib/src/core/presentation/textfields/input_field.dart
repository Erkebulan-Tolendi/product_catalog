import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class InputField extends StatelessWidget {
  /// Size
  final InputFieldSize size;

  /// Elements
  final Widget? leading;
  final Widget? trailing;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final String? tooltipText;

  /// Decoration
  final Color fillColor;
  final String? counterText;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final bool enableFloatingLabel;

  /// Behavior
  final bool autofocus;
  final TextEditingController? controller;
  final bool enabled;
  final FocusNode? focusNode;
  final String? initialValue;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? maxLength;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final Function()? onTap;
  final bool obscureText;
  final bool readOnly;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;

  const InputField({
    super.key,
    this.size = InputFieldSize.medium,
    this.leading,
    this.trailing,
    this.leadingIcon,
    this.trailingIcon,
    this.tooltipText,

    this.fillColor = Colors.transparent,
    this.counterText,
    this.hintText,
    this.hintStyle,
    this.errorStyle,
    this.enableFloatingLabel = true,

    this.autofocus = false,
    this.controller,
    this.enabled = true,
    this.focusNode,
    this.initialValue,
    this.keyboardType,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.obscureText = false,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.validator,
  }) : assert(
         leading == null || leadingIcon == null,
         'Cannot provide both leading and leadingIcon',
       ),
       assert(
         trailing == null || trailingIcon == null,
         'Cannot provide both trailing and trailingIcon',
       );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Focus(
            child: Builder(
              builder: (context) {
                final hasFocus = Focus.of(context).hasFocus;
                final hasError = validator != null && validator!(controller?.text) != null;

                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: hasError
                          ? AppColors.error
                          : hasFocus
                          ? AppColors.primary500
                          : AppColors.grayLight1,
                    ),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  padding: size.padding.copyWith(
                    left: leading != null || leadingIcon != null ? 12.0 : null,
                    right: trailing != null || trailingIcon != null ? 12.0 : null,
                    top: size == InputFieldSize.large && !enableFloatingLabel ? 12.0 : null,
                    bottom: size == InputFieldSize.large && !enableFloatingLabel ? 12.0 : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leading != null) ...[leading!, const Gap(6.0)],
                      if (leadingIcon != null) ...[
                        GestureDetector(
                          onTap: onTap,
                          child: IconContainer(
                            leadingIcon!,
                            size: 24.0,
                            color: enabled ? AppColors.primary500 : AppColors.grayLight1,
                          ),
                        ),
                        const Gap(6.0),
                      ],
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 6.0),
                            filled: true,
                            fillColor: fillColor,
                            isDense: true,
                            counterText: counterText,
                            floatingLabelStyle: context.appTextTheme.captionMedium13?.copyWith(
                              color: AppColors.textTertiary,
                            ),
                            labelText: size == InputFieldSize.large && enableFloatingLabel
                                ? hintText
                                : null,
                            labelStyle:
                                hintStyle ??
                                context.appTextTheme.bodyRegular14?.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                            hintText: size == InputFieldSize.medium || !enableFloatingLabel
                                ? hintText
                                : null,
                            hintStyle:
                                hintStyle ??
                                context.appTextTheme.bodyRegular14?.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                            errorStyle: errorStyle,
                          ),
                          autofocus: autofocus,
                          controller: controller,
                          cursorColor: AppColors.primary500,
                          cursorHeight: 16,
                          cursorRadius: const Radius.circular(2),
                          enabled: enabled,
                          focusNode: focusNode,
                          initialValue: initialValue,
                          keyboardType: keyboardType,
                          maxLength: maxLength,
                          maxLines: maxLines,
                          obscureText: obscureText,
                          onChanged: onChanged,
                          onFieldSubmitted: onFieldSubmitted,
                          onTap: onTap,
                          readOnly: readOnly,
                          style: context.appTextTheme.bodyRegular14,
                          textCapitalization: textCapitalization,
                          textInputAction: textInputAction,
                          validator: validator,
                        ),
                      ),
                      if (trailing != null) ...[const Gap(8.0), trailing!],
                      if (trailingIcon != null) ...[
                        const Gap(8.0),
                        GestureDetector(
                          onTap: onTap,
                          child: IconContainer(
                            trailingIcon!,
                            size: 24.0,
                            color: enabled ? AppColors.primary500 : AppColors.grayLight1,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
          if (tooltipText != null) ...[
            const Gap(6.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconContainer(Icons.info, color: AppColors.primary500, size: 16.0),
                const Gap(6.0),
                Expanded(
                  child: Text(
                    tooltipText!,
                    style: context.appTextTheme.captionMedium13?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

enum InputFieldSize {
  medium(padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0)),
  large(padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0));

  final EdgeInsets padding;

  const InputFieldSize({required this.padding});
}
