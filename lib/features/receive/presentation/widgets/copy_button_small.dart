import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';

class CopyButtonSmall extends StatelessWidget {
  final Function onPressed;

  const CopyButtonSmall({required this.onPressed, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Button(
      text: AppLocalizations.of(context)!.translate('general/&/copyCap'),
      textStyle: AppTextStyles.smallButton,
      backgroundColor: context.appColors.backgroundElevated,
      onPressed: () => onPressed(),
      height: 32,
      width: 104,
      borderWidth: 2,
    );
  }
}
