import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/features/transactions/presentation/bloc/tx_history_bloc.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/display/squircle_container.dart';
import 'package:justpay/features/transactions/presentation/widgets/items_list.dart';
import 'package:justpay/features/transactions/presentation/widgets/transaction_item.dart';

class HistoryView extends StatefulWidget {
  HistoryView({
    required this.walletId,
    this.scrollController,
    this.height = 0.0,
    this.scrollPhysics,
  });

  final String walletId;
  final ScrollController? scrollController;
  final double height;
  final ScrollPhysics? scrollPhysics;

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  late final TXHistoryBloc _txHistoryBloc;

  @override
  void initState() {
    super.initState();
    _txHistoryBloc = TXHistoryBloc(locator<LoadTransactionHistoryUseCase>());
    _txHistoryBloc.add(TXHistoryLoad(0, 0));
  }

  @override
  void dispose() {
    _txHistoryBloc.close();
    super.dispose();
  }

  Widget _buildSkeleton() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10.0),
                  height: 40.0,
                  width: 40.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.appColors.borderSecondary,
                  ),
                ),
                const SizedBox(width: 12.0),
                SquircleContainer(
                  height: 20.0,
                  width: 80.0,
                  color: context.appColors.borderSecondary,
                ),
              ],
            ),
            SquircleContainer(
              height: 20.0,
              width: 80.0,
              color: context.appColors.borderSecondary,
            ),
          ],
        ),
      ],
    );
  }

  /// Transactions list widget.
  Widget _buildTransactions(BuildContext context) {
    return BlocBuilder<TXHistoryBloc, TXHistoryState>(
      bloc: _txHistoryBloc,
      buildWhen: (previous, current) {
        if (previous is TXHistoryLoaded && current is TXHistoryLoading) {
          return false;
        }
        return true;
      },
      builder: (context, state) {
        ListState listState = ListState.loading;
        List<TransactionHistoryDetails> transactions = [];
        if (state is TXHistoryLoading) {
          listState = ListState.loading;
        }
        if (state is TXHistoryNotLoaded) {
          listState = ListState.empty;
        }
        if (state is TXHistoryLoaded) {
          listState = ListState.loaded;
          state.transactions.forEach((transaction) {
            transactions.add(transaction);
          });
        }

        return ItemsList(
          scrollPhysics: widget.scrollPhysics,
          items: transactions,
          scrollController: widget.scrollController,
          itemCount: transactions.length,
          state: listState,
          itemBuilder: (_, item) => TransactionItem(item),
          skeletonBuilder: (_, index) => _buildSkeleton(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20, bottom: kVerticalPadding),
          child: Text(
            AppLocalizations.of(context)!.translate('history_view/&/title'),
            style: AppTextStyles.headline3,
          ),
        ),
        Flexible(child: _buildTransactions(context))
      ],
    );
  }
}
