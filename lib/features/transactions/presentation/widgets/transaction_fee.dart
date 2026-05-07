import 'package:flutter/material.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details_row.dart';

class TransactionFee extends StatelessWidget {
  final String fee;
  final TransactionType type;

  const TransactionFee(this.fee, this.type, {Key? key}) : super(key: key);

  String _removeMinus(String fee) {
    bool isNegative = double.parse(fee).isNegative;

    return isNegative ? fee.substring(1) : fee;
  }

  @override
  Widget build(BuildContext context) {
    return TransactionDetailsRow(
      iconData: AppIcons.fee,
      title: AppLocalizations.of(context)!.translate('general/&/feeCap'),
      text: '${type == TransactionType.send ? _removeMinus(fee) : '—'}',
      textColor:
          double.parse(fee).isNegative ? context.appColors.success : null,
    );
  }
}
