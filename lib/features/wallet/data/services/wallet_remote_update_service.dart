import 'dart:typed_data';

import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/rest_requests/update_wallet.dart';
import 'package:justpay/core/wallet/wallet_client.dart';
import 'package:tagion_wallet_api/exception/wallet_exception.dart';

class WalletRemoteUpdateService {
  final IWalletClient _walletApi;
  final INetworkWrapper _networkWrapper;

  const WalletRemoteUpdateService(this._walletApi, this._networkWrapper);

  Future<bool> syncRemoteState() async {
    try {
      final Uint8List updateTrtRequest = _walletApi.getTrtUpdateRequest();
      final OperationResult updateResponse =
          await _networkWrapper.performRest(UpdateWallet(updateTrtRequest));

      if (!updateResponse.isSuccess) {
        return false;
      }

      Uint8List? dartRequest =
          _walletApi.setTrtUpdateResponse(updateResponse.data);
      if (dartRequest != null) {
        OperationResult dartUpdateResponse =
            await _networkWrapper.performRest(UpdateWallet(dartRequest));
        if (dartUpdateResponse.isSuccess) {
          return _walletApi.setDartUpdateResponse(dartUpdateResponse.data);
        }
      }
      return true;
    } on WalletException catch (e) {
      Logger.error(message: 'Update wallet state FAILURE: ${e.message}');
      return false;
    }
  }
}
