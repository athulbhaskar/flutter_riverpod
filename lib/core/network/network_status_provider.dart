import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NetworkStatus { connected, disconnected }

class NetworkStatusNotifier extends StateNotifier<NetworkStatus> {
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  NetworkStatusNotifier() : super(NetworkStatus.disconnected) {
    _subscription = Connectivity().onConnectivityChanged.listen(_updateStatus);
    _checkInitialStatus();
  }

  void _updateStatus(List<ConnectivityResult> results) {
    state = results.contains(ConnectivityResult.none) 
        ? NetworkStatus.disconnected 
        : NetworkStatus.connected;
  }

  Future<void> _checkInitialStatus() async {
    final results = await Connectivity().checkConnectivity();
    _updateStatus(results);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final networkStatusProvider = StateNotifierProvider<NetworkStatusNotifier, NetworkStatus>(
  (ref) => NetworkStatusNotifier(),
);