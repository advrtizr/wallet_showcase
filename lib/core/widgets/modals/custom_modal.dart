import 'package:flutter/material.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/buttons/button_icon.dart';

/// In all cases has permanent title + icon in its header.
/// Size is expandable and depends on content.
///
/// Should only be called by [CustomModal.show].
class CustomModal extends StatelessWidget {
  CustomModal({
    required this.icon,
    required this.title,
    required this.child,
    this.closable = false,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final bool closable;

  /// Wraps [showModalBottomSheet] with prefered settings.
  static void show(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget child,
    bool closeWithIcon = false,
    bool isDismissible = true,
    bool enableDrag = true,
    void Function()? onClosed,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: enableDrag, // Drag is locked.
      isScrollControlled: true, // Alows to expand modal.
      isDismissible: isDismissible,
      builder: ((_) => CustomModal(
            icon: icon,
            title: title,
            child: child,
            closable: closeWithIcon,
          )),
    ).then((_) {
      if (onClosed != null) {
        onClosed();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final onAccent = Theme.of(context).colorScheme.onPrimary;

    return Stack(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(
              bottom: 32, left: kHorizontalPadding, right: kHorizontalPadding),
          padding: const EdgeInsets.all(32.0),
          decoration: BoxDecoration(
            color: colors.accent,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Wrap(
                  direction: Axis.vertical,
                  spacing: 16.0,
                  children: [
                    Icon(icon, size: 32.0, color: onAccent),
                    Text(
                      title,
                      style: AppTextStyles.headline3.copyWith(color: onAccent),
                    ),
                  ],
                ),
              ),
              child,
            ],
          ),
        ),
        Visibility(
          visible: closable,
          child: Positioned(
            top: 16,
            right: 40.0,
            child: ButtonIcon(
              icon: Icons.close,
              color: colors.accentHover,
              iconSize: 24,
              tapPadding: const EdgeInsets.all(16),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ],
    );
  }
}
