import 'dart:io';

abstract class AccountDataRepository {
  Future<File> exportAccountData();
  Future<bool> importAccountData(String path);
}
