import 'dart:convert';

class RecipientDto {
  final String fullName;
  final String initials;
  final String phoneNumber;
  final List<int> avatar;
  final String ota;

  bool get isOta => ota.isNotEmpty;

  RecipientDto({
    this.fullName = '',
    this.initials = '',
    this.phoneNumber = '',
    this.avatar = const [],
    this.ota = '',
  });

  Map<String, dynamic> toJson() => {
        'fullname': fullName,
        'initials': initials,
        'phoneNumber': phoneNumber,
        'avatar': base64UrlEncode(avatar),
        'ota': ota,
      };

  factory RecipientDto.fromJson(Map<String, dynamic> json) => RecipientDto(
        fullName: json['fullname'],
        initials: json['initials'],
        phoneNumber: json['phoneNumber'],
        avatar: base64Url.decode(json['avatar']),
        ota: json['ota'],
      );
}
