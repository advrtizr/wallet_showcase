import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_repository.dart';

class LoadTransactionHistoryUseCase {
  final TransactionHistoryRepository _repository;

  const LoadTransactionHistoryUseCase(this._repository);

  Stream<List<TransactionHistoryDetails>> get history => _repository.history;

  Future<void> call(int from, int count) {
    return _repository.loadHistory(from, count);
  }
}
