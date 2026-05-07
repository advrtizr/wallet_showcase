import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:sprintf/sprintf.dart';

enum TextSize { XXSmall, XSmall, small, medium, large, XLarge }

/// Item text widget.
class ItemText extends StatelessWidget {
  /// Constructor params: @required [content], [color],
  /// [header] false by default, [bold] false by default.
  ItemText({
    required this.content,
    this.color,
    this.header = false,
    this.bold = false,
    this.capitalize = false,
    required this.size,
    this.align = TextAlign.center,
    this.maxLines = 1,
    this.params,
    this.lineHeight = 1.0,
  });

  final dynamic content;
  final Color? color;
  final bool header;
  final bool bold;
  final bool capitalize;
  final TextSize size;
  final int maxLines;
  final TextAlign align;
  final double lineHeight;
  final List<dynamic>? params;

  /// Method builds text style according to [header] and [bold] values.
  _buildStyle() {
    TextStyle style = _getSize();

    if (bold) {
      style = style.copyWith(
        fontWeight: FontWeight.w500,
      );
    }

    return style;
  }

  _getSize() {
    switch (size) {
      case TextSize.XXSmall:
        return gXXSmallTextStyle;
      case TextSize.XSmall:
        return gXSmallTextStyle;
      case TextSize.small:
        return gSmallTextStyle;
      case TextSize.medium:
        return gMediumTextStyle;
      case TextSize.large:
        return gLargeTextStyle;
      case TextSize.XLarge:
        return gXLargeTextStyle;
    }
  }

  _applyCapitalization(BuildContext context, String content) {
    content = AppLocalizations.of(context)!.translate(content);
    String? result = sprintf(content, params ?? []);
    if (capitalize) {
      result = result.toUpperCase();
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    // Text is wrapped with Flexible to make overflow worked.
    return content == null
        ? SizedBox()
        : Text(
            _applyCapitalization(context, '$content'),
            overflow: TextOverflow.ellipsis,
            maxLines: maxLines,
            textAlign: align,
            style: _buildStyle().copyWith(
              height: lineHeight,
              color: color,
            ),
          );
  }
}
