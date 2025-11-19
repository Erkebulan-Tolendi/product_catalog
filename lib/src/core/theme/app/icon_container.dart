import 'package:flutter/material.dart';

class IconContainer extends StatelessWidget {
  const IconContainer(
    this.iconData, {
    super.key,
    this.icon,
    this.size,
    this.color,
    this.padding = EdgeInsets.zero,
  });
  final IconData iconData;
  final Icon? icon;
  final double? size;
  final Color? color;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: padding, child: icon ?? Icon(iconData, size: size, color: color));
  }
}
