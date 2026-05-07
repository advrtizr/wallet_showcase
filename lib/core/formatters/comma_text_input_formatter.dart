import 'package:flutter/services.dart';

class CommaTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String truncated = newValue.text;
    TextSelection newSelection = newValue.selection;

    if (newValue.text.contains(",")) {
      truncated = newValue.text.replaceFirst(RegExp(','), '.');
      List<String> elements = truncated.split(".");
      if (elements.length > 2) {
        return TextEditingValue(
          text: oldValue.text,
          selection: newSelection,
        );
      }
      if (elements[0].isEmpty) {
        return TextEditingValue(
          text: oldValue.text,
          selection: newSelection,
        );
      }
      return TextEditingValue(
        text: truncated,
        selection: newSelection,
      );
    }
    return TextEditingValue(
      text: truncated,
      selection: newSelection,
    );
  }
}
