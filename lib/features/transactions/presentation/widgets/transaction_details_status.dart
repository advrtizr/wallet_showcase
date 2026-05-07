import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/layout/icon_with_text_row.dart';

class TransactionDetailsStatus extends StatelessWidget {
  final IconData iconData;
  final String text;
  final String? description;
  final Color? descriptionColor;

  TransactionDetailsStatus({
    required this.iconData,
    required this.text,
    this.description,
    this.descriptionColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: description != null ? 18.0 : 0),
            child: IconWithTextRow(
              iconData: iconData,
              iconRightPadding: 8,
              title: AppLocalizations.of(context)!
                  .translate('general/&/statusCap'),
              titleStyle: AppTextStyles.caption
                  .copyWith(color: context.appColors.textMuted),
              text: text,
              textStyle: AppTextStyles.body,
              titleBottomPadding: 4,
            ),
          ),
          description != null
              ? Text(description!,
                  style: AppTextStyles.body.copyWith(color: descriptionColor))
              : SizedBox(),
        ],
      ),
    );
  }
}
