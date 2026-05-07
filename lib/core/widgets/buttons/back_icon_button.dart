import 'package:flutter/material.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button_icon.dart';
import 'package:justpay/app/router/app_router.dart';

class BackIconButton extends StatelessWidget {
  final Function? onPressed;

  const BackIconButton({Key? key, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ButtonIcon(
      icon: AppIcons.arrow_left,
      iconSize: 28,
      tapPadding: const EdgeInsets.all(16),
      color: context.appColors.textMuted,
      onPressed: onPressed == null
          ? () => locator<AppRouter>().pop()
          : () => onPressed!(),
    );
  }
}
