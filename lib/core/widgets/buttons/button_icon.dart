import 'package:expand_tap_area/expand_tap_area.dart';
import 'package:flutter/material.dart';

class ButtonIcon extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final double iconSize;
  final EdgeInsets? tapPadding;
  final Function onPressed;
  final bool disabled;

  ButtonIcon({
    required this.icon,
    this.color,
    this.iconSize = 20,
    required this.onPressed,
    this.disabled = false,
    this.tapPadding,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandTapWidget(
      tapPadding: tapPadding ?? EdgeInsets.zero,
      child: Icon(
        icon,
        color: color,
        size: iconSize,
      ),
      onTap: () => onPressed(),
    );
  }
}
