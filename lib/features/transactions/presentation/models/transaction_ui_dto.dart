import 'package:flutter/material.dart';

class TransactionUIDto {
  final String title;
  final IconData icon;
  final TextStyle? amountTextStyle;
  final String? amountSign;
  final Color? color;
  String? destination;

  TransactionUIDto({
    required this.title,
    required this.icon,
    this.amountTextStyle,
    this.amountSign,
    this.color,
    this.destination,
  });
}
