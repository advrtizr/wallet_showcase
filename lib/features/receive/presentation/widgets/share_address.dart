import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/receive/presentation/bloc/payment_request_bloc.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/feedback/loader.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/features/receive/presentation/widgets/one_time_address.dart';
import 'package:oktoast/oktoast.dart';
import 'package:share_plus/share_plus.dart';

class ShareAddressWidget extends StatelessWidget {
  final PaymentRequestBloc paymentRequestBloc;

  const ShareAddressWidget({
    required this.walletId,
    Key? key,
    required this.paymentRequestBloc,
  }) : super(key: key);

  final String walletId;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalPadding, vertical: kHorizontalPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.borderSecondary),
      ),
      child: BlocBuilder<PaymentRequestBloc, PaymentRequestState>(
          bloc: paymentRequestBloc,
          builder: (context, state) {
            if (state is RequestLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    AppLocalizations.of(context)!
                        .translate('copy_address/&/title'),
                    style: AppTextStyles.caption
                        .copyWith(color: colors.accentSurface),
                  ),
                  const SizedBox(height: 4),
                  // OTA part
                  OneTimeAddress(
                      textColor: Theme.of(context).colorScheme.onPrimary),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ButtonPrimaryInverted(
                          text: AppLocalizations.of(context)!
                              .translate('general/&/shareCap'),
                          textStyle: AppTextStyles.smallButton,
                          height: 32,
                          onPressed: () async {
                            await Share.share('${state.request.toBase64()}',
                                subject: AppLocalizations.of(context)!
                                    .translate(
                                        'copy_address/&/tagion_address'));
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ButtonPrimaryInverted(
                            text: AppLocalizations.of(context)!
                                .translate('general/&/copyCap'),
                            textStyle: AppTextStyles.smallButton,
                            height: 32,
                            onPressed: () async {
                              await Clipboard.setData(ClipboardData(
                                  text: state.request.toBase64()));
                              showToast(
                                AppLocalizations.of(context)
                                    ?.translate('copy_phrase_button/&/toast'),
                                duration: const Duration(seconds: 2),
                                dismissOtherToast: true,
                                textAlign: TextAlign.center,
                                textPadding: const EdgeInsets.symmetric(
                                    horizontal: 20.0, vertical: 10.0),
                                radius: 40.0,
                                margin: const EdgeInsets.only(bottom: 70),
                                position: ToastPosition.bottom,
                                backgroundColor: colors.backgroundElevated,
                                textStyle: TextStyle(
                                    fontSize: 15, color: Colors.white),
                              );
                            }),
                      ),
                    ],
                  ),
                ],
              );
            }
            return Center(
                child: Loader(
              icon: AppIcons.queue,
              iconSize: 24.0,
              color: Theme.of(context).colorScheme.onPrimary,
            ));
          }),
    );
  }
}
