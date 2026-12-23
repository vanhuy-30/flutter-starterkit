import 'package:connectivity_plus/connectivity_plus.dart';

/// Whether the device is connected to a network.
///
/// A network without internet access, such as a hotel Wi-Fi before the login,
/// counts as connected.
class NetworkInfo {
  final _connectivity = Connectivity();

  Future<bool> isConnected() async =>
      _hasNetwork(await _connectivity.checkConnectivity());

  /// Starts with the current state.
  Stream<bool> watchConnected() async* {
    yield await isConnected();
    yield* _connectivity.onConnectivityChanged.map(_hasNetwork);
  }

  static bool _hasNetwork(List<ConnectivityResult> results) =>
      results.any((result) => result != ConnectivityResult.none);
}
