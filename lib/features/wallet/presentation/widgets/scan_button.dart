import 'package:flutter/material.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_theme.dart';

class ScanButton extends StatelessWidget {
  final Function onPressed;
  final bool disabled;

  const ScanButton({
    required this.onPressed,
    this.disabled = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return ButtonCircle(
      icon: AppIcons.qr,
      iconSize: 24,
      color: colors.success,
      disabledColor: colors.successHover,
      backgroundColor: colors.successSurface,
      borderColor: colors.success,
      onPressed: onPressed,
      disabled: disabled,
    );
  }
}
