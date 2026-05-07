import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/onboarding/presentation/widgets/result_page.dart';
import 'package:justpay/app/router/app_router.dart';

@RoutePage()
class AccountImportSuccessPage extends StatefulWidget {
  const AccountImportSuccessPage({super.key});

  @override
  State<AccountImportSuccessPage> createState() =>
      _AccountImportSuccessPageState();
}

class _AccountImportSuccessPageState extends State<AccountImportSuccessPage> {
  bool canPop = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => canPop,
      child: ResultPage(
        showBackIcon: false,
        icon: AppIcons.check,
        iconColor: context.appColors.success,
        title: AppLocalizations.of(context)!
            .translate('account_import_success_page/&/title'),
        subtitle: AppLocalizations.of(context)!
            .translate('account_import_success_page/&/subtitle'),
        buttonText:
            AppLocalizations.of(context)!.translate('general/&/okayCap'),
        onButtonPress: () {
          setState(() {
            canPop = true;
          });
          locator<AppRouter>()
              .popUntil((route) => route.settings.name == HomeRoute.name);
        },
      ),
    );
  }
}
