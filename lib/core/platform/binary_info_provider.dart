import 'package:justpay/core/models/binary_info.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

abstract class IBinaryInfoProvider {
  BinaryInfo? getInfo();
}

class BinaryInfoProvider implements IBinaryInfoProvider {
  final IWalletClient _walletApi;

  const BinaryInfoProvider(this._walletApi);

  BinaryInfo? getInfo() {
    String infoStr = _walletApi.getVersion();

    if (infoStr.isEmpty) {
      return null;
    }

    List<String> infoList = infoStr.split('\n');
    Map<String, String> infoMap = {};
    for (String info in infoList) {
      List<String> infoItem = info.split(':');
      if (infoItem.length > 1) {
        infoMap[infoItem[0].trim()] = infoItem[1].trim();
      }
    }

    String version = infoMap['version'] ?? 'unknown';
    String hash = infoMap['hash'] ?? 'unknown';

    return BinaryInfo(version: version, hash: hash);
  }
}
