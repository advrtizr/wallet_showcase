import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:justpay/features/connectivity/presentation/bloc/connectivity_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/buttons/button_text.dart';
import 'package:justpay/core/widgets/display/circle_icon_container.dart';
import 'package:justpay/features/receive/presentation/presenters/custom_modal_presenter.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/core/widgets/layout/page_wrapper.dart';
import 'package:justpay/app/router/app_router.dart';

@RoutePage()
class FlightModePage extends StatefulWidget {
  const FlightModePage({Key? key}) : super(key: key);

  @override
  State<FlightModePage> createState() => _FlightModePageState();
}

class _FlightModePageState extends State<FlightModePage> {
  bool canPop = false;

  Future<bool> _onWillPop() async {
    if (!canPop) {
      CustomModalPresenter.showExitCreation(
        context,
        onOk: () {
          locator<AppRouter>()
              .popUntil((route) => route.settings.name == GreetingsRoute.name);
          canPop = true;
        },
        onCancel: () => locator<AppRouter>().pop(),
      );
    }
    return canPop;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: BlocListener<ConnectivityBloc, ConnectivityState>(
        listener: (context, state) {
          if (state is ConnectivityLost) {
            canPop = true;
            locator<AppRouter>().pop();
          }
          if (state is ConnectivityOk) {
            sendNotification(
              context,
              type: NotificationType.error,
              bloc: BlocProvider.of<InAppNotificationBloc>(context),
              text: AppLocalizations.of(context)!
                  .translate('errors/&/error_flight_mode'),
            );
          }
        },
        child: PageWrapper(
          header: const SizedBox(),
          body: Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleIconContainer(
                          iconData: AppIcons.warning,
                          iconColor: context.appColors.accent,
                          containerSize: 56,
                          iconSize: 28),
                      const SizedBox(height: 32),
                      Text(
                          AppLocalizations.of(context)!
                              .translate('flight_mode_page/&/title'),
                          style: AppTextStyles.headline2,
                          textAlign: TextAlign.center),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context)!
                            .translate('flight_mode_page/&/subtitle'),
                        style: AppTextStyles.body
                            .copyWith(color: context.appColors.textMuted),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                BlocBuilder<ConnectivityBloc, ConnectivityState>(
                  bloc: BlocProvider.of<ConnectivityBloc>(context),
                  builder: (context, state) => ButtonPrimary(
                    width: MediaQuery.of(context).size.width,
                    loading: state is ConnectivityChecking,
                    text: AppLocalizations.of(context)!
                        .translate('general/&/doneCap'),
                    onPressed: () => BlocProvider.of<ConnectivityBloc>(context)
                        .add(ConnectivityCheck(useDelay: true)),
                  ),
                ),
                const SizedBox(height: 16),
                ButtonText(
                    text: AppLocalizations.of(context)!
                        .translate('general/&/cancelCap'),
                    color: context.appColors.accent,
                    onPressed: () {
                      locator<AppRouter>().pop();
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
