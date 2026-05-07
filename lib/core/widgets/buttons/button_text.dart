import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_text_styles.dart';

class ButtonText extends StatelessWidget {
  final Function onPressed;
  final String text;
  final Color? color;
  final bool isEnabled;

  const ButtonText({
    required this.onPressed,
    required this.text,
    this.isEnabled = true,
    this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: !isEnabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onPressed(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            text,
            style: AppTextStyles.button.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
