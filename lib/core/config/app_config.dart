/// Build-time configuration. Every value has a sensible default so that a
/// plain `flutter run` works; override with `--dart-define` when needed.
abstract final class AppConfig {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://pokeapi.co/api/v2',
  );

  static const spriteBaseUrl = String.fromEnvironment(
    'SPRITE_BASE_URL',
    defaultValue:
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/'
        'sprites/pokemon/other/official-artwork',
  );

  static const connectTimeout = Duration(
    seconds: int.fromEnvironment('CONNECT_TIMEOUT', defaultValue: 10),
  );

  static const receiveTimeout = Duration(
    seconds: int.fromEnvironment('RECEIVE_TIMEOUT', defaultValue: 10),
  );

  /// Debug builds print full response bodies; disable with
  /// `--dart-define=LOG_HTTP_BODY=false`.
  static const logHttpBody = bool.fromEnvironment(
    'LOG_HTTP_BODY',
    defaultValue: true,
  );

  /// Shortest time the list shows its refreshing state.
  static const minRefreshDuration = Duration(milliseconds: 700);

  static const pageSize = 20;

  /// How long cached details are considered fresh.
  static const cacheTtl = Duration(hours: 24);
}
