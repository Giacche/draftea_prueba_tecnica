import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

/// Lets mouse and trackpad drag scrollables, as touch does on mobile.
class AppScrollBehavior extends MaterialScrollBehavior {
  const new();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    ...super.dragDevices,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}
