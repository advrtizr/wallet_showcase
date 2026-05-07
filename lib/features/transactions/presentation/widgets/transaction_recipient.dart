import 'package:flutter/material.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details_row.dart';

class TransactionRecipient extends StatelessWidget {
  final String? destination;

  TransactionRecipient(this.destination, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TransactionDetailsRow(
      iconData: AppIcons.user,
      title: AppLocalizations.of(context)!.translate('general/&/recipient'),
      text: destination ?? '—',
    );
  }
}
