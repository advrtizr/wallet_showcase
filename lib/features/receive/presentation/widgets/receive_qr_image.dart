import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/receive/presentation/bloc/payment_request_bloc.dart';
import 'package:justpay/core/models/payload/invoice_payload.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/feedback/loader.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ReceiveQrImage extends StatelessWidget {
  final String walletId;
  final PaymentRequestBloc paymentRequestBloc;

  const ReceiveQrImage({
    Key? key,
    required this.paymentRequestBloc,
    required this.walletId,
  }) : super(key: key);

  // Wraps the payment request in a InvoicePayload as a JSON object.
  String _wrapPaymentRequest(String request) {
    return jsonEncode(InvoicePayload(recipientOTA: request).toJson());
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    double modalMargin = kHorizontalPadding;
    double modalPadding = 32;
    double qrPadding = 20;
    double qrSize = MediaQuery.of(context).size.width -
        2 * modalMargin -
        2 * modalPadding -
        2 * qrPadding;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: colors.textPrimary,
      ),
      padding: EdgeInsets.all(qrPadding),
      child: BlocBuilder<PaymentRequestBloc, PaymentRequestState>(
          bloc: paymentRequestBloc,
          builder: (context, state) {
            if (state is RequestLoading) {
              return Container(
                color: colors.textPrimary,
                height: qrSize,
                child: Center(
                    child: Loader(
                  icon: AppIcons.queue,
                  iconSize: 24.0,
                  color: onPrimary,
                )),
              );
            }
            if (state is RequestLoaded) {
              return QrImageView(
                data: _wrapPaymentRequest(state.request.toBase64()),
                size: qrSize,
              );
            }
            return GestureDetector(
              onTap: () =>
                  paymentRequestBloc.add(RequestLoadLast(walletId: walletId)),
              child: Container(
                color: colors.textPrimary,
                height: qrSize,
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)!
                        .translate('receive_qr_image/&/error'),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(color: onPrimary),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
