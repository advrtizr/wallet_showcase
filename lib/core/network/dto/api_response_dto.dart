import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:justpay/core/logging/logger.dart';

part 'api_response_dto.g.dart';

// {
//   "status": 400,
//   "isSucceeded": false,
//   "message": "Wallet has not been linked. Payload from JustPay is nullish",
//   "errorCode": 1
// }

@JsonSerializable()
class ApiResponseDto {
  @JsonKey(defaultValue: false, name: "isSucceeded")
  final bool ok;

  @JsonKey(defaultValue: '', name: "message")
  final String message;

  @JsonKey(defaultValue: 200, name: "status")
  final int statusCode;

  @JsonKey(defaultValue: null, name: "errorCode")
  final int? errorCode;

  ApiResponseDto({
    required this.ok,
    required this.message,
    required this.statusCode,
    this.errorCode,
  });

  String toJson() => jsonEncode(_$ApiResponseDtoToJson(this));

  factory ApiResponseDto.fromJson(String json) {
    try {
      final decodedObject = jsonDecode(json);
      return _$ApiResponseDtoFromJson(decodedObject);
    } catch (e) {
      Logger.error(message: 'JsonDecode Error: ${e.toString()}');
      return ApiResponseDto(
          ok: false,
          message: 'JsonDecode Error ${e.toString()}',
          statusCode: 0,
          errorCode: 422);
    }
  }

  @override
  String toString() {
    return 'ApiResponseDto ok: $ok, message: $message, data: $statusCode, status: $errorCode';
  }
}
