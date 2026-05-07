import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:justpay/features/send/presentation/bloc/amount_validation_cubit.dart';
import 'package:justpay/features/send/presentation/bloc/invoice_pub_key_cubit.dart';
import 'package:justpay/features/send/presentation/bloc/payment_bloc.dart';
import 'package:justpay/core/formatters/comma_text_input_formatter.dart';
import 'package:justpay/core/formatters/currency_format_util.dart';
import 'package:justpay/features/send/domain/services/invoice_pub_key_provider.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/usecases/get_payment_info_usecase.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_backup_usecase.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/features/send/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/back_icon_button.dart';
import 'package:justpay/core/widgets/buttons/button.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/core/widgets/forms/text_field_widget.dart';
import 'package:justpay/core/widgets/navigation/top_bar.dart';
import 'package:justpay/features/send/presentation/models/recipient_dto.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/features/send/presentation/widgets/fee_item.dart';
import 'package:justpay/features/send/presentation/widgets/ota_recipient_item.dart';
import 'package:justpay/features/send/presentation/pages/post_payment_page.dart';
import 'package:justpay/core/constants/widget_keys.dart';
import 'package:justpay/features/send/domain/usecases/send_payment_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_current_wallet_balances_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/track_pending_contract_usecase.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

@RoutePage()
class RecipientPage extends StatefulWidget {
  const RecipientPage({
    Key? key,
    required this.recipient,
    required this.walletId,
  }) : super(key: key);

  final RecipientDto recipient;
  final String walletId;

  @override
  State<RecipientPage> createState() => _RecipientPageState();
}

class _RecipientPageState extends State<RecipientPage>
    with SingleTickerProviderStateMixin {
  final FocusNode _amountFcsNode = FocusNode();
  final TextEditingController _amountTextCtr = TextEditingController();

  late final PrePaymentCheckCubit _prePaymentCheckCubit;
  late final InvoicePubKeyCubit _pubKeyCubit;
  late final PaymentBloc _paymentBloc;
  double _btnBottomDistance = 40.0;

  @override
  void initState() {
    _prePaymentCheckCubit =
        PrePaymentCheckCubit(locator<GetPaymentInfoUseCase>());
    _prePaymentCheckCubit
        .check(0.0); // Initial call of check in order to display all values.
    _pubKeyCubit =
        InvoicePubKeyCubit(InvoicePubKeyProvider(locator<IWalletClient>()));
    _providePubKey();
    _paymentBloc = PaymentBloc(
      locator<SendPaymentUseCase>(),
      locator<GetCurrentWalletUseCase>(),
      locator<ExportBackupUseCase>(),
      locator<PersistCurrentWalletBalancesUseCase>(),
      locator<PersistWalletStateUseCase>(),
      locator<TrackPendingContractUseCase>(),
      locator<LoadTransactionHistoryUseCase>(),
    );
    if (Platform.isIOS) {
      _calcBottomDistance();
    }
    super.initState();
  }

  @override
  void dispose() {
    _amountFcsNode.dispose();
    _amountTextCtr.dispose();
    _paymentBloc.close();
    _prePaymentCheckCubit.close();
    super.dispose();
  }

  void _prePaymentCheck(String? value) {
    if (value != null) {
      _prePaymentCheckCubit.check(CurrencyFormatUtil.parse(value));
    }
  }

  void _onPressed() {
    _amountFcsNode.unfocus();
    _paymentBloc.add(OTAPay(
      walletId: widget.walletId,
      request: PaymentRequestData.fromBase64(widget.recipient.ota),
      amountStr: CurrencyFormatUtil.parse(_amountTextCtr.text),
    ));
  }

  // TODO: add AppLocalizations.of(context)!.translate('recipient_page/&/not_enough_funds') to the error text.
  String? _provideErrorText(PrePaymentCheckState state) {
    String? errorText;
    if (state is PrePaymentCheckFailed) {
      errorText = state.cause;
    }
    return errorText;
  }

  void _calcBottomDistance() {
    _amountFcsNode.addListener(() {
      setState(() {
        if (_amountFcsNode.hasFocus) {
          _btnBottomDistance = 290.0;
        } else {
          _btnBottomDistance = 40.0;
        }
      });
    });
  }

  void _providePubKey() {
    var request = PaymentRequestData.fromBase64(widget.recipient.ota);
    return _pubKeyCubit.retrievePubKey(request.invoiceBase64);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaymentBloc, PaymentState>(
      bloc: _paymentBloc,
      listener: (context, state) {
        if (state is PaymentSuccess) {
          // Redirect to success page.
          locator<AppRouter>().pushAndPopUntil(
            PostPaymentRoute(status: PostPaymentStatus.success),
            predicate: (route) => route.settings.name == HomeRoute.name,
          );
        } else if (state is PaymentError) {
          sendNotification(
            context,
            text: state.cause,
            type: NotificationType.error,
            bloc: BlocProvider.of<InAppNotificationBloc>(context),
          );
        }
      },
      child: GestureDetector(
        onTap: () => _amountFcsNode.unfocus(),
        child: Scaffold(
          backgroundColor: context.appColors.background,
          resizeToAvoidBottomInset: false,
          appBar: TopBar(
            isUnderlined: false,
            leading: const BackIconButton(),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalPadding, vertical: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title, subtitle, input.
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        AppLocalizations.of(context)!
                            .translate('recipient_page/&/title'),
                        style: AppTextStyles.headline2),
                    const SizedBox(height: 8.0),
                    Text(
                      AppLocalizations.of(context)!
                          .translate('recipient_page/&/subtitle'),
                      style: AppTextStyles.body
                          .copyWith(color: context.appColors.textSecondary),
                    ),
                    const SizedBox(height: 24.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BlocBuilder<InvoicePubKeyCubit, String>(
                            bloc: _pubKeyCubit,
                            builder: (context, pubKey) {
                              return OTARecipientItem(ota: pubKey);
                            }),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              BlocBuilder<PrePaymentCheckCubit,
                                      PrePaymentCheckState>(
                                  bloc: _prePaymentCheckCubit,
                                  builder: (context, state) {
                                    return FeeItem(
                                      isNegative: state.currentFee.isNegative,
                                      value: CurrencyFormatUtil.format(
                                          state.currentFee.abs()),
                                    );
                                  }),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24.0),
                    BlocBuilder<PrePaymentCheckCubit, PrePaymentCheckState>(
                        bloc: _prePaymentCheckCubit,
                        builder: (context, state) {
                          return TextFieldWidget(
                            key: WidgetKeys.addressField,
                            label: AppLocalizations.of(context)!.translate(
                                'recipient_page/&/amount_field_label'),
                            hint: AppLocalizations.of(context)!.translate(
                                'recipient_page/&/amount_field_hint'),
                            keyboardType:
                                TextInputType.numberWithOptions(decimal: true),

                            /// Allow 10 digits before dot.
                            /// Allow 10 digits after dot.
                            /// Allow only one 0 at start before dot.
                            /// Allow only one dot.
                            /// Dot is optional.
                            textInputAction: TextInputAction.done,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(tgnAmountRegExp)),
                              CommaTextInputFormatter(),
                            ],
                            controller: _amountTextCtr,
                            focusNode: _amountFcsNode,
                            // ignore: deprecated_member_use
                            toolbarOptions: const ToolbarOptions(),
                            errorText: _provideErrorText(state),
                            helperText:
                                '${AppLocalizations.of(context)!.translate('general/&/availableCap')} ${state.currentBalance}',
                            onChanged: _prePaymentCheck,
                          );
                        }),
                  ],
                ),

                // Send button
                BlocBuilder<PaymentBloc, PaymentState>(
                  bloc: _paymentBloc,
                  builder: (context, paymentState) =>
                      BlocBuilder<PrePaymentCheckCubit, PrePaymentCheckState>(
                    bloc: _prePaymentCheckCubit,
                    builder: ((context, amountState) => Padding(
                          padding: EdgeInsets.only(bottom: _btnBottomDistance),
                          child: ButtonPrimary(
                            key: WidgetKeys.executeSend,
                            width: double.maxFinite,
                            text: AppLocalizations.of(context)!
                                .translate('general/&/sendCap'),
                            icon: AppIcons.arrow_up,
                            loading: paymentState is PaymentInProgress,
                            disabled: amountState is PrePaymentCheckInitial ||
                                amountState is PrePaymentCheckFailed,
                            onPressed: _onPressed,
                          ),
                        )),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
