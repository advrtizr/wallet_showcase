// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_request_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentRequestData _$PaymentRequestDataFromJson(Map<String, dynamic> json) =>
    PaymentRequestData(
      expiresAt: json['expiresAt'] as String,
      invoiceBase64: json['invoice'] as String,
    );

Map<String, dynamic> _$PaymentRequestDataToJson(PaymentRequestData instance) =>
    <String, dynamic>{
      'expiresAt': instance.expiresAt,
      'invoice': instance.invoiceBase64,
    };
