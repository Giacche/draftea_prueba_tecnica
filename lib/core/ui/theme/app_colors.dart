import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const seed = Color(0xFFE53935);
  static const warning = Color(0xFFF9A825);

  static const _typeColors = <String, Color>{
    'normal': Color(0xFF9E9E8F),
    'fire': Color(0xFFF5762E),
    'water': Color(0xFF4A90E2),
    'electric': Color(0xFFF2C21A),
    'grass': Color(0xFF5DB354),
    'ice': Color(0xFF6EC6D9),
    'fighting': Color(0xFFC03028),
    'poison': Color(0xFF9B4FB8),
    'ground': Color(0xFFD1A64A),
    'flying': Color(0xFF8E9EE8),
    'psychic': Color(0xFFF2589C),
    'bug': Color(0xFF9DAF1E),
    'rock': Color(0xFFB09A38),
    'ghost': Color(0xFF6B5B9E),
    'dragon': Color(0xFF6F3FF5),
    'dark': Color(0xFF6B574A),
    'steel': Color(0xFFA8A8C0),
    'fairy': Color(0xFFEE99AC),
  };

  /// The 18 battle types, in the order used by the filter bar.
  static List<String> get types => _typeColors.keys.toList();

  static const _fallbackType = Color(0xFF8D8D8D);

  static Color forType(String type) => _typeColors[type] ?? _fallbackType;

  /// Readable foreground for text drawn over [background].
  static Color onColor(Color background) =>
      ThemeData.estimateBrightnessForColor(background) == Brightness.dark
      ? Colors.white
      : const Color(0xDD000000);

  /// Traffic-light scale for base stats: weak is warm, strong is cool.
  static Color forStat(int value) {
    if (value < 40) return const Color(0xFFE5533D);
    if (value < 70) return const Color(0xFFF5A623);
    if (value < 100) return const Color(0xFF5DB354);
    return const Color(0xFF1FA8A0);
  }
}

/// Theme-aware colors that do not fit in [ColorScheme].
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const new({
    required this.offlineBanner,
    required this.onOfflineBanner,
    required this.skeleton,
  });

  final Color offlineBanner;
  final Color onOfflineBanner;
  final Color skeleton;

  static const light = AppColorsExtension(
    offlineBanner: Color(0xFFFFF3CD),
    onOfflineBanner: Color(0xFF5C4400),
    skeleton: Color(0xFFE6E6E6),
  );

  static const dark = AppColorsExtension(
    offlineBanner: Color(0xFF4A3B00),
    onOfflineBanner: Color(0xFFFFE08A),
    skeleton: Color(0xFF3A3A3A),
  );

  @override
  AppColorsExtension copyWith({
    Color? offlineBanner,
    Color? onOfflineBanner,
    Color? skeleton,
  }) {
    return AppColorsExtension(
      offlineBanner: offlineBanner ?? this.offlineBanner,
      onOfflineBanner: onOfflineBanner ?? this.onOfflineBanner,
      skeleton: skeleton ?? this.skeleton,
    );
  }

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other == null) return this;
    return AppColorsExtension(
      offlineBanner: Color.lerp(offlineBanner, other.offlineBanner, t)!,
      onOfflineBanner: Color.lerp(onOfflineBanner, other.onOfflineBanner, t)!,
      skeleton: Color.lerp(skeleton, other.skeleton, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
