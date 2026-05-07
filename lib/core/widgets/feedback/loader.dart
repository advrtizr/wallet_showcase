import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:justpay/core/theme/app_theme.dart';

class Loader extends StatefulWidget {
  final IconData icon;
  final double iconSize;
  final Color? color;

  const Loader({
    required this.icon,
    required this.iconSize,
    this.color,
    Key? key,
  }) : super(key: key);

  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 1500))
          ..repeat();
  }

  @override
  dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * math.pi,
          child: child,
        );
      },
      child: Icon(
        widget.icon,
        color: widget.color ?? colors.textPrimary,
        size: widget.iconSize,
      ),
    );
  }
}
