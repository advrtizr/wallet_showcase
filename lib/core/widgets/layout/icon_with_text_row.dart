import 'package:flutter/material.dart';
import 'package:justpay/core/widgets/display/circle_icon_container.dart';

/// Layout widget that has CircleIconContainer on the left, title & text on the right
class IconWithTextRow extends StatelessWidget {
  final IconData iconData;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final double iconRightPadding;
  final String? title;
  final TextStyle? titleStyle;
  final String? text;
  final TextStyle? textStyle;
  final double? titleBottomPadding;

  IconWithTextRow({
    required this.iconData,
    this.iconColor,
    this.iconBackgroundColor,
    required this.iconRightPadding,
    this.title,
    this.titleStyle,
    this.text,
    this.textStyle,
    this.titleBottomPadding,
    Key? key,
  }) : super(key: key) {
    /// If title != null, titleStyle can't be null.
    assert(title == null && titleStyle == null ||
        title == null && titleStyle != null ||
        title != null && titleStyle != null);

    /// If text != null, textStyle can't be null.
    assert(text == null && textStyle == null ||
        text == null && textStyle != null ||
        text != null && textStyle != null);

    /// If both title & text != null, titleBottomPadding can't be null
    assert(
      title == null && text == null && titleBottomPadding == null ||
          title == null && text == null && titleBottomPadding != null ||
          title != null && text == null && titleBottomPadding == null ||
          title != null && text == null && titleBottomPadding != null ||
          title == null && text != null && titleBottomPadding == null ||
          title == null && text != null && titleBottomPadding != null ||
          title != null && text != null && titleBottomPadding != null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(right: iconRightPadding),
          child: CircleIconContainer(
            iconData: iconData,
            iconColor: iconColor,
            backgroundColor: iconBackgroundColor,
          ),
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null)
                Padding(
                  padding: EdgeInsets.only(bottom: titleBottomPadding ?? 0),
                  child: Text(
                    title!,
                    style: titleStyle,
                  ),
                ),
              if (text != null) Text(text!, style: textStyle),
            ],
          ),
        )
      ],
    );
  }
}
