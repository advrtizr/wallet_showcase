import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:justpay/features/receive/domain/entities/payment_request_entity.dart';

part 'payment_request_data.g.dart';

@JsonSerializable()
class PaymentRequestData {
  @JsonKey(name: 'expiresAt')
  final String expiresAt;
  @JsonKey(name: 'invoice')
  final String invoiceBase64;

  const PaymentRequestData({
    required this.expiresAt,
    required this.invoiceBase64,
  });

  factory PaymentRequestData.fromBase64(String base64Str) {
    final List<int> decodedPRequest = base64.decode(base64Str);
    final String pRequestJson = utf8.decode(decodedPRequest);
    return PaymentRequestData.fromJson(json.decode(pRequestJson));
  }

  factory PaymentRequestData.fromPaymentRequestEntity(
    PaymentRequestEntity entity,
  ) {
    return PaymentRequestData(
      expiresAt: entity.expiresAt,
      invoiceBase64: entity.invoiceBase64,
    );
  }

  String toBase64() {
    return base64.encode(utf8.encode(json.encode(toJson())));
  }

  factory PaymentRequestData.fromJson(Map<String, dynamic>? json) =>
      _$PaymentRequestDataFromJson(json!);

  Map<String, dynamic> toJson() => _$PaymentRequestDataToJson(this);

  static String? stripOTA(String? address) {
    if (address == null || address.isEmpty) {
      return null;
    }
    if (address.length <= 10) {
      return address;
    }
    return '${address.substring(0, 5)}...${address.substring(address.length - 5)}';
  }

  @override
  String toString() {
    return 'PaymentRequestDto: {invoiceBase64: $invoiceBase64, expiresAt: $expiresAt}';
  }
}
