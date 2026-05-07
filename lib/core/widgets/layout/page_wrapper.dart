import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_theme.dart';

class PageWrapper extends StatelessWidget {
  final Widget? header;
  final Widget? title;
  final Widget body;
  final Widget? bottomNavigationBar;

  const PageWrapper({
    this.header,
    this.title,
    required this.body,
    this.bottomNavigationBar,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: kVerticalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header ?? SizedBox(),
              title ?? SizedBox(),
              body,
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
