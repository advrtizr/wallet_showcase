import 'dart:io';

import 'package:justpay/features/backup_sync/domain/repositories/account_data_repository.dart';

class ExportAccountDataUseCase {
  const ExportAccountDataUseCase(this._accountDataRepository);

  final AccountDataRepository _accountDataRepository;

  Future<File> call() {
    return _accountDataRepository.exportAccountData();
  }
}
