import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_text_styles.dart';

class TransactionAmount extends StatelessWidget {
  final String amount;
  final String? sign;
  final Color? color;

  const TransactionAmount({
    required this.amount,
    required this.sign,
    required this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      '$sign $amount',
      style: AppTextStyles.headline1.copyWith(color: color),
    );
  }
}
