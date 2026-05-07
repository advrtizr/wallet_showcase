import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class TransactionHistoryRemoteDataSource {
  final IWalletClient _walletApi;

  const TransactionHistoryRemoteDataSource(this._walletApi);

  String getHistoryJson(int from, int count) {
    return _walletApi.getHistoryJson(from, count);
  }

  String hash(String historyJson) {
    return sha1.convert(utf8.encode(historyJson)).toString();
  }
}
