import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_theme.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  TopBar({
    this.leading,
    this.trailing,
    this.title,
    this.titleIcon,
    this.isUnderlined = true,
    this.margin,
    this.padding = const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
  });

  final Widget? leading;
  final Widget? trailing;
  final String? title;
  final Widget? titleIcon;
  final bool isUnderlined;
  final EdgeInsets? margin;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SafeArea(
      child: Container(
        margin: margin != null
            ? margin
            : EdgeInsets.only(bottom: isUnderlined ? 16.0 : 0.0),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border(
              bottom: BorderSide(
                  width: 1.0,
                  color: isUnderlined
                      ? colors.borderPrimary
                      : Colors.transparent)),
        ),
        child: Padding(
          padding: padding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: leading ?? SizedBox(),
                ),
              ),

              /// Title.
              Expanded(
                flex: 4,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    titleIcon != null
                        ? Padding(
                            padding: const EdgeInsets.only(right: 16.0),
                            child: titleIcon,
                          )
                        : SizedBox(),
                    Text(title ?? '',
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        )),
                  ],
                ),
              ),

              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: trailing ?? SizedBox(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(0, 40.0);
}
