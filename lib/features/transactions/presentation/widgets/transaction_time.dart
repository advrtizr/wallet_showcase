import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';

class TransactionTime extends StatelessWidget {
  final String? date;

  const TransactionTime(this.date, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String parsedTime = date != null
        ? DateFormat('dd.MM.yyyy HH:mm').format(DateTime.parse(date!))
        : '';

    return Text(
      parsedTime,
      style: AppTextStyles.caption.copyWith(
        color: context.appColors.textPrimary.withOpacity(0.7),
      ),
    );
  }
}
