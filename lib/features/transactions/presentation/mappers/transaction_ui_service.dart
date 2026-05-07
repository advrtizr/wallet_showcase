import 'package:flutter/widgets.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/receive/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/transactions/presentation/models/transaction_ui_dto.dart';

enum TransactionUIType { pending, succeeded, failed, receive, none }

abstract class TransactionUIService {
  static TransactionUIDto getTransactionUIData(
      BuildContext context, TransactionHistoryDetails transactionView) {
    TransactionUIType transactionUIType =
        _getTransactionUIType(transactionView.type, transactionView.status);

    String? destination = _getDestination(
        transactionView: transactionView, transactionUIType: transactionUIType);

    _transactionUITypeToDto(context, transactionUIType).destination =
        destination;

    TransactionUIDto transactionUIData =
        _transactionUITypeToDto(context, transactionUIType);

    return transactionUIData;
  }

  static TransactionUIType _getTransactionUIType(
      TransactionType type, TransactionStatus status) {
    switch (type) {
      case TransactionType.send:
        return _statusToTransactionUIType(status);
      case TransactionType.receive:
        return TransactionUIType.receive;
      default:
        return TransactionUIType.none;
    }
  }

  static TransactionUIType _statusToTransactionUIType(
      TransactionStatus status) {
    switch (status) {
      case TransactionStatus.pending:
        return TransactionUIType.pending;
      case TransactionStatus.succeeded:
        return TransactionUIType.succeeded;
      case TransactionStatus.failed:
        return TransactionUIType.failed;
      default:
        return TransactionUIType.none;
    }
  }

  static TransactionUIDto _transactionUITypeToDto(
      BuildContext context, TransactionUIType type) {
    switch (type) {
      case TransactionUIType.pending:
        return TransactionUIDto(
          title: AppLocalizations.of(context)!
              .translate('in_app_notifications/&/pending'),
          icon: AppIcons.sending,
          amountTextStyle: AppTextStyles.button,
          amountSign: '-',
          color: context.appColors.textPrimary,
        );
      case TransactionUIType.succeeded:
        return TransactionUIDto(
          title: AppLocalizations.of(context)!
              .translate('in_app_notifications/&/succeeded'),
          icon: AppIcons.sent,
          amountTextStyle: AppTextStyles.button,
          amountSign: '-',
          color: context.appColors.accent,
        );
      case TransactionUIType.failed:
        return TransactionUIDto(
          title: AppLocalizations.of(context)!
              .translate('in_app_notifications/&/failed'),
          icon: AppIcons.cross,
          amountTextStyle: AppTextStyles.body,
          amountSign: '-',
          color: context.appColors.danger,
        );
      case TransactionUIType.receive:
        return TransactionUIDto(
          title: AppLocalizations.of(context)!
              .translate('in_app_notifications/&/receive'),
          icon: AppIcons.received,
          amountTextStyle: AppTextStyles.button,
          amountSign: '+',
          color: context.appColors.success,
        );

      default:
        return TransactionUIDto(
          title: AppLocalizations.of(context)!
              .translate('in_app_notifications/&/none'),
          icon: AppIcons.logo_decard,
        );
    }
  }

  static String? _getDestination(
      {required TransactionHistoryDetails transactionView,
      required TransactionUIType transactionUIType}) {
    if (transactionUIType == TransactionUIType.none) return null;

    if (transactionView.metaData[tagionInvoiceKey] != null &&
        PaymentRequestData.stripOTA(
              transactionView.metaData[tagionInvoiceKey],
            ) !=
            null)
      return PaymentRequestData.stripOTA(
          transactionView.metaData[tagionInvoiceKey]);

    if (transactionView.metaData[tagionRecipientKey] != null)
      return transactionView.metaData[tagionRecipientKey];

    return null;
  }
}
