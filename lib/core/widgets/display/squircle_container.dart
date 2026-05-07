import 'package:flutter/material.dart';
import 'package:justpay/core/widgets/borders/smooth_corners_border.dart';

/// Wraps default container. Provides iOS like corner smoothing.
class SquircleContainer extends StatelessWidget {
  final Key? key;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Clip clipBehavior;
  final double? width;
  final double? height;
  final AlignmentGeometry? alignment;
  final BoxConstraints? constraints;
  final Decoration? decoration;
  final Decoration? foregroundDecoration;
  final Matrix4? transform;

  SquircleContainer({
    this.key,
    this.color,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.child,
    this.padding,
    this.margin,
    this.clipBehavior = Clip.none,
    this.width,
    this.height,
    this.alignment,
    this.constraints,
    this.decoration,
    this.foregroundDecoration,
    this.transform,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      clipBehavior: Clip.antiAlias,
      shape: SmoothCornersBorder(
        radius: borderRadius as BorderRadius?,
      ),
      child: Container(
        key: key,
        padding: padding,
        margin: margin,
        clipBehavior: clipBehavior,
        width: width,
        height: height,
        alignment: alignment,
        constraints: constraints,
        foregroundDecoration: foregroundDecoration,
        transform: transform,
        decoration: decoration,
        child: child,
      ),
    );
  }
}
