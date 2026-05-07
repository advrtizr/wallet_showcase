import 'package:justpay/features/backup_sync/domain/repositories/account_data_repository.dart';

class ImportAccountDataUseCase {
  const ImportAccountDataUseCase(this._accountDataRepository);

  final AccountDataRepository _accountDataRepository;

  Future<bool> call(String accountFilePath) {
    return _accountDataRepository.importAccountData(accountFilePath);
  }
}
