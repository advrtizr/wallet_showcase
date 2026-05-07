import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/buttons/button_text.dart';
import 'package:justpay/core/widgets/modals/custom_modal.dart';
import 'package:justpay/features/settings/presentation/widgets/pubkey_modal_body.dart';
import 'package:justpay/features/receive/presentation/widgets/receive_modal_body.dart';

abstract class CustomModalPresenter {
  static void showPubKeyModal(BuildContext context,
      {required String walletId}) {
    CustomModal.show(
      icon: AppIcons.phrase,
      context,
      title: AppLocalizations.of(context)!.translate('modals/&/walletIdTitle'),
      isDismissible: true,
      child: PubkeyModalBody(walletId: walletId),
    );
  }

  static void showBiometricsModal(BuildContext context,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(
      context,
      icon: AppIcons.face_id,
      title:
          AppLocalizations.of(context)!.translate('modals/&/biometricsTitle'),
      isDismissible: false,
      enableDrag: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!
                .translate('modals/&/biometricsSubtitle'),
            style: AppTextStyles.body.copyWith(color: onAccent),
          ),
          const SizedBox(height: 40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ButtonPrimaryInverted(
                text: AppLocalizations.of(context)!
                    .translate('general/&/enableCap'),
                onPressed: () => onOk(),
              ),
              const SizedBox(height: 8),
              ButtonText(
                text: AppLocalizations.of(context)!
                    .translate('general/&/notNowCap'),
                color: onAccent,
                onPressed: () => onCancel(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static void showReceiveModal(BuildContext context,
      {required String walletId}) {
    CustomModal.show(
      context,
      icon: AppIcons.received,
      title: AppLocalizations.of(context)!.translate('modals/&/receiveTitle'),
      isDismissible: true,
      closeWithIcon: true,
      child: ReceiveModalBody(walletId: walletId),
    );
  }

  static void showAccountImportModal(BuildContext context, String subtitle,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(
      context,
      icon: AppIcons.received,
      title: AppLocalizations.of(context)!
          .translate('modals/&/accountImportTitle'),
      child: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Text(
              subtitle,
              textAlign: TextAlign.left,
              style: AppTextStyles.body.copyWith(color: onAccent),
            ),
          ),
          const SizedBox(height: kHorizontalPadding),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ButtonPrimaryInverted(
                text: AppLocalizations.of(context)!
                    .translate('general/&/proceedCap'),
                onPressed: () => onOk(),
              ),
              const SizedBox(height: 8),
              ButtonText(
                text: AppLocalizations.of(context)!
                    .translate('general/&/cancelCap'),
                color: onAccent,
                onPressed: () => onCancel(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static void showLogoutModal(BuildContext context,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(
      context,
      icon: AppIcons.warning,
      title: AppLocalizations.of(context)!.translate('modals/&/logoutTitle'),
      child: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Text(
              AppLocalizations.of(context)!
                  .translate('modals/&/logoutSubtitle'),
              textAlign: TextAlign.left,
              style: AppTextStyles.body.copyWith(color: onAccent),
            ),
          ),
          const SizedBox(height: kHorizontalPadding),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ButtonPrimaryInverted(
                text: AppLocalizations.of(context)!
                    .translate('settings_page/&/delete_wallet'),
                onPressed: () => onOk(),
              ),
              const SizedBox(height: 8),
              ButtonText(
                text: AppLocalizations.of(context)!
                    .translate('general/&/cancelCap'),
                color: onAccent,
                onPressed: () => onCancel(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static void showOpenSettings(BuildContext context,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(context,
        icon: AppIcons.gear,
        title: AppLocalizations.of(context)!
            .translate('modals/&/openSettingsTitle'),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!
                  .translate('modals/&/openSettingsSubtitle'),
              style: AppTextStyles.body.copyWith(color: onAccent),
            ),
            const SizedBox(height: kHorizontalPadding),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ButtonPrimaryInverted(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/openCap'),
                  onPressed: () => onOk(),
                ),
                const SizedBox(height: 8),
                ButtonText(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/cancelCap'),
                  color: onAccent,
                  onPressed: () => onCancel(),
                ),
              ],
            ),
          ],
        ));
  }

  static void showExitCreation(BuildContext context,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(context,
        icon: AppIcons.logout,
        title: AppLocalizations.of(context)!
            .translate('modals/&/exitCreationTitle'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!
                  .translate('modals/&/exitCreationSubtitle'),
              style: AppTextStyles.body.copyWith(color: onAccent),
            ),
            const SizedBox(height: kHorizontalPadding),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ButtonPrimaryInverted(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/exitCap'),
                  onPressed: () => onOk(),
                ),
                const SizedBox(height: 8),
                ButtonText(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/cancelCap'),
                  color: onAccent,
                  onPressed: () => onCancel(),
                ),
              ],
            ),
          ],
        ));
  }

  static void showExit(BuildContext context,
      {required Function onOk, required Function onCancel}) {
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    CustomModal.show(context,
        icon: AppIcons.logout,
        title: AppLocalizations.of(context)!.translate('modals/&/exitTitle'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const SizedBox(height: kHorizontalPadding),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ButtonPrimaryInverted(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/exitCap'),
                  onPressed: () => onOk(),
                ),
                const SizedBox(height: 8),
                ButtonText(
                  text: AppLocalizations.of(context)!
                      .translate('general/&/cancelCap'),
                  color: onAccent,
                  onPressed: () => onCancel(),
                ),
              ],
            ),
          ],
        ));
  }
}
