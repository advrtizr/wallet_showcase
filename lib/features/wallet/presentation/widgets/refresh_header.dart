import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/animated/refresher/pull_to_refresh.dart';

class RefreshHeader extends StatefulWidget {
  const RefreshHeader({Key? key}) : super(key: key);

  @override
  State<RefreshHeader> createState() => _RefreshHeaderState();
}

class _RefreshHeaderState extends State<RefreshHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> animation;
  final _duration = const Duration(seconds: 1);
  final _curve = Curves.linear;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: _duration,
      vsync: this,
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: _curve,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomHeader(
      onModeChange: (status) async {
        if (status == RefreshStatus.canRefresh) {
          await HapticFeedback.mediumImpact();
        } else if (status == RefreshStatus.completed) {
          // await HapticFeedback.heavyImpact();
        }
      },
      refreshStyle: RefreshStyle.Follow,
      builder: (BuildContext context, RefreshStatus? status) {
        if (status == RefreshStatus.idle && controller.isAnimating) {
          controller.stop();
        } else if (status == RefreshStatus.completed) {
          controller.animateTo(1.0, duration: _duration, curve: _curve);
        } else if (status == RefreshStatus.refreshing) {
          controller.repeat();
        }
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: RotationTransition(
            turns: animation,
            child: Center(
              child: Icon(
                AppIcons.refresh,
                size: 24,
                color: context.appColors.textPrimary,
              ),
            ),
          ),
        );
      },
    );
  }
}
