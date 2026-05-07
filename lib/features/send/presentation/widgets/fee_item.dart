import 'package:flutter/material.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';

class FeeItem extends StatelessWidget {
  const FeeItem({
    Key? key,
    required this.isNegative,
    required this.value,
  }) : super(key: key);

  final bool isNegative;
  final String value;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20.0,
          child: Icon(
            AppIcons.fee,
            size: 20.0,
            color: onSurface,
          ),
          backgroundColor: context.appColors.surfaceSecondary,
        ),
        const SizedBox(width: 8.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.translate('general/&/feeCap'),
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 4.0),
            Text(value,
                style: AppTextStyles.body.copyWith(
                  color: isNegative ? context.appColors.success : onSurface,
                )),
          ],
        ),
      ],
    );
  }
}
