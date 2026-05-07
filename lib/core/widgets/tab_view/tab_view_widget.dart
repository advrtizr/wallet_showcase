import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';

class TabViewWidget extends StatelessWidget {
  final List<Widget> tabs;
  final List<Widget> pages;
  final PageController pageController;

  TabViewWidget({
    Key? key,
    required this.tabs,
    required this.pages,
    required this.pageController,
  }) : super(key: key) {
    assert(tabs.length > 0);
  }

  List<Widget> tabsWithSpaceBetween(List<Widget> tabs) {
    if (tabs.length == 1) return [tabs[0]];

    List<Widget> returnList = [];
    for (int i = 0; i < tabs.length; i++) {
      if (i == 0) {
        returnList.add(tabs[0]);
        continue;
      }
      returnList.add(const SizedBox(width: 16));
      returnList.add(tabs[i]);
    }
    return returnList;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                left: kHorizontalPadding,
                right: kHorizontalPadding,
                bottom: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: tabsWithSpaceBetween(tabs),
            ),
          ),
          Expanded(
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: pageController,
              children: pages,
            ),
          ),
        ],
      ),
    );
  }
}
