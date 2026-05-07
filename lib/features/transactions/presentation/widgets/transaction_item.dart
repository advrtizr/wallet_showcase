import 'package:flutter/material.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/transactions/presentation/mappers/transaction_ui_service.dart';
import 'package:justpay/features/transactions/presentation/models/transaction_ui_dto.dart';
import 'package:justpay/core/widgets/layout/icon_with_text_row.dart';
import 'package:justpay/app/router/app_router.dart';

class TransactionItem extends StatelessWidget {
  final TransactionHistoryDetails transactionView;

  const TransactionItem(this.transactionView, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TransactionUIDto transactionUIData =
        TransactionUIService.getTransactionUIData(context, transactionView);

    return GestureDetector(
      onTap: () => locator<AppRouter>()
          .push(TransactionDetailsRoute(transactionData: transactionView)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: kVerticalPadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: IconWithTextRow(
                iconData: transactionUIData.icon,
                iconRightPadding: 12,
                title: transactionUIData.title,
                titleStyle: AppTextStyles.body,
                text: transactionUIData.destination != null
                    ? transactionUIData.destination!
                    : null,
                textStyle: AppTextStyles.caption
                    .copyWith(color: context.appColors.borderPrimary),
                titleBottomPadding: 2,
              ),
            ),
            if (transactionView.type == TransactionType.send ||
                transactionView.type == TransactionType.receive)
              Text('${transactionUIData.amountSign} ${transactionView.amount}',
                  style: transactionUIData.amountTextStyle
                      ?.copyWith(color: transactionUIData.color))
          ],
        ),
      ),
    );
  }
}
