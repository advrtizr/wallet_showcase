import 'package:flutter/material.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';

class OTARecipientItem extends StatelessWidget {
  const OTARecipientItem({
    Key? key,
    this.ota,
  }) : super(key: key);

  final String? ota;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20.0,
          child: Icon(
            AppIcons.user,
            size: 20.0,
            color: onSurface,
          ),
          backgroundColor: context.appColors.surfaceSecondary,
        ),
        const SizedBox(width: 8.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.translate('general/&/recipientCap'), style: AppTextStyles.caption),
            const SizedBox(height: 4.0),
            Text(
              PaymentRequestData.stripOTA(ota) ?? '',
              style: AppTextStyles.body,
            ),
          ],
        ),
      ],
    );
  }
}
