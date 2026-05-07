import 'package:justpay/core/logging/logger.dart';

class OperationResult<T> {
  ErrorCode _errorCode = ErrorCode.none;
  String? _debugMessage;
  T? _data;

  bool get isSuccess => _errorCode == ErrorCode.none;

  ErrorCode get errorCode => _errorCode;

  String? get debugMessage => _debugMessage;

  T? get data => _data;

  OperationResult._success(T data) {
    this._data = data;
  }

  OperationResult._error(ErrorCode errorCode, String? debugMessage, {T? data}) {
    Logger.error(
      message: 'OperationResult Error:',
      data: {
        'errorCode': errorCode.toString(),
        'debugMessage': debugMessage,
      },
    );

    this._errorCode = errorCode;
    this._debugMessage = debugMessage;
    this._data = data;
  }

  static OperationResult onSuccess<T>(T data) {
    return OperationResult<T>._success(data);
  }

  static OperationResult onError(ErrorCode errorCode,
      {String? debugMessage, dynamic data}) {
    return OperationResult._error(errorCode, debugMessage, data: data);
  }
}

enum ErrorCode {
  test_error,
  none,
  invoice_create_error,
  invoice_expired_error,
  contract_create_error,
  wallet_create_error,
  get_wallet_update_request,
  set_wallet_update_request,
  faucet_is_not_active,
  wallet_pub_keys_are_empty_error,
  update_wallet_error,
  update_transactions_error,
  update_payment_requests_error,
  wallet_create_empty_name_error,
  wallet_create_pin_length_error,
  wallet_create_confidence_lvl_error,
  wallet_update_error,
  wallet_delete_error,
  wallet_not_found,
  top_up_error,
  get_invoice_error,
  register_invoice_error,
  register_contract_error,
  send_contract_error,
  socket_empty_argment,
  socket_result_error,
  api_response_empty_error,
  network_error,
  network_socket_error,
  network_timeout_error,
  network_bad_status_code_error,
  network_format_error,
  network_other_error,
  invalid_amount_error,
  invalid_pin_code,
  item_not_found,
  pin_code_not_provided,
  no_backup_found_error,
  derivers_export_error,
  derivers_import_error,
  firebase_token_error,
  get_otp_error,
  otp_verify_error,
  files_upload_error,
  files_download_error,
  payout_error,
  register_event_error,
  share_contact_error,
  bind_wallet_error,
  contract_status_check_error,
}
