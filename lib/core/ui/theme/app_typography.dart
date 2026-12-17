import 'package:material_ui/material_ui.dart';

abstract final class AppTypography {
  static const fontFamily = 'Poppins';

  /// Bundled font, so web and mobile render the same glyphs offline.
  static TextTheme textTheme(TextTheme base) {
    return base
        .apply(fontFamily: fontFamily)
        .copyWith(
          displaySmall: base.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
          headlineMedium: base.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
          titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        );
  }
}
