// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponseDto _$ApiResponseDtoFromJson(Map<String, dynamic> json) =>
    ApiResponseDto(
      ok: json['isSucceeded'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      statusCode: (json['status'] as num?)?.toInt() ?? 200,
      errorCode: (json['errorCode'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ApiResponseDtoToJson(ApiResponseDto instance) =>
    <String, dynamic>{
      'isSucceeded': instance.ok,
      'message': instance.message,
      'status': instance.statusCode,
      'errorCode': instance.errorCode,
    };
