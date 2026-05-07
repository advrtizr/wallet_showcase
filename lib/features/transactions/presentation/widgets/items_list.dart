import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'package:justpay/app/settings/app_settings_service.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/transactions/presentation/widgets/item_text.dart';

enum ListState { loading, loaded, empty }

typedef Widget SkeletonBuilder(BuildContext context, int index);
typedef Widget ItemBuilder(BuildContext context, TransactionHistoryDetails item);

class ItemsList extends StatelessWidget {
  final String? title;
  final ListState state;
  final SkeletonBuilder skeletonBuilder;
  final ItemBuilder itemBuilder;
  final List<TransactionHistoryDetails> items;
  final ScrollPhysics? scrollPhysics;

  final int itemCount;
  final Function? onBtnPressed;
  final IconData? btnIcon;
  final Widget? button;
  final ScrollController? scrollController;

  ItemsList({
    this.title,
    this.scrollPhysics,
    required this.items,
    required this.skeletonBuilder,
    required this.itemBuilder,
    required this.itemCount,
    this.button,
    this.state = ListState.loading,
    this.onBtnPressed,
    this.btnIcon,
    this.scrollController,
  });

  final _itemSeparator = Divider(
    height: 20.0,
    indent: 6,
  );

  /// Will be showed on loading state.
  Widget _inflateWithSkeleton() {
    return ListView.separated(
      key: ValueKey(2),
      padding: const EdgeInsets.only(top: 50.0),
      physics: scrollPhysics,
      controller: scrollController,
      separatorBuilder: (_, __) => _itemSeparator,
      itemBuilder: skeletonBuilder,
      itemCount: 10,
    );
  }

  /// Displays the data when it's loaded.
  Widget _inflateWithData(context) {
    return GroupedListView<TransactionHistoryDetails, DateTime>(
      key: ValueKey(3),
      physics: scrollPhysics,
      controller: scrollController,
      elements: items,
      groupBy: (item) {
        return DateTime(DateTime.parse(item.date).year,
            DateTime.parse(item.date).month, DateTime.parse(item.date).day);
      },
      groupSeparatorBuilder: (DateTime date) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: kVerticalPadding),
          child: Text(
            _formatDate(context, date),
            textAlign: TextAlign.center,
            style: AppTextStyles.caption,
          ),
        );
      },
      groupComparator: (item1, item2) => item1.compareTo(item2),
      itemBuilder: itemBuilder,
      itemComparator: (item1, item2) => DateTime.parse(item1.date)
          .compareTo(DateTime.parse(item2.date)), // optional
      order: GroupedListOrder.DESC, // option
    );
  }

  String _formatDate(context, DateTime date) {
    DateTime today = DateTime.now();
    DateTime yesterday = today.subtract(Duration(days: 1));

    DateFormat dateFormat =
        DateFormat('dd MMMM', locator<AppSettingsService>().getValue('locale'));

    String formattedToday =
        dateFormat.format(DateTime.parse(today.toIso8601String()));
    String formattedYesterday =
        dateFormat.format(DateTime.parse(yesterday.toIso8601String()));
    String formattedDate =
        dateFormat.format(DateTime.parse(date.toIso8601String()));

    if (formattedDate == formattedToday)
      return AppLocalizations.of(context)!.translate('items_list/&/today');
    if (formattedDate == formattedYesterday)
      return AppLocalizations.of(context)!.translate('items_list/&/yesterday');
    return formattedDate;
  }

  Widget _inflateWithStub(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.35,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RotatedBox(
              quarterTurns: 1,
              child: Icon(AppIcons.logout,
                  color: context.appColors.borderPrimary, size: 58.0)),
          const SizedBox(height: 10.0),
          ItemText(
            content:
                AppLocalizations.of(context)!.translate('items_list/&/stub'),
            size: TextSize.medium,
            color: context.appColors.textPrimary,
            lineHeight: 1.3,
            maxLines: 5,
            align: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _resolveTransactionsList(BuildContext context) {
    switch (state) {
      case ListState.loading:
        return _inflateWithSkeleton();
      case ListState.empty:
        return _inflateWithStub(context);
      case ListState.loaded:
        return _inflateWithData(context);
      default:
        return const SizedBox(key: ValueKey(1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _resolveTransactionsList(context),
    );
  }
}
