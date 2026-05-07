// ignore_for_file: must_be_immutable

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/main.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/widgets/display/circle_icon_container.dart';
import 'package:justpay/core/widgets/feedback/notification_bar_route.dart';

import 'package:justpay/core/theme/app_theme.dart';

const String NOTIFICATION_BAR_ROUTE_NAME = "/notificationBarRoute";

typedef void NotificationBarStatusCallback(NotificationBarStatus? status);
typedef void OnTap(NotificationBar notificationBar);
typedef void OnIconTap();

enum NotificationType { error, received, sent, info }

class NotificationTypeMapper {
  final NotificationType type;
  NotificationTypeMapper(this.type);

  static IconData iconData(NotificationType type) {
    switch (type) {
      case NotificationType.error:
        return AppIcons.cross;
      case NotificationType.info:
        return AppIcons.logo_decard;
      case NotificationType.sent:
        return AppIcons.sent;
      case NotificationType.received:
        return AppIcons.received;
    }
  }

  static Color color(BuildContext context, NotificationType type) {
    final colors = context.appColors;

    switch (type) {
      case NotificationType.error:
        return colors.danger;
      case NotificationType.info:
        return colors.accent;
      case NotificationType.sent:
        return colors.accent;
      case NotificationType.received:
        return colors.success;
    }
  }

  static Color iconColor(BuildContext context, NotificationType type) {
    final colors = context.appColors;

    switch (type) {
      case NotificationType.error:
        return colors.danger;
      case NotificationType.info:
        return colors.textPrimary;
      case NotificationType.sent:
        return colors.accent;
      case NotificationType.received:
        return colors.success;
    }
  }

  static Color iconBackgroundColor(
      BuildContext context, NotificationType type) {
    final colors = context.appColors;

    switch (type) {
      case NotificationType.error:
        return colors.dangerSurface;
      case NotificationType.info:
        return colors.accentSurface;
      case NotificationType.sent:
        return colors.accentSurface;
      case NotificationType.received:
        return colors.successSurface;
    }
  }
}

void sendNotification(BuildContext context,
    {String? text,
    required NotificationType type,
    required InAppNotificationBloc bloc}) {
  bloc.add(ShowFloatingNotification(
    NotificationBar(
      description: text,
      notificationType: type,
    ),
  ));
}

/// A highly customizable widget so you can notify your user when you fell like he needs a beautiful explanation.
class NotificationBar<T> extends StatefulWidget {
  NotificationBar({
    Key? key,
    NotificationType notificationType = NotificationType.info,
    String? title,
    String? description,
    IconData? icon,
    double? maxWidth,
    EdgeInsets margin = const EdgeInsets.symmetric(horizontal: 10.0),
    EdgeInsets padding =
        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    double borderRadius = 20.0,
    Color? borderColor,
    double borderWidth = 1.0,
    Color? backgroundColor,
    Color? leftBarIndicatorColor,
    List<BoxShadow>? boxShadows,
    Gradient? backgroundGradient,
    OnTap? onTap,
    OnIconTap? onIconTap,
    Duration? duration = notificationDuration,
    bool isDismissible = true,
    NotificationBarDismissDirection dismissDirection =
        NotificationBarDismissDirection.VERTICAL,
    bool showProgressIndicator = false,
    AnimationController? progressIndicatorController,
    Color? progressIndicatorBackgroundColor,
    NotificationBarPosition position = NotificationBarPosition.TOP,
    NotificationBarStyle notificationBarStyle = NotificationBarStyle.FLOATING,
    Curve forwardAnimationCurve = Curves.easeOutCirc,
    Curve reverseAnimationCurve = Curves.easeOutCirc,
    Duration animationDuration = const Duration(milliseconds: 400),
    NotificationBarStatusCallback? onStatusChanged,
    double barBlur = 0.0,
    bool blockBackgroundInteraction = false,
    double? routeBlur,
    Color? routeColor,
  })  : this.notificationType = notificationType,
        this.title = title,
        this.description = description,
        this.icon = icon,
        this.maxWidth = maxWidth,
        this.margin = margin,
        this.padding = padding,
        this.borderRadius = borderRadius,
        this.borderColor = borderColor,
        this.borderWidth = borderWidth,
        this.backgroundColor = backgroundColor,
        this.boxShadows = boxShadows,
        this.backgroundGradient = backgroundGradient,
        this.onTap = onTap,
        this.onBarTap = onIconTap,
        this.duration = duration,
        this.isDismissible = isDismissible,
        this.dismissDirection = dismissDirection,
        this.position = position,
        this.notificationBarStyle = notificationBarStyle,
        this.forwardAnimationCurve = forwardAnimationCurve,
        this.reverseAnimationCurve = reverseAnimationCurve,
        this.animationDuration = animationDuration,
        this.barBlur = barBlur,
        this.blockBackgroundInteraction = blockBackgroundInteraction,
        this.routeBlur = routeBlur,
        this.routeColor = routeColor,
        super(key: key) {
    this.onStatusChanged = onStatusChanged ?? (status) {};
  }

  NotificationType notificationType;

  /// A callback for you to listen to the different NotificationBar status
  NotificationBarStatusCallback? onStatusChanged;

  /// The title displayed to the user
  final String? title;

  /// The description that displayed below the title.
  final String? description;

  /// Process icon tap.
  final OnIconTap? onBarTap;

  /// Will be ignored if [backgroundGradient] is not null
  final Color? backgroundColor;

  /// [boxShadows] The shadows generated by NotificationBar. Leave it null if you don't want a shadow.
  /// You can use more than one if you feel the need.
  /// Check (this example)[https://github.com/flutter/flutter/blob/master/packages/flutter/lib/src/material/shadows.dart]
  final List<BoxShadow>? boxShadows;

  /// Makes [backgroundColor] be ignored.
  final Gradient? backgroundGradient;

  /// You can use any widget here, but I recommend [Icon] or [Image] as indication of what kind
  /// of message you are displaying. Other widgets may break the layout
  final IconData? icon;

  /// A callback that registers the user's click anywhere. An alternative to [mainButton]
  final OnTap? onTap;

  /// How long until NotificationBar will hide itself (be dismissed). To make it indefinite, leave it null.
  final Duration? duration;

  /// Determines if the user can swipe or click the overlay (if [routeBlur] > 0) to dismiss.
  /// It is recommended that you set [duration] != null if this is false.
  /// If the user swipes to dismiss or clicks the overlay, no value will be returned.
  final bool isDismissible;

  /// Used to limit NotificationBar width (usually on large screens)
  final double? maxWidth;

  /// Adds a custom margin to NotificationBar
  final EdgeInsets margin;

  /// Adds a custom padding to NotificationBar
  /// The default follows material design guide line
  final EdgeInsets padding;

  /// Adds a radius to all corners of NotificationBar. Best combined with [margin].
  /// I do not recommend using it with [showProgressIndicator] or [leftBarIndicatorColor].
  final double borderRadius;

  /// Adds a border to every side of NotificationBar
  /// I do not recommend using it with [showProgressIndicator] or [leftBarIndicatorColor].
  final Color? borderColor;

  /// Changes the width of the border if [borderColor] is specified
  final double borderWidth;

  /// NotificationBar can be based on [NotificationBarPosition.TOP] or on [NotificationBarPosition.BOTTOM] of your screen.
  /// [NotificationBarPosition.BOTTOM] is the default.
  final NotificationBarPosition position;

  /// [NotificationBarDismissDirection.VERTICAL] by default.
  /// Can also be [NotificationBarDismissDirection.HORIZONTAL] in which case both left and right dismiss are allowed.
  final NotificationBarDismissDirection dismissDirection;

  /// NotificationBar can be floating or be grounded to the edge of the screen.
  /// If grounded, I do not recommend using [margin] or [borderRadius]. [NotificationBarStyle.FLOATING] is the default
  /// If grounded, I do not recommend using a [backgroundColor] with transparency or [barBlur]
  final NotificationBarStyle notificationBarStyle;

  /// The [Curve] animation used when show() is called. [Curves.easeOut] is default
  final Curve forwardAnimationCurve;

  /// The [Curve] animation used when dismiss() is called. [Curves.fastOutSlowIn] is default
  final Curve reverseAnimationCurve;

  /// Use it to speed up or slow down the animation duration
  final Duration animationDuration;

  /// Default is 0.0. If different than 0.0, blurs only NotificationBar's background.
  /// To take effect, make sure your [backgroundColor] has some opacity.
  /// The greater the value, the greater the blur.
  final double barBlur;

  /// Determines if user can interact with the screen behind it
  /// If this is false, [routeBlur] and [routeColor] will be ignored
  final bool blockBackgroundInteraction;

  /// Default is 0.0. If different than 0.0, creates a blurred
  /// overlay that prevents the user from interacting with the screen.
  /// The greater the value, the greater the blur.
  /// It does not take effect if [blockBackgroundInteraction] is false
  final double? routeBlur;

  /// Default is [Colors.transparent]. Only takes effect if [routeBlur] > 0.0.
  /// Make sure you use a color with transparency here e.g. Colors.grey[600].withOpacity(0.2).
  /// It does not take effect if [blockBackgroundInteraction] is false
  final Color? routeColor;

  NotificationBarRoute<T?>? _notificationBarRoute;

  /// Show the notificationBar. Kicks in [NotificationBarStatus.IS_APPEARING] state followed by [NotificationBarStatus.SHOWING]
  Future<T?> show(BuildContext context) async {
    _notificationBarRoute = showNotificationBar<T>(
      context: context,
      notificationBar: this,
    ) as NotificationBarRoute<T?>?;

    return await notificationRouteObserver.navigator
        ?.push(_notificationBarRoute as Route<T>);
  }

  /// Dismisses the notificationBar causing is to return a future containing [result].
  /// When this future finishes, it is guaranteed that NotificationBar was dismissed.
  Future<T?> dismiss([T? result]) async {
    // If route was never initialized, do nothing
    if (_notificationBarRoute == null) {
      return null;
    }

    if (_notificationBarRoute!.isCurrent) {
      _notificationBarRoute!.navigator!.pop(result);
      return _notificationBarRoute!.completed;
    } else if (_notificationBarRoute!.isActive) {
      // removeRoute is called every time you dismiss a NotificationBar that is not the top route.
      // It will not animate back and listeners will not detect NotificationBarStatus.IS_HIDING or NotificationBarStatus.DISMISSED
      // To avoid this, always make sure that NotificationBar is the top route when it is being dismissed
      _notificationBarRoute!.navigator!.removeRoute(_notificationBarRoute!);
    }

    return null;
  }

  /// Checks if the notificationBar is visible
  bool isShowing() {
    return _notificationBarRoute?.currentStatus ==
        NotificationBarStatus.SHOWING;
  }

  /// Checks if the notificationBar is dismissed
  bool isDismissed() {
    return _notificationBarRoute?.currentStatus ==
        NotificationBarStatus.DISMISSED;
  }

  @override
  State createState() {
    return _NotificationBarState<T>();
  }
}

class _NotificationBarState<K extends Object?> extends State<NotificationBar>
    with TickerProviderStateMixin {
  late GlobalKey _backgroundBoxKey;
  NotificationBarStatus? currentStatus;
  late Completer<Size> _boxHeightCompleter;

  @override
  void initState() {
    super.initState();

    _backgroundBoxKey = GlobalKey();
    _boxHeightCompleter = Completer<Size>();

    _configureLeftBarFuture();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _configureLeftBarFuture() {
    SchedulerBinding.instance.addPostFrameCallback(
      (_) {
        final keyContext = _backgroundBoxKey.currentContext;

        if (keyContext != null) {
          final RenderBox box = keyContext.findRenderObject() as RenderBox;
          _boxHeightCompleter.complete(box.size);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SafeArea(
      minimum: widget.position == NotificationBarPosition.BOTTOM
          ? EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom)
          : EdgeInsets.only(top: MediaQuery.of(context).viewInsets.top),
      bottom: widget.position == NotificationBarPosition.BOTTOM,
      top: widget.position == NotificationBarPosition.TOP,
      left: false,
      right: false,
      child: Align(
        heightFactor: 1.0,
        child: Material(
          color: widget.notificationBarStyle == NotificationBarStyle.FLOATING
              ? Colors.transparent
              : (widget.backgroundColor ?? colors.background),
          child: _generateNotificationBar(context),
        ),
      ),
    );
  }

  Widget _generateNotificationBar(BuildContext context) {
    final colors = context.appColors;

    return GestureDetector(
      onTap: widget.onBarTap,
      child: Container(
        padding: widget.padding,
        margin: widget.margin,
        constraints: widget.maxWidth != null
            ? BoxConstraints(maxWidth: widget.maxWidth!)
            : null,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          color: widget.backgroundColor ?? colors.background,
          gradient: widget.backgroundGradient,
          boxShadow: widget.boxShadows,
          border: Border.all(
              color: NotificationTypeMapper.color(
                  context, widget.notificationType),
              width: widget.borderWidth),
        ),
        child: Row(
          children: [
            CircleIconContainer(
              iconData:
                  NotificationTypeMapper.iconData(widget.notificationType),
              iconColor: NotificationTypeMapper.iconColor(
                  context, widget.notificationType),
              backgroundColor: NotificationTypeMapper.iconBackgroundColor(
                  context, widget.notificationType),
            ),
            const SizedBox(width: 12.0),
            Flexible(
              child: Text(
                widget.description ?? '',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: NotificationTypeMapper.color(
                        context, widget.notificationType)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Indicates if notificationBar is going to start at the [TOP] or at the [BOTTOM]
enum NotificationBarPosition { TOP, BOTTOM }

/// Indicates if notificationBar will be attached to the edge of the screen or not
enum NotificationBarStyle { FLOATING, GROUNDED }

/// Indicates the direction in which it is possible to dismiss
/// If vertical, dismiss up will be allowed if [NotificationBarPosition.TOP]
/// If vertical, dismiss down will be allowed if [NotificationBarPosition.BOTTOM]
enum NotificationBarDismissDirection { HORIZONTAL, VERTICAL }

/// Indicates the animation status
/// [NotificationBarStatus.SHOWING] NotificationBar has stopped and the user can see it
/// [NotificationBarStatus.DISMISSED] NotificationBar has finished its mission and returned any pending values
/// [NotificationBarStatus.IS_APPEARING] NotificationBar is moving towards [NotificationBarStatus.SHOWING]
/// [NotificationBarStatus.IS_HIDING] NotificationBar is moving towards [] [NotificationBarStatus.DISMISSED]
enum NotificationBarStatus { SHOWING, DISMISSED, IS_APPEARING, IS_HIDING }
