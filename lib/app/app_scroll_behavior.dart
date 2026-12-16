import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Lets mouse and trackpad drag scrollables, as touch does on mobile.
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    ...super.dragDevices,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}
