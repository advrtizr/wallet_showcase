import 'package:intl/intl.dart';

class CurrencyFormatUtil {
  static String _formatFractions(double value) {
    String rightPart = value.toString().split('.').last;
    String fractionFormatter = '';

    bool endsOnZero = rightPart.length == 2 && rightPart[1] == '0';

    bool willBeRounded =
        rightPart.length > 2 && rightPart.substring(0, 3) == '999';

    if (rightPart.length == 1 || endsOnZero || willBeRounded) {
      return fractionFormatter += '#,##0.0';
    }
    return fractionFormatter += '#,##0.00';
  }

  static String format(double? value) {
    value ??= 0.0;
    bool withFraction = value % 1 != 0;

    String pattern = withFraction ? _formatFractions(value) : "#,###";

    NumberFormat numberFormatter = NumberFormat(pattern, "en_US");
    return numberFormatter.format(value).replaceAll(',', ' ');
  }

  static double parse(String? value) {
    if (value == null || value.isEmpty) {
      return 0.0;
    }

    NumberFormat numberFormatter = NumberFormat();
    return numberFormatter.parse(value) as double;
  }
}
