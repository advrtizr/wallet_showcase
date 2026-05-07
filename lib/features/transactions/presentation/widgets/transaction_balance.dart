import 'package:flutter/material.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details_row.dart';

class TransactionBalance extends StatelessWidget {
  final String balance;
  const TransactionBalance(this.balance, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TransactionDetailsRow(
      iconData: AppIcons.tagion,
      title: AppLocalizations.of(context)!.translate('general/&/balanceCap'),
      text: '$balance',
    );
  }
}
