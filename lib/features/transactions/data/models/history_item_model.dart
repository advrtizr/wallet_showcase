class HistoryItemModel {
  late final String id;
  late final double amount;
  late final double balance;
  late final double fee;
  late final int status;
  late final int type;
  late final String timestamp;
  late final String pubkey;

  HistoryItemModel.fromMap(Map<String, dynamic> map) {
    id = map['index'][1];
    amount = _hexToDouble(map['amount'][1]);
    balance = _hexToDouble(map['balance'][1]);
    fee = _hexToDouble(map['fee'][1]);
    status = map['status'][1];
    type = map['type'][1];
    timestamp = map['timestamp'][1];
    pubkey = map['pubkey'][1];
  }

  double _hexToDouble(String hexValue) {
    final value = int.parse(hexValue);
    return ((value / 1024) / 1000000000) * 1024;
  }
}
