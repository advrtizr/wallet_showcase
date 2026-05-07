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
import 'package:justpay/features/receive/presentation/widgets/one_time_address.dart';
import 'package:justpay/features/receive/presentation/widgets/copy_button_small.dart';
import 'package:oktoast/oktoast.dart';

class CopyAddress extends StatefulWidget {
  const CopyAddress({required this.walletId, Key? key}) : super(key: key);

  final String walletId;

  @override
  State<CopyAddress> createState() => _CopyAddressState();
}

class _CopyAddressState extends State<CopyAddress> {
  late final PaymentRequestBloc paymentRequestBloc;

  @override
  initState() {
    paymentRequestBloc = BlocProvider.of<PaymentRequestBloc>(context);
    paymentRequestBloc.add(RequestLoadLast(walletId: widget.walletId));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalPadding, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.appColors.borderSecondary),
      ),
      child: BlocBuilder<PaymentRequestBloc, PaymentRequestState>(
          bloc: paymentRequestBloc,
          builder: (context, state) {
            if (state is RequestLoaded) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        AppLocalizations.of(context)!
                            .translate('copy_address/&/title'),
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(height: 4),
                      // OTA part
                      OneTimeAddress(),
                    ],
                  ),
                  CopyButtonSmall(
                    onPressed: () async {
                      await Clipboard.setData(
                          ClipboardData(text: state.request.toBase64()));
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
                        backgroundColor: context.appColors.backgroundElevated,
                        textStyle: TextStyle(fontSize: 15, color: Colors.white),
                      );
                    },
                  ),
                ],
              );
            }
            return Center(
                child: Loader(
              icon: AppIcons.queue,
              iconSize: 24.0,
              color: context.appColors.background,
            ));
          }),
    );
  }
}
