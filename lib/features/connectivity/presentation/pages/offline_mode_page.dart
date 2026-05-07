import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:justpay/features/connectivity/presentation/bloc/connectivity_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/app/router/app_router.dart';

@RoutePage()
class OfflineModePage extends StatefulWidget {
  const OfflineModePage({Key? key}) : super(key: key);

  @override
  State<OfflineModePage> createState() => _OfflineModePageState();
}

class _OfflineModePageState extends State<OfflineModePage> {
  bool canPop = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => canPop,
      child: BlocListener<ConnectivityBloc, ConnectivityState>(
        listener: (context, state) {
          if (state is ConnectivityOk) {
            canPop = true;
            locator<AppRouter>().pop();
          }
        },
        child: Scaffold(
          backgroundColor: context.appColors.background,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalPadding, vertical: kVerticalPadding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 80.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                            AppLocalizations.of(context)!
                                .translate('offline_mode_page/&/title'),
                            style: AppTextStyles.headline2),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(context)!
                              .translate('offline_mode_page/&/subtitle'),
                          style: AppTextStyles.body
                              .copyWith(color: context.appColors.textMuted),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: FittedBox(
                      alignment: Alignment.center,
                      fit: BoxFit.contain,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: 1, minWidth: 1),
                        child: SvgPicture.asset('images/offline.svg'),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      const SizedBox(height: 56.0),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40.0),
                        child: ButtonPrimary(
                          text: AppLocalizations.of(context)!
                              .translate('general/&/tryAgainCap'),
                          icon: AppIcons.refresh,
                          onPressed: () =>
                              BlocProvider.of<ConnectivityBloc>(context)
                                  .add(ConnectivityCheck()),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
