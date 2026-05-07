import 'package:flutter/material.dart';

class RestrictUpScrollPhysics extends ScrollPhysics {
  /// Creates scroll physics that does not let the user scroll.
  const RestrictUpScrollPhysics({ScrollPhysics? parent})
      : super(parent: parent);

  @override
  RestrictUpScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return RestrictUpScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    return offset < 0 ? 0 : offset;
  }

  Simulation? createBallisticSimulation(
      ScrollMetrics position, double velocity) {
    return null;
  }

  @override
  bool shouldAcceptUserOffset(ScrollMetrics position) {
    return false;
  }

  @override
  bool get allowImplicitScrolling => false;
}
