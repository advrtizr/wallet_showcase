import 'dart:convert';

abstract class PrettyJsonUtil {
  static String prettyJson(dynamic json) {
    JsonEncoder encoder = JsonEncoder.withIndent('  ');
    String prettyJson = encoder.convert(json);
    return prettyJson;
  }
}
