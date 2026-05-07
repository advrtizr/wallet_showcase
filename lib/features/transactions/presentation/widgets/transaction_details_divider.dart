import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_theme.dart';

class TransactionsDetailsDivider extends StatelessWidget {
  const TransactionsDetailsDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom:
              BorderSide(width: 1.0, color: context.appColors.borderSecondary),
        ),
      ),
    );
  }
}
