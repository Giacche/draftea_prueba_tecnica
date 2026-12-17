import 'dart:async';

import 'package:pokedex_app/core/ui/image_palette.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Avoid decoding network images in widget tests.
  ImagePalette.override = (url, brightness) async => null;
  await testMain();
}
