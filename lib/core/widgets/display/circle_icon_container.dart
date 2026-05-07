import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_theme.dart';

/// Circle container with icon in the middle
class CircleIconContainer extends StatelessWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  final IconData iconData;
  final double? iconSize;
  final double? containerSize;
  final EdgeInsets? padding;

  const CircleIconContainer({
    required this.iconData,
    this.backgroundColor,
    this.iconColor,
    this.iconSize = 20,
    this.containerSize = 40,
    this.padding = const EdgeInsets.all(10.0),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      height: containerSize,
      width: containerSize,
      padding: padding,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? colors.surfaceSecondary,
      ),
      child: Icon(
        iconData,
        size: iconSize,
        color: iconColor ?? colors.textPrimary,
      ),
    );
  }
}
