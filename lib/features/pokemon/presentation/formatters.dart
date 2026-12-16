/// `special-attack` -> `Special Attack`.
String formatName(String raw) {
  return raw
      .split('-')
      .where((part) => part.isNotEmpty)
      .map((part) => part[0].toUpperCase() + part.substring(1))
      .join(' ');
}

/// `25` -> `#025`.
String formatNumber(int id) => '#${id.toString().padLeft(3, '0')}';
