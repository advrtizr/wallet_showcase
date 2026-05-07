import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_account_data_usecase.dart';

class AccountImportState {
  AccountImportState();
}

class AccountImportInitial extends AccountImportState {
  AccountImportInitial() : super();
}

class AccountImporting extends AccountImportState {
  AccountImporting() : super();
}

class AccountImported extends AccountImportState {
  AccountImported() : super();
}

class AccountImportError extends AccountImportState {
  AccountImportError() : super();
}

class AccountImportCubit extends Cubit<AccountImportState> {
  AccountImportCubit(this._importAccountDataUseCase)
      : super(AccountImportInitial());

  final ImportAccountDataUseCase _importAccountDataUseCase;

  Future<void> setAccountData(String accountFilePath) async {
    emit(AccountImporting());
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      final result = await _importAccountDataUseCase(accountFilePath);
      if (result) {
        emit(AccountImported());
      } else {
        emit(AccountImportError());
      }
    } catch (e) {
      emit(AccountImportError());
    }
  }
}
