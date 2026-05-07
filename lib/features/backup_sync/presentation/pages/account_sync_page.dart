import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_backup_usecase.dart';
import 'package:justpay/features/backup_sync/presentation/bloc/backup_import_cubit.dart';
import 'package:justpay/features/connectivity/presentation/bloc/connectivity_bloc.dart';
import 'package:justpay/features/security/presentation/bloc/wallet_session_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/display/circle_icon_container.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/features/security/presentation/pages/lock_page.dart';

@RoutePage()
class AccountSyncPage extends StatefulWidget {
  const AccountSyncPage({Key? key, required this.walletId}) : super(key: key);

  final String walletId;

  @override
  State<AccountSyncPage> createState() => _AccountSyncPageState();
}

class _AccountSyncPageState extends State<AccountSyncPage> {
  late final BackupImportCubit _backupImportCubit;

  @override
  void initState() {
    BlocProvider.of<ConnectivityBloc>(context).add(ConnectivityCheck());
    BlocProvider.of<WalletSessionBloc>(context)
        .add(const UpdateSessionStatusEvent());

    _backupImportCubit = BackupImportCubit(locator<ImportBackupUseCase>());
    super.initState();
  }

  Widget _buildBody(BuildContext context, BackupImportState state) {
    if (state is! ImportSuccess) {
      return Column(
        children: [
          Text(
              AppLocalizations.of(context)!
                  .translate('account_sync_page/&/title'),
              style: AppTextStyles.headline2),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!
                .translate('account_sync_page/&/subtitle'),
            style:
                AppTextStyles.body.copyWith(color: context.appColors.textMuted),
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
    return const SizedBox();
  }

  Widget _buildImage(BuildContext context, BackupImportState state) {
    if (state is ImportSuccess) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleIconContainer(
                iconData: AppIcons.check,
                iconColor: context.appColors.success,
                containerSize: 56,
                iconSize: 28),
            const SizedBox(height: 32),
            Text(
                AppLocalizations.of(context)!
                    .translate('account_sync_page/&/title_v2'),
                style: AppTextStyles.headline3,
                textAlign: TextAlign.center),
          ],
        ),
      );
    }
    return Expanded(
      child: FittedBox(
        alignment: Alignment.center,
        fit: BoxFit.contain,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: 1, minHeight: 1),
          child: SvgPicture.asset('images/account_sync.svg'),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, BackupImportState state) {
    String text =
        AppLocalizations.of(context)!.translate('account_sync_page/&/button');
    IconData? icon;
    Function onPressed = () => _backupImportCubit.importBackup();

    if (state is ImportFailed) {
      text = AppLocalizations.of(context)!
          .translate('account_sync_page/&/button_v2');
      icon = AppIcons.refresh;
    }
    if (state is ImportSuccess) {
      text = AppLocalizations.of(context)!
          .translate('account_sync_page/&/button_v3');
      icon = AppIcons.check;
      onPressed = () => locator<AppRouter>().pushAndPopUntil(
          HomeRoute(walletId: widget.walletId),
          predicate: (route) => route.settings.name == SplashRoute.name);
    }
    return ButtonPrimary(
      width: MediaQuery.of(context).size.width,
      loading: state is ImportInProgress,
      text: text,
      icon: icon,
      onPressed: onPressed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: BlocBuilder<WalletSessionBloc, WalletSessionState>(
          bloc: BlocProvider.of<WalletSessionBloc>(context),
          builder: (context, state) {
            if (state is InactiveSession) {
              return LockPage(
                onDone: () => BlocProvider.of<WalletSessionBloc>(context)
                    .add(UpdateSessionStatusEvent()),
              );
            }
            return Scaffold(
              backgroundColor: context.appColors.background,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: kHorizontalPadding,
                      vertical: kVerticalPadding),
                  child: BlocConsumer<BackupImportCubit, BackupImportState>(
                      bloc: _backupImportCubit,
                      listener: (_, state) {
                        if (state is ImportFailed) {
                          sendNotification(
                            context,
                            text: AppLocalizations.of(context)!
                                .translate('errors/&/error_try_again'),
                            type: NotificationType.error,
                            bloc:
                                BlocProvider.of<InAppNotificationBloc>(context),
                          );
                        }
                      },
                      builder: (context, state) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildImage(context, state),
                            _buildBody(context, state),
                            const SizedBox(height: 56.0),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 40.0),
                              child: _buildButton(context, state),
                            ),
                          ],
                        );
                      }),
                ),
              ),
            );
          }),
    );
  }
}
