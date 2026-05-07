import 'package:flutter/material.dart';
import 'package:justpay/core/widgets/tab_view/tab_view_button.dart';
import 'package:justpay/core/theme/app_theme.dart';

abstract class TabViewButtonUIUtil {
  static TabViewButtonState currentIndexToButtonState(
      int buttonIndex, int currentIndex) {
    if (buttonIndex < currentIndex) return TabViewButtonState.previous;
    if (buttonIndex == currentIndex) return TabViewButtonState.current;
    return TabViewButtonState.next;
  }

  static Color getTextColor(
      BuildContext context, TabViewButtonState buttonState) {
    final colors = context.appColors;

    switch (buttonState) {
      case TabViewButtonState.previous:
        return colors.textPrimary;
      case TabViewButtonState.current:
        return colors.success;
      case TabViewButtonState.next:
        return colors.textPrimary.withOpacity(0.5);
    }
  }

  static Color getUnderlineColor(
      BuildContext context, TabViewButtonState buttonState) {
    final colors = context.appColors;

    switch (buttonState) {
      case TabViewButtonState.previous:
        return colors.textPrimary;
      case TabViewButtonState.current:
        return colors.success;
      case TabViewButtonState.next:
        return colors.surfaceSecondary;
    }
  }
}
