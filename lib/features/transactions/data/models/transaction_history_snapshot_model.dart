import 'package:justpay/core/utils/typedefs.dart';

class TransactionHistorySnapshotModel {
  final String id;
  final String historyHash;
  final String historyJson;

  const TransactionHistorySnapshotModel({
    required this.id,
    required this.historyHash,
    required this.historyJson,
  });

  factory TransactionHistorySnapshotModel.fromMap(DataMap json) {
    return TransactionHistorySnapshotModel(
      id: json['id'],
      historyHash: json['historyHash'],
      historyJson: json['historyJson'],
    );
  }

  DataMap toMap() => {
        'id': id,
        'historyHash': historyHash,
        'historyJson': historyJson,
      };
}
