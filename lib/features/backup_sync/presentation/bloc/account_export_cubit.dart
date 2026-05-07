import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_account_data_usecase.dart';

class AccountExportState {
  AccountExportState();
}

class AccountExportInitial extends AccountExportState {
  AccountExportInitial() : super();
}

class AccountExporting extends AccountExportState {
  AccountExporting() : super();
}

class AccountExported extends AccountExportState {
  final File accountFilePath;

  AccountExported(this.accountFilePath) : super();
}

class AccountExportError extends AccountExportState {
  AccountExportError() : super();
}

class AccountExportCubit extends Cubit<AccountExportState> {
  AccountExportCubit(this._exportAccountDataUseCase)
      : super(AccountExportInitial());

  final ExportAccountDataUseCase _exportAccountDataUseCase;

  Future<void> getAccountData() async {
    emit(AccountExporting());
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      final accountFilePath = await _exportAccountDataUseCase();
      emit(AccountExported(accountFilePath));
    } catch (e) {
      emit(AccountExportError());
    }
  }
}
