import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// Derives a color scheme from an image so cards can wear the colors of the
/// Pokémon they show. Results are memoised per url and brightness.
abstract final class ImagePalette {
  static final _cache = <String, Future<ColorScheme?>>{};

  /// Tests replace it so no real image decoding or network happens.
  @visibleForTesting
  static Future<ColorScheme?> Function(String url, Brightness brightness)?
  override;

  static Future<ColorScheme?> schemeFor(String url, Brightness brightness) {
    final custom = override;
    if (custom != null) return custom(url, brightness);
    return _cache.putIfAbsent('$url|${brightness.name}', () async {
      try {
        return await ColorScheme.fromImageProvider(
          provider: ResizeImage(CachedNetworkImageProvider(url), width: 64),
          brightness: brightness,
        );
      } on Object catch (error) {
        // A missing sprite must never break the list: fall back to neutral.
        debugPrint('ImagePalette: $error');
        return null;
      }
    });
  }

  @visibleForTesting
  static void clearCache() => _cache.clear();
}
