import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/layout/icon_with_text_row.dart';

class TransactionDetailsRow extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String text;
  final Color? textColor;

  TransactionDetailsRow({
    required this.iconData,
    required this.title,
    required this.text,
    this.textColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: IconWithTextRow(
        iconData: iconData,
        iconRightPadding: 8,
        title: title,
        titleStyle: AppTextStyles.caption.copyWith(color: colors.textMuted),
        text: text,
        textStyle: AppTextStyles.body
            .copyWith(color: textColor ?? colors.textSecondary),
        titleBottomPadding: 4,
      ),
    );
  }
}
