import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/custom_material_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// A customizable search field widget.
///
/// This widget provides a styled `TextFormField` with customizable borders,
/// padding, and behavior. It includes a prefix search icon by default,
/// and a suffix button to clear the field when text is entered.
class SearchField extends StatelessWidget {
  /// Creates a [SearchField] widget.
  const SearchField({
    super.key,
    required this.controller,
    this.height = 48,
    this.onTap,
    this.onChanged,
    this.hintText,
    this.onEditingComplete,
    this.contentPadding,
    this.fillColor = AppColors.white,
    this.autofocus = false,
    this.readOnly = false,
    this.suffixIcon,
    this.suffixIconConstraints,
    this.suffix,
    this.focusNode,
    this.type = SearchFieldType.primary,
    this.onClear,
  });

  /// Height of the search field widget.
  final double height;

  /// Controller for managing the text input value.
  final TextEditingController controller;

  /// Callback triggered when the field is tapped.
  final VoidCallback? onTap;

  /// Called when the user initiates a change to the TextField's
  /// value: when they have inserted or deleted text or reset the form.
  final void Function(String)? onChanged;

  /// Callback triggered when editing is complete.
  final VoidCallback? onEditingComplete;

  /// Placeholder text displayed when the field is empty.
  final String? hintText;

  /// Padding around the text content inside the field.
  final EdgeInsetsGeometry? contentPadding;

  /// Background color of the input field.
  final Color fillColor;

  /// Autofocusing when search field has rendered.
  final bool autofocus;

  /// Reading only without entering text.
  final bool readOnly;

  /// Suffix Icon
  final Widget? suffixIcon;

  /// Suffix Widget
  final Widget? suffix;

  /// Suffix Constarints
  final BoxConstraints? suffixIconConstraints;

  /// FocusNode responsible for keyboard focus
  final FocusNode? focusNode;

  /// SearchFieldType type
  final SearchFieldType type;

  /// Called when on tap 'Clear' button
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(type.borderRadius),
      ),
      height: height,
      child: Center(
        child: TextFormField(
          controller: controller,
          style: context.appTextTheme.bodyMedium16?.copyWith(color: AppColors.textPrimary),
          onTap: onTap,
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
          cursorColor: AppColors.primary500,
          cursorHeight: 24,
          autofocus: autofocus,
          readOnly: readOnly,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
            suffixIconConstraints: suffixIconConstraints,
            hintStyle: context.appTextTheme.bodyMedium16?.copyWith(color: AppColors.textTertiary),
            fillColor: fillColor,
            errorBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            border: InputBorder.none,
            isDense: true,
            prefixIcon: Padding(
              padding: type.prefixPadding,
              child: const Icon(Icons.search, color: AppColors.grayMedium2, size: 20),
            ),
            prefixIconConstraints: BoxConstraints(maxWidth: type.prefixMaxWidth, maxHeight: 24.0),
            suffix:
                suffix ??
                ListenableBuilder(
                  listenable: controller,
                  builder: (context, c) {
                    if (controller.text.isEmpty) {
                      return const SizedBox();
                    }

                    return SizedBox(
                      height: 24,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: CustomMaterialButton(
                          borderRadiusGeometry: BorderRadius.zero,
                          onTap: () {
                            onClear?.call();
                            controller.clear();
                          },
                          child: Text(
                            context.localized.clear,
                            style: context.appTextTheme.captionRegular13?.copyWith(
                              color: AppColors.primary500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
          ),
        ),
      ),
    );
  }

  UnderlineInputBorder getDefaultBorder(double radius) {
    return UnderlineInputBorder(
      borderSide: const BorderSide(color: AppColors.grayLight3),
      borderRadius: BorderRadius.circular(radius),
    );
  }
}

enum SearchFieldType {
  /// prefixPadding: EdgeInsets.fromLTRB(0, 2, 8, 2), prefixMaxWidth: 28.0, borderRadius: 0.0,
  primary(prefixPadding: EdgeInsets.fromLTRB(0, 2, 8, 2), prefixMaxWidth: 28.0, borderRadius: 0.0),

  /// prefixPadding: EdgeInsets.fromLTRB(14, 2, 8, 2), prefixMaxWidth: 42.0, borderRadius: 32.0,
  secondary(
    prefixPadding: EdgeInsets.fromLTRB(14, 2, 8, 2),
    prefixMaxWidth: 42.0,
    borderRadius: 32.0,
  );

  final EdgeInsetsGeometry prefixPadding;
  final double prefixMaxWidth;
  final double borderRadius;

  const SearchFieldType({
    required this.prefixPadding,
    required this.prefixMaxWidth,
    required this.borderRadius,
  });
}
