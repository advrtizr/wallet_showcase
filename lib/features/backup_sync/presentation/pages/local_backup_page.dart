import 'package:camera/camera.dart';
import 'package:file_picker/file_picker.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_account_data_usecase.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_account_data_usecase.dart';
import 'package:justpay/features/backup_sync/presentation/bloc/account_export_cubit.dart';
import 'package:justpay/features/backup_sync/presentation/bloc/account_import_cubit.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/widgets/buttons/back_icon_button.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/features/receive/presentation/presenters/custom_modal_presenter.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/features/onboarding/presentation/widgets/presentation_page.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:share_plus/share_plus.dart';

@RoutePage()
class LocalBackupPage extends StatefulWidget {
  const LocalBackupPage({
    Key? key,
  }) : super(key: key);

  @override
  State<LocalBackupPage> createState() => _LocalBackupPageState();
}

class _LocalBackupPageState extends State<LocalBackupPage> {
  late final AccountExportCubit _accountExportCubit;
  late final AccountImportCubit _accountImportCubit;

  @override
  initState() {
    _accountExportCubit =
        AccountExportCubit(locator<ExportAccountDataUseCase>());
    _accountImportCubit =
        AccountImportCubit(locator<ImportAccountDataUseCase>());
    super.initState();
  }

  @override
  void dispose() {
    _accountExportCubit.close();
    _accountImportCubit.close();
    super.dispose();
  }

  void _importAccountFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      CustomModalPresenter.showAccountImportModal(
        context,
        result.files.single.name,
        onOk: () {
          _accountImportCubit.setAccountData(result.files.single.path!);
          Navigator.pop(context);
        },
        onCancel: () => Navigator.pop(context),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
        listeners: [
          BlocListener<AccountExportCubit, AccountExportState>(
            bloc: _accountExportCubit,
            listener: (context, state) async {
              if (state is AccountExported) {
                await Share.shareXFiles([XFile(state.accountFilePath.path)],
                    subject: state.accountFilePath.uri.pathSegments.last);
              }
              if (state is AccountExportError) {
                sendNotification(
                  context,
                  text: AppLocalizations.of(context)!
                      .translate('errors/&/error_try_again'),
                  type: NotificationType.error,
                  bloc: BlocProvider.of<InAppNotificationBloc>(context),
                );
              }
            },
          ),
          BlocListener<AccountImportCubit, AccountImportState>(
            bloc: _accountImportCubit,
            listener: (context, state) {
              if (state is AccountImported) {
                locator<AppRouter>().push(AccountImportSuccessRoute());
              }

              if (state is AccountImportError) {
                sendNotification(
                  context,
                  text: AppLocalizations.of(context)!
                      .translate('errors/&/error_try_again'),
                  type: NotificationType.error,
                  bloc: BlocProvider.of<InAppNotificationBloc>(context),
                );
              }
            },
          )
        ],
        child: PresentationPage(
            header: const Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: const BackIconButton(),
            ),
            image: SvgPicture.asset('images/local_backup.svg'),
            title: AppLocalizations.of(context)!
                .translate('local_backup_page/&/title'),
            titleStyle: AppTextStyles.headline2,
            subtitle: AppLocalizations.of(context)!
                .translate('local_backup_page/&/subtitle'),
            firstButton: BlocBuilder<AccountExportCubit, AccountExportState>(
                bloc: _accountExportCubit,
                builder: (context, state) {
                  return ButtonPrimary(
                    width: MediaQuery.of(context).size.width,
                    icon: AppIcons.sent,
                    text: AppLocalizations.of(context)!
                        .translate('local_backup_page/&/button1'),
                    loading: state is AccountExporting,
                    onPressed: _accountExportCubit.getAccountData,
                  );
                }),
            secondButton: BlocBuilder<AccountImportCubit, AccountImportState>(
                bloc: _accountImportCubit,
                builder: (context, state) {
                  return ButtonPrimary(
                    width: MediaQuery.of(context).size.width,
                    icon: AppIcons.received,
                    loading: state is AccountImporting,
                    text: AppLocalizations.of(context)!
                        .translate('local_backup_page/&/button2'),
                    onPressed: _importAccountFile,
                  );
                })));
  }
}
