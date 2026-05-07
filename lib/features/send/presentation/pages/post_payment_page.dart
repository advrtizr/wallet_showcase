import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/onboarding/presentation/widgets/result_page.dart';
import 'package:justpay/app/router/app_router.dart';

enum PostPaymentStatus { success, failure }

@RoutePage()
class PostPaymentPage extends StatelessWidget {
  final PostPaymentStatus status;

  const PostPaymentPage({Key? key, required this.status}) : super(key: key);

  void _onPressed() {
    if (status == PostPaymentStatus.success) {
      locator<AppRouter>().popUntil((route) {
        return route.settings.name == HomeRoute.name;
      });
      return;
    }
    locator<AppRouter>().pop();
  }

  @override
  Widget build(BuildContext context) {
    return ResultPage(
      showBackIcon: status == PostPaymentStatus.failure,
      icon: status == PostPaymentStatus.success
          ? AppIcons.check
          : AppIcons.warning,
      iconColor: status == PostPaymentStatus.success
          ? context.appColors.success
          : context.appColors.accent,
      title: status == PostPaymentStatus.success
          ? AppLocalizations.of(context)!
              .translate('post_payment_page/&/title_success')
          : AppLocalizations.of(context)!
              .translate('post_payment_page/&/title_failed'),
      subtitle: status == PostPaymentStatus.success
          ? AppLocalizations.of(context)!
              .translate('post_payment_page/&/subtitle_success')
          : AppLocalizations.of(context)!
              .translate('post_payment_page/&/subtitle_failed'),
      buttonText: status == PostPaymentStatus.success
          ? AppLocalizations.of(context)!.translate('general/&/doneCap')
          : AppLocalizations.of(context)!.translate('general/&/okayCap'),
      onButtonPress: _onPressed,
    );
  }
}
