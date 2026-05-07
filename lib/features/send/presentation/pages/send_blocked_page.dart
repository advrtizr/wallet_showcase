import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/buttons/back_icon_button.dart';
import 'package:justpay/core/widgets/display/circle_icon_container.dart';
import 'package:justpay/core/widgets/navigation/top_bar.dart';
import 'package:justpay/app/di/service_locator.dart';

@RoutePage()
class SendBlockedPage extends StatelessWidget {
  const SendBlockedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appColors.background,
      appBar: TopBar(
        isUnderlined: false,
        leading: const BackIconButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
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
                    iconSize: 28,
                  ),
                  const SizedBox(height: 32),
                  Text(
                    AppLocalizations.of(context)!
                        .translate('send_page/&/no_funds_error_title'),
                    style: AppTextStyles.headline2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!
                        .translate('send_page/&/no_funds_error_subtitle'),
                    style: AppTextStyles.body
                        .copyWith(color: context.appColors.textMuted),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            ButtonPrimary(
              text: AppLocalizations.of(context)!
                  .translate('general/&/okayCap'),
              onPressed: () => locator<AppRouter>().pop(),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
