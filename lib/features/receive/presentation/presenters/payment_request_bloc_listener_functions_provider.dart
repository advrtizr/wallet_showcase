import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/features/receive/presentation/bloc/payment_request_bloc.dart';
import 'package:oktoast/oktoast.dart';

abstract class PaymentRequestBlocListenerFunctionsProvider {
  // ota,OTA,Ota -- One Time Address
  static void showToastFromState(BuildContext context, PaymentRequestState state) {
    if (state is RequestLoaded && state.toClipboard) {
      showToast(
        AppLocalizations.of(context)?.translate('copy_phrase_button/&/toast'),
        duration: const Duration(seconds: 2),
        dismissOtherToast: true,
        textAlign: TextAlign.center,
        textPadding:
            const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        radius: 40.0,
        margin: const EdgeInsets.only(bottom: 70),
        position: ToastPosition.bottom,
        backgroundColor: context.appColors.backgroundElevated,
        textStyle:
            TextStyle(fontSize: 15, color: context.appColors.textPrimary),
      );
    }
  }

  static void otaToClipboardFromState(PaymentRequestState state) async {
    if (state is RequestLoaded && state.toClipboard) {
      await Clipboard.setData(ClipboardData(text: state.request.toBase64()));
    }
  }
}
