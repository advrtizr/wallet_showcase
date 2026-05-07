import 'package:flutter/material.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/receive/constants/constants.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/transactions/presentation/mappers/transaction_ui_service.dart';
import 'package:justpay/features/transactions/presentation/models/transaction_ui_dto.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_amount.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_balance.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details_divider.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details_status.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_fee.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_recipient.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_time.dart';

class TransactionDetails extends StatelessWidget {
  final TransactionHistoryDetails transactionView;

  TransactionDetails(this.transactionView, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TransactionUIDto transactionUIData =
        TransactionUIService.getTransactionUIData(context, transactionView);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0),
      decoration: BoxDecoration(
        border: Border.all(color: context.appColors.borderSecondary),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: TransactionTime(transactionView.date),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: TransactionAmount(
              amount: transactionView.amount,
              sign: transactionUIData.amountSign,
              color: transactionUIData.color,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 18.0),
            child: TransactionRecipient(PaymentRequestData.stripOTA(
                transactionView.metaData[tagionInvoiceKey])),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 18.0),
            child: TransactionBalance(transactionView.balance),
          ),
          if (transactionView.type == TransactionType.send)
            Padding(
              padding: const EdgeInsets.only(bottom: 18.0),
              child: TransactionFee(transactionView.fee, transactionView.type),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 22),
            child: TransactionsDetailsDivider(),
          ),
          TransactionDetailsStatus(
            iconData: transactionUIData.icon,
            text: transactionUIData.title,
            description: transactionView.description != ''
                ? transactionView.description
                : null,
            descriptionColor: transactionUIData.color,
          ),
        ],
      ),
    );
  }
}
