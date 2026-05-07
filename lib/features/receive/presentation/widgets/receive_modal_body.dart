import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/receive/presentation/bloc/payment_request_bloc.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/features/receive/presentation/widgets/receive_qr_image.dart';
import 'package:justpay/features/receive/presentation/widgets/share_address.dart';

class ReceiveModalBody extends StatefulWidget {
  final String walletId;

  const ReceiveModalBody({
    Key? key,
    required this.walletId,
  }) : super(key: key);

  @override
  State<ReceiveModalBody> createState() => _ReceiveModalBodyState();
}

class _ReceiveModalBodyState extends State<ReceiveModalBody> with RouteAware {
  late PaymentRequestBloc _paymentRequestBloc;

  @override
  initState() {
    super.initState();
    _paymentRequestBloc = BlocProvider.of<PaymentRequestBloc>(context);
    _paymentRequestBloc.add(RequestLoadLast(walletId: widget.walletId));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: kHorizontalPadding),
        ReceiveQrImage(
          paymentRequestBloc: _paymentRequestBloc,
          walletId: widget.walletId,
        ),
        const SizedBox(height: kHorizontalPadding),
        ShareAddressWidget(
            paymentRequestBloc: _paymentRequestBloc, walletId: widget.walletId),
      ],
    );
  }
}
