import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_backup_usecase.dart';

abstract class BackupImportState extends Equatable {
  const BackupImportState();

  @override
  List<Object> get props => [];
}

class ImportInitial extends BackupImportState {
  const ImportInitial();
}

class ImportInProgress extends BackupImportState {
  const ImportInProgress();
}

class ImportSuccess extends BackupImportState {
  const ImportSuccess();
}

class ImportFailed extends BackupImportState {
  const ImportFailed();
}

class BackupImportCubit extends Cubit<BackupImportState> {
  final ImportBackupUseCase _importBackupUseCase;

  BackupImportCubit(this._importBackupUseCase) : super(const ImportInitial());

  void importBackup() async {
    emit(ImportInProgress());
    bool isImported = await _importBackupUseCase();
    if (isImported) {
      await Future.delayed(const Duration(seconds: 2));
      emit(ImportSuccess());
      return;
    }
    emit(ImportFailed());
  }
}
