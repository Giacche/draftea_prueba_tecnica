import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

/// Pure filtering used by the search: name or number, optionally restricted
/// to a set of ids (a type).
abstract final class PokemonFilter {
  static List<PokemonSummary> apply(
    List<PokemonSummary> source, {
    String query = '',
    Set<int>? ids,
  }) {
    final text = query.trim().toLowerCase().replaceFirst('#', '');
    final digits = RegExp(r'^\d+$').hasMatch(text)
        ? text.replaceFirst(RegExp('^0+'), '')
        : null;

    bool matches(PokemonSummary p) {
      if (ids != null && !ids.contains(p.id)) return false;
      if (text.isEmpty) return true;
      if (digits != null) return p.id.toString().startsWith(digits);
      return p.name.contains(text);
    }

    return source.where(matches).toList();
  }
}
