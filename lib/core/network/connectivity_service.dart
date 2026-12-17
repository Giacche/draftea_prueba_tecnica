import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

/// Hint about the device network. It says the radio is up, not that the API
/// answers, so the outcome of each request stays the source of truth; this
/// only lets the app recover as soon as a connection comes back.
abstract interface class ConnectivityService {
  /// Emits `true` when the device gains a connection and `false` when it
  /// loses it. Never emits the initial state.
  Stream<bool> get onlineChanges;
}

@LazySingleton(as: ConnectivityService)
class ConnectivityPlusService implements ConnectivityService {
  new() : _connectivity = Connectivity();

  final Connectivity _connectivity;

  @override
  Stream<bool> get onlineChanges => _connectivity.onConnectivityChanged
      .map((results) => results.any((r) => r != ConnectivityResult.none))
      .distinct();
}
