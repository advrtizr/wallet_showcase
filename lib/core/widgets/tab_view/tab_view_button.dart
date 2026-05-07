import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/widgets/tab_view/tab_view_button_ui_util.dart';

enum TabViewButtonState { previous, current, next }

class TabViewButton extends StatelessWidget {
  final String text;
  final int buttonIndex;
  final PageController pageController;
  final Function onPressed;

  TabViewButton({
    required this.text,
    required this.buttonIndex,
    required this.pageController,
    required this.onPressed,
    Key? key,
  }) : super(key: key) {
    _init();
  }

  late final ValueNotifier<int> _pageNotifier;

  void _init() {
    _pageNotifier = ValueNotifier<int>(0);
    pageController.addListener(() {
      _pageNotifier.value = pageController.page!.round();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onPressed(),
      child: ValueListenableBuilder(
        valueListenable: _pageNotifier,
        builder: (context, value, child) {
          TabViewButtonState buttonState =
              TabViewButtonUIUtil.currentIndexToButtonState(
                  buttonIndex, _pageNotifier.value);
          return Container(
            width: MediaQuery.of(context).size.width / 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: AppTextStyles.smallButton.copyWith(
                      color: TabViewButtonUIUtil.getTextColor(
                          context, buttonState),
                      fontWeight: buttonState == TabViewButtonState.current
                          ? FontWeight.w600
                          : FontWeight.w300),
                ),
                const SizedBox(height: 8),
                Divider(
                  thickness: 4,
                  color: TabViewButtonUIUtil.getUnderlineColor(
                      context, buttonState),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
