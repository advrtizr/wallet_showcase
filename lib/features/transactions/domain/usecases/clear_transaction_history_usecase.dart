import 'package:justpay/features/transactions/domain/repositories/transaction_history_repository.dart';

class ClearTransactionHistoryUseCase {
  const ClearTransactionHistoryUseCase(this._repository);

  final TransactionHistoryRepository _repository;

  Future<void> call() {
    return _repository.clear();
  }
}
