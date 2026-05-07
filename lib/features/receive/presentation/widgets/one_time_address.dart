import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/receive/presentation/bloc/payment_request_bloc.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';

class OneTimeAddress extends StatelessWidget {
  final Color? textColor;

  const OneTimeAddress({Key? key, this.textColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentRequestBloc, PaymentRequestState>(
      builder: (context, state) {
        Widget addressWidget = Text(
          key: ValueKey(1),
          '  ',
          style: AppTextStyles.body.copyWith(color: textColor),
        );

        if (state is RequestLoaded) {
          addressWidget = Text(
            PaymentRequestData.stripOTA(state.pubKeyBase64)!,
            style: AppTextStyles.body.copyWith(color: textColor),
          );
        }
        if (state is RequestNotLoaded) {
          addressWidget = Text(
            AppLocalizations.of(context)!.translate('general/&/notLoadedCap'),
            style: AppTextStyles.body.copyWith(color: textColor),
          );
        }

        return AnimatedSwitcher(
            duration: Duration(milliseconds: 300), child: addressWidget);
      },
    );
  }
}
