import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/layout/page_wrapper.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_details.dart';

@RoutePage()
class TransactionDetailsPage extends StatefulWidget {
  const TransactionDetailsPage({Key? key, required this.transactionData})
      : super(key: key);

  final TransactionHistoryDetails transactionData;

  @override
  State<TransactionDetailsPage> createState() => _TransactionDetailsPageState();
}

class _TransactionDetailsPageState extends State<TransactionDetailsPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWrapper(
      title: Padding(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        child: Text(
            AppLocalizations.of(context)!
                .translate('transaction_details_page/&/title'),
            style: AppTextStyles.headline2),
      ),
      body: Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: TransactionDetails(widget.transactionData),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: kHorizontalPadding),
              child: ButtonPrimary(
                text: AppLocalizations.of(context)!
                    .translate('general/&/closeCap'),
                onPressed: () => locator<AppRouter>().pop(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
