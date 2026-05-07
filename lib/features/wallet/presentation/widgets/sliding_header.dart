import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/send/domain/usecases/open_send_flow_usecase.dart';
import 'package:justpay/features/wallet/presentation/bloc/wallet_sync_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/features/receive/presentation/presenters/custom_modal_presenter.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/features/receive/presentation/widgets/copy_address.dart';
import 'package:justpay/features/wallet/presentation/widgets/receive_button.dart';
import 'package:justpay/features/wallet/presentation/widgets/resizable_balance_view.dart';

class SlidingHeader extends StatelessWidget {
  final String walletId;
  final ValueListenable<double> offsetNotifier;

  const SlidingHeader({
    required this.walletId,
    required this.offsetNotifier,
    Key? key,
  }) : super(key: key);

  double calculateButtonsOpacity(double offsetValue) {
    // Panel down -> offsetValue = 0 -> opacity = 1.
    // Panel up -> offsetValue = 1 -> opacity = 0.
    // But button should disappear faster then panel reaches 'Up' state,
    // so empirically obtained equation for is 'opacity = (-(offsetValue * 2) + 1)'.
    // As this equation may return values where opacity < 0, ternary operator is used to return 0 for these cases.
    double opacity = -(offsetValue * 2) + 1;
    return opacity > 0 ? opacity : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Up&down movable CopyAddressWidget & Balance
        ValueListenableBuilder(
          valueListenable: offsetNotifier,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CopyAddress(walletId: walletId),
              const SizedBox(height: 32),
              BlocProvider.value(
                value: context.read<WalletSyncBloc>(),
                child: ResizableBalanceView(resizeValueListanable: offsetNotifier),
              ),
            ],
          ),
          builder: (_, value, child) {
            return Transform.translate(
              // (see ValueListenableBuilder.child) CopyAddressWidget.height + SizedBox.height = 78 + 32 = 110
              offset: Offset(0, -110 * offsetNotifier.value),
              child: child,
            );
          },
        ),
        const SizedBox(height: 32),

        // Up&down movable & disappearing Buttons
        ValueListenableBuilder(
          valueListenable: offsetNotifier,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ButtonPrimary(
                  text: AppLocalizations.of(context)!.translate('general/&/sendCap'),
                  icon: AppIcons.arrow_up,
                  onPressed: () async {
                    final destination = locator<OpenSendFlowUseCase>()();
                    if (destination == SendFlowDestination.send) {
                      await locator<AppRouter>().push(
                        SendRoute(walletId: walletId),
                      );
                      return;
                    }

                    await locator<AppRouter>().push(const SendBlockedRoute());
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ReceiveButton(
                  onPressed: () => CustomModalPresenter.showReceiveModal(context, walletId: walletId),
                ),
              ),
            ],
          ),
          builder: (_, value, child) {
            return Transform.translate(
              // 150 -- empirically obtained value
              offset: Offset(0, -150 * offsetNotifier.value),
              child: Opacity(
                opacity: calculateButtonsOpacity(offsetNotifier.value),
                child: child,
              ),
            );
          },
        ),
      ],
    );
  }
}
