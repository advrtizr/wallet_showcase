import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';

abstract class TransactionHistoryRepository {
  Stream<List<TransactionHistoryDetails>> get history;

  Future<void> loadHistory(int from, int count);

  Future<void> refreshHistory(int from, int count);

  Future<void> clear();
}
