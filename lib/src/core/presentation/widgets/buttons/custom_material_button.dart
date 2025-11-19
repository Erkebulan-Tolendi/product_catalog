import 'package:flutter/material.dart';

/// {@template custom_material_button}
/// A customizable Material button with an InkWell effect.
///
/// This widget is a combination of [Material] and [InkWell] to provide a button
/// with a material ripple effect and rounded corners. You can pass any widget as
/// a child, and it supports custom color, border radius, padding, and tap behavior.
/// {@endtemplate}
class CustomMaterialButton extends StatelessWidget {
  /// {@macro custom_material_button}
  const CustomMaterialButton({
    required this.child,
    super.key,
    this.materialColor = Colors.transparent,
    this.borderRadiusGeometry = const BorderRadius.all(Radius.circular(16)),
    this.onTap,
    this.padding = EdgeInsets.zero,
  });

  /// The background color of the material.
  final Color materialColor;

  /// The border radius of the button.
  final BorderRadius? borderRadiusGeometry;

  /// The callback function to be executed when the button is tapped.
  final VoidCallback? onTap;

  /// The widget to display inside the button.
  final Widget child;

  /// The padding around the child widget.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Material(
    color: materialColor,
    borderRadius: borderRadiusGeometry,
    child: InkWell(
      borderRadius: borderRadiusGeometry,
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}
