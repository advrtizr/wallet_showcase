import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/wallet/presentation/bloc/wallet_sync_bloc.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';

class ResizableBalanceView extends StatelessWidget {
  final ValueListenable resizeValueListanable;

  const ResizableBalanceView({
    required this.resizeValueListanable,
    Key? key,
  }) : super(key: key);

  double calculateAmountScale(double offset) {
    return (-0.5 * offset + 1);
  }

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.fitWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
              AppLocalizations.of(context)!
                  .translate('resizable_balance_view/&/title'),
              style: AppTextStyles.caption),
          const SizedBox(height: 10.0),
          // Amount
          ValueListenableBuilder(
            valueListenable: resizeValueListanable,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Icon(AppIcons.tagion,
                    size: 1.0 * AppTextStyles.headline1.fontSize!,
                    color: context.appColors.textPrimary),
                const SizedBox(width: 4.0),
                BlocBuilder<WalletSyncBloc, WalletSyncState>(
                  bloc: BlocProvider.of<WalletSyncBloc>(context),
                  builder: (context, state) {
                    Widget amountWidget = Text(
                      key: ValueKey(1),
                      '',
                      style: AppTextStyles.headline1,
                    );
                    if (state.wallet != null) {
                      amountWidget = Text(
                        key: ValueKey(2),
                        state.wallet!.amountTotal.toString(),
                        style: AppTextStyles.headline1,
                      );
                    }

                    return AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      child: amountWidget,
                    );
                  },
                ),
              ],
            ),
            builder: (context, value, child) {
              return Transform.scale(
                alignment: AlignmentDirectional.topStart,
                scale: calculateAmountScale(resizeValueListanable.value),
                child: child,
              );
            },
          ),
        ],
      ),
    );
  }
}
