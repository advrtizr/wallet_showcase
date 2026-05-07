import 'package:flutter/material.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';

class ReceiveButton extends StatelessWidget {
  final Function onPressed;
  final bool disabled;
  final bool loading;

  const ReceiveButton({
    required this.onPressed,
    this.disabled = false,
    this.loading = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Button(
      text: AppLocalizations.of(context)!.translate('general/&/receiveCap'),
      icon: AppIcons.arrow_down,
      iconSize: 20,
      height: 52,
      color: colors.success,
      disabledColor: colors.successHover,
      backgroundColor: colors.successSurface,
      borderColor: colors.success,
      onPressed: onPressed,
      disabled: disabled,
      loading: loading,
    );
  }
}
