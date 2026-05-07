import 'package:equatable/equatable.dart';
import 'package:justpay/core/formatters/currency_format_util.dart';
import 'package:justpay/features/transactions/data/models/history_item_model.dart';
import 'package:justpay/features/receive/constants/constants.dart';

enum TransactionType {
  receive,
  send,
  none,
}

enum TransactionStatus {
  pending,
  succeeded,
  failed,
  none,
}

class TransactionHistoryDetails extends Equatable {
  final String id;
  final String amount;
  final String balance;
  final String fee;
  final TransactionStatus status;
  final TransactionType type;
  final String date;
  final String description;
  final dynamic metaData;

  TransactionHistoryDetails({
    this.id = '',
    this.amount = '',
    this.balance = '',
    this.fee = '',
    this.status = TransactionStatus.pending,
    this.type = TransactionType.none,
    this.date = '',
    this.description = '',
    this.metaData,
  });

  factory TransactionHistoryDetails.fromHistoryItem(HistoryItemModel item) =>
      TransactionHistoryDetails(
          id: item.id,
          amount: CurrencyFormatUtil.format(item.amount),
          balance: CurrencyFormatUtil.format(item.balance),
          fee: CurrencyFormatUtil.format(item.fee),
          status: TransactionStatus.values[item.status],
          type: TransactionType.values[item.type],
          date: DateTime.parse(item.timestamp).toIso8601String(),
          metaData: {tagionInvoiceKey: item.pubkey});

  TransactionHistoryDetails copyWith({
    String? id,
    String? parentId,
    String? amount,
    String? balance,
    String? fee,
    TransactionStatus? status,
    TransactionType? type,
    String? date,
    String? description,
    dynamic metaData,
  }) =>
      TransactionHistoryDetails(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        balance: balance ?? this.balance,
        fee: fee ?? this.fee,
        status: status ?? this.status,
        type: type ?? this.type,
        date: date ?? this.date,
        description: description ?? this.description,
        metaData: metaData ?? this.metaData,
      );

  @override
  List<Object?> get props =>
      [id, amount, balance, fee, status, type, date, description, metaData];
}
