import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';

class PokemonImage extends StatelessWidget {
  const new({
    required this.url,
    this.cacheWidth = 300,
    this.fit = BoxFit.contain,
    this.showPlaceholder = true,
    super.key,
  });

  final String url;

  /// Decoded width in pixels; keeps thumbnails light in memory.
  final int cacheWidth;
  final BoxFit fit;

  /// Colored panels (cards, hero) already give feedback, and a gray block on
  /// top of them looks broken.
  final bool showPlaceholder;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 150),
      // The default 1s fade-out keeps the placeholder visible behind the image.
      fadeOutDuration: Duration.zero,
      placeholder: (context, url) =>
          showPlaceholder ? const SkeletonBox() : const SizedBox.shrink(),
      errorWidget: (context, url, error) => Icon(
        Icons.catching_pokemon_rounded,
        size: 48,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
  }
}
