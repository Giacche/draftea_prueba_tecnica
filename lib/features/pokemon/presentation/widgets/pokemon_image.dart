import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pokedex_app/core/ui/widgets/skeleton.dart';

class PokemonImage extends StatelessWidget {
  const PokemonImage({
    required this.url,
    this.cacheWidth = 300,
    this.fit = BoxFit.contain,
    super.key,
  });

  final String url;

  /// Decoded width in pixels; keeps thumbnails light in memory.
  final int cacheWidth;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 150),
      placeholder: (context, url) => const SkeletonBox(),
      errorWidget: (context, url, error) => Icon(
        Icons.catching_pokemon_rounded,
        size: 48,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
  }
}
