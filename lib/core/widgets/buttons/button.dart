import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/feedback/loader.dart';

class Button extends StatefulWidget {
  final String? text;
  final TextStyle textStyle;
  final IconData? icon;
  final double iconSize;
  final double? width;
  final double? height;
  final Color? color;
  final Color? disabledColor;
  final Color? backgroundColor;
  final Color? pressedBackgroundColor;
  final Color? disabledBackgroundColor;
  final double borderWidth;
  final Color? borderColor;
  final bool circle;
  final Function onPressed;
  final bool disabled;
  final bool loading;

  Button({
    this.text,
    this.textStyle = AppTextStyles.button,
    this.icon,
    this.iconSize = 20,
    this.width,
    this.height,
    this.color,
    this.disabledColor,
    this.backgroundColor,
    this.pressedBackgroundColor,
    this.disabledBackgroundColor,
    this.borderWidth = 3,
    this.borderColor,
    required this.onPressed,
    this.disabled = false,
    this.loading = false,
    this.circle = false,
    Key? key,
  }) : super(key: key);

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<Color?>? _backgroundColorAnimation;
  final int _forwardMillis = 0;
  final int _reverseMillis = 300;

  void _syncAnimation(BuildContext context) {
    final colors = context.appColors;
    _backgroundColorAnimation = ColorTween(
      begin: widget.backgroundColor ?? colors.surfaceSecondary,
      end: widget.pressedBackgroundColor ?? colors.background,
    ).animate(CurvedAnimation(parent: _controller!, curve: Curves.easeInOut));
  }

  @override
  initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: _forwardMillis),
      reverseDuration: Duration(milliseconds: _reverseMillis),
    );
    _backgroundColorAnimation = ColorTween(
      begin: widget.backgroundColor ?? Colors.transparent,
      end: widget.pressedBackgroundColor ?? Colors.transparent,
    ).animate(CurvedAnimation(parent: _controller!, curve: Curves.easeInOut));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation(context);
  }

  @override
  void didUpdateWidget(covariant Button oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation(context);
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final foregroundColor = widget.color ?? colors.textPrimary;
    final disabledColor = widget.disabledColor ?? colors.borderPrimary;
    final backgroundColor = widget.backgroundColor ?? colors.surfaceSecondary;
    final pressedBackgroundColor =
        widget.pressedBackgroundColor ?? colors.background;
    final disabledBackgroundColor =
        widget.disabledBackgroundColor ?? colors.background;
    final borderColor = widget.borderColor ?? colors.textPrimary;

    _backgroundColorAnimation ??= ColorTween(
      begin: backgroundColor,
      end: pressedBackgroundColor,
    ).animate(CurvedAnimation(parent: _controller!, curve: Curves.easeInOut));

    // Block taps when disabled & loading
    return AbsorbPointer(
      absorbing: widget.disabled || widget.loading,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (details) {
          _controller?.forward();
        },
        onTapUp: (details) {
          _controller?.reverse();
        },
        onPanStart: (details) {
          if (details.localPosition.distanceSquared > 100.0) {
            _controller?.reverse();
          }
        },
        onTapCancel: () {
          _controller?.reverse();
        },
        onTap: () => widget.onPressed(),
        // AnimatedBuilder to animate transition from backgroundColor to pressedBackgroundColor
        child: AnimatedBuilder(
          animation: _backgroundColorAnimation as Listenable,
          builder: (context, child) {
            // Button decoratiion: background & border
            return Container(
              height: widget.height,
              width: widget.width,
              decoration: BoxDecoration(
                borderRadius: !widget.circle ? BorderRadius.circular(40) : null,
                border: Border.all(
                  color: widget.disabled ? disabledColor : borderColor,
                  width: widget.borderWidth,
                ),
                color: widget.disabled
                    ? disabledBackgroundColor
                    : _backgroundColorAnimation!.value,
                shape: widget.circle ? BoxShape.circle : BoxShape.rectangle,
              ),
              child: child,
            );
          },
          // Button body: text & icon. Body is in AnimatedBuilder.child, cause it doesn't get changed during backgroundColor animation.
          // Body changes to Loader, if loading is true & button is not disabled
          child: widget.loading && !widget.disabled
              ? Loader(
                  icon: AppIcons.queue,
                  color: foregroundColor,
                  iconSize: 20,
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    widget.text != null
                        ? Padding(
                            padding: widget.icon != null
                                ? const EdgeInsets.only(right: 8)
                                : EdgeInsets.zero,
                            child: Text(
                              widget.text!,
                              textAlign: TextAlign.center,
                              style: widget.textStyle.copyWith(
                                  color: widget.disabled
                                      ? disabledColor
                                      : foregroundColor),
                            ),
                          )
                        : const SizedBox(),
                    widget.icon != null
                        ? Icon(
                            widget.icon,
                            color: widget.disabled
                                ? disabledColor
                                : foregroundColor,
                            size: widget.iconSize,
                          )
                        : const SizedBox(),
                  ],
                ),
        ),
      ),
    );
  }
}

class ButtonPrimary extends StatelessWidget {
  final String? text;
  final TextStyle textStyle;
  final IconData? icon;
  final double? width;
  final double iconSize;
  final Function onPressed;
  final bool disabled;
  final bool loading;

  const ButtonPrimary({
    required this.text,
    this.textStyle = AppTextStyles.button,
    this.icon,
    this.width,
    this.iconSize = 20,
    required this.onPressed,
    this.disabled = false,
    this.loading = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Button(
      text: text,
      textStyle: textStyle,
      icon: icon,
      width: width,
      iconSize: iconSize,
      onPressed: onPressed,
      disabled: disabled,
      loading: loading,
      key: key,
      height: kButtonStandartHeight,
      color: colors.accent,
      disabledColor: colors.accentHover,
      backgroundColor: colors.accentSurface,
      pressedBackgroundColor: colors.background,
      disabledBackgroundColor: colors.background,
      borderWidth: 3,
      borderColor: colors.accent,
      circle: false,
    );
  }
}

class ButtonPrimaryInverted extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final IconData? icon;
  final double iconSize;
  final double? width;
  final double? height;
  final Function onPressed;
  final bool disabled;
  final bool loading;

  const ButtonPrimaryInverted({
    required this.text,
    this.textStyle = AppTextStyles.button,
    this.icon,
    this.iconSize = 20,
    this.width,
    this.height,
    required this.onPressed,
    this.disabled = false,
    this.loading = false,
    Key? key,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Button(
      text: text,
      textStyle: textStyle,
      icon: icon,
      iconSize: iconSize,
      width: width,
      height: height ?? kButtonStandartHeight,
      onPressed: onPressed,
      disabled: disabled,
      loading: loading,
      key: key,
      color: colors.accent,
      disabledColor: colors.accentHover,
      backgroundColor: colors.background,
      pressedBackgroundColor: colors.accentSurface,
      disabledBackgroundColor: colors.surfaceSecondary,
      borderWidth: 3,
      borderColor: colors.accentHover,
      circle: false,
    );
  }
}

class ButtonCircle extends StatelessWidget {
  final String? text;
  final TextStyle textStyle;
  final IconData? icon;
  final double iconSize;
  final double width;
  final Color? color;
  final Color? disabledColor;
  final Color? backgroundColor;
  final Color? pressedBackgroundColor;
  final Color? disabledBackgroundColor;
  final double borderWidth;
  final Color? borderColor;
  final Function onPressed;
  final bool disabled;
  final bool loading;

  const ButtonCircle({
    this.text,
    this.textStyle = AppTextStyles.button,
    this.icon,
    this.iconSize = 20,
    this.width = kButtonStandartHeight,
    this.color,
    this.disabledColor,
    this.backgroundColor,
    this.pressedBackgroundColor,
    this.disabledBackgroundColor,
    this.borderWidth = 3,
    this.borderColor,
    required this.onPressed,
    this.disabled = false,
    this.loading = false,
    Key? key,
  });

  @override
  Widget build(BuildContext context) {
    return Button(
      text: text,
      textStyle: textStyle,
      icon: icon,
      iconSize: iconSize,
      width: width,
      color: color,
      disabledColor: disabledColor,
      backgroundColor: backgroundColor,
      pressedBackgroundColor: pressedBackgroundColor,
      disabledBackgroundColor: disabledBackgroundColor,
      borderWidth: borderWidth,
      borderColor: borderColor,
      onPressed: onPressed,
      disabled: disabled,
      loading: loading,
      key: key,
      // predefined params
      height: width,
      circle: true,
    );
  }
}
