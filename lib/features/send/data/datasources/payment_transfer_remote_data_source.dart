import 'dart:convert';
import 'dart:typed_data';

import 'package:justpay/core/network/http/rest_requests/send_contract.dart';
import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/entities/transfer_payment_result.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class PaymentTransferRemoteDataSource {
  final IWalletClient _walletApi;
  final INetworkWrapper _networkWrapper;

  const PaymentTransferRemoteDataSource(this._walletApi, this._networkWrapper);

  Future<TransferPaymentResult> transfer(
    PaymentRequestData request,
    double amountToPay,
  ) async {
    Uint8List? contract;
    try {
      contract = _walletApi.createContract(
        base64Url.decode(request.invoiceBase64),
        amountToPay,
      );

      final transferResult =
          await _networkWrapper.performRest(SendContract(contract));
      if (!transferResult.isSuccess) {
        throw Exception('${transferResult.debugMessage}');
      }

      return TransferPaymentResult.success(contract);
    } catch (e) {
      if (contract != null) {
        _walletApi.unlockBillsByContract(contract);
      }

      return TransferPaymentResult.failure(
        debugMessage: 'Failed to send contract: ${e.toString()}',
      );
    }
  }
}
