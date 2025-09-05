import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

enum NetworkStatus { online, offline, unknown }

enum ConnectionType { wifi, mobile, ethernet, bluetooth, vpn, other, none }

class NetworkInfo {
  final NetworkStatus status;
  final ConnectionType connectionType;
  final DateTime lastChecked;
  final bool isInternetReachable;

  const NetworkInfo({
    required this.status,
    required this.connectionType,
    required this.lastChecked,
    required this.isInternetReachable,
  });

  @override
  String toString() {
    return 'NetworkInfo(status: $status, connectionType: $connectionType, '
        'lastChecked: $lastChecked, isInternetReachable: $isInternetReachable)';
  }
}

class NetworkStatusService {
  static final NetworkStatusService _instance =
      NetworkStatusService._internal();
  factory NetworkStatusService() => _instance;
  NetworkStatusService._internal();

  final Connectivity _connectivity = Connectivity();
  final StreamController<NetworkInfo> _networkStatusController =
      StreamController<NetworkInfo>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  Timer? _periodicCheckTimer;

  NetworkInfo? _lastNetworkInfo;
  bool _isInitialized = false;

  // Public stream for listening to network status changes
  Stream<NetworkInfo> get networkStatusStream =>
      _networkStatusController.stream;

  // Get current network status
  NetworkInfo? get currentStatus => _lastNetworkInfo;

  // Check if currently online
  bool get isOnline => _lastNetworkInfo?.status == NetworkStatus.online;

  // Check if currently offline
  bool get isOffline => _lastNetworkInfo?.status == NetworkStatus.offline;

  /// Initialize the network status service
  /// [enablePeriodicChecks] - Enable periodic internet reachability checks
  /// [checkInterval] - Interval for periodic checks (default: 30 seconds)
  Future<void> initialize({
    bool enablePeriodicChecks = true,
    Duration checkInterval = const Duration(seconds: 30),
  }) async {
    if (_isInitialized) return;

    try {
      // Get initial connectivity status
      await _updateNetworkStatus();

      // Listen to connectivity changes
      _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
        _onConnectivityChanged,
      );

      // Enable periodic checks if requested
      if (enablePeriodicChecks) {
        _startPeriodicChecks(checkInterval);
      }

      _isInitialized = true;

      if (kDebugMode) {
        print('NetworkStatusService initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing NetworkStatusService: $e');
      }
      rethrow;
    }
  }

  /// Manually refresh network status
  Future<NetworkInfo> refreshStatus() async {
    await _updateNetworkStatus();
    return _lastNetworkInfo!;
  }

  /// Start periodic network checks
  void _startPeriodicChecks(Duration interval) {
    _periodicCheckTimer?.cancel();
    _periodicCheckTimer = Timer.periodic(interval, (_) async {
      if (_lastNetworkInfo?.status == NetworkStatus.online) {
        await _updateNetworkStatus();
      }
    });
  }

  /// Handle connectivity changes
  void _onConnectivityChanged(List<ConnectivityResult> results) async {
    await _updateNetworkStatus();
  }

  /// Update network status and notify listeners
  Future<void> _updateNetworkStatus() async {
    try {
      final connectivityResults = await _connectivity.checkConnectivity();
      final connectionType = _mapConnectivityResult(connectivityResults);
      final isInternetReachable = await _checkInternetReachability();

      final status = _determineNetworkStatus(
        connectionType,
        isInternetReachable,
      );

      final networkInfo = NetworkInfo(
        status: status,
        connectionType: connectionType,
        lastChecked: DateTime.now(),
        isInternetReachable: isInternetReachable,
      );

      // Only notify if status changed
      if (_hasNetworkStatusChanged(networkInfo)) {
        _lastNetworkInfo = networkInfo;
        _networkStatusController.add(networkInfo);

        if (kDebugMode) {
          print('Network status updated: $networkInfo');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating network status: $e');
      }

      final errorInfo = NetworkInfo(
        status: NetworkStatus.unknown,
        connectionType: ConnectionType.none,
        lastChecked: DateTime.now(),
        isInternetReachable: false,
      );

      _lastNetworkInfo = errorInfo;
      _networkStatusController.add(errorInfo);
    }
  }

  /// Check if network status has changed
  bool _hasNetworkStatusChanged(NetworkInfo newInfo) {
    if (_lastNetworkInfo == null) return true;

    return _lastNetworkInfo!.status != newInfo.status ||
        _lastNetworkInfo!.connectionType != newInfo.connectionType ||
        _lastNetworkInfo!.isInternetReachable != newInfo.isInternetReachable;
  }

  /// Map ConnectivityResult to ConnectionType
  ConnectionType _mapConnectivityResult(List<ConnectivityResult> results) {
    if (results.isEmpty) return ConnectionType.none;

    // Handle multiple connections - prioritize by reliability
    if (results.contains(ConnectivityResult.ethernet)) {
      return ConnectionType.ethernet;
    } else if (results.contains(ConnectivityResult.wifi)) {
      return ConnectionType.wifi;
    } else if (results.contains(ConnectivityResult.mobile)) {
      return ConnectionType.mobile;
    } else if (results.contains(ConnectivityResult.bluetooth)) {
      return ConnectionType.bluetooth;
    } else if (results.contains(ConnectivityResult.vpn)) {
      return ConnectionType.vpn;
    } else if (results.contains(ConnectivityResult.other)) {
      return ConnectionType.other;
    } else {
      return ConnectionType.none;
    }
  }

  /// Determine network status based on connection type and internet reachability
  NetworkStatus _determineNetworkStatus(
    ConnectionType connectionType,
    bool isInternetReachable,
  ) {
    if (connectionType == ConnectionType.none) {
      return NetworkStatus.offline;
    }

    return isInternetReachable ? NetworkStatus.online : NetworkStatus.offline;
  }

  /// Check internet reachability by attempting to connect to reliable hosts
  Future<bool> _checkInternetReachability() async {
    const hosts = ['google.com', 'cloudflare.com', '8.8.8.8'];

    for (final host in hosts) {
      try {
        final result = await InternetAddress.lookup(
          host,
        ).timeout(const Duration(seconds: 5));

        if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
          return true;
        }
      } catch (e) {
        // Continue to next host
        continue;
      }
    }

    return false;
  }

  /// Wait for network to become available
  /// Returns true if network becomes available within timeout
  Future<bool> waitForNetwork({
    Duration timeout = const Duration(seconds: 30),
  }) async {
    if (isOnline) return true;

    final completer = Completer<bool>();
    late StreamSubscription subscription;

    subscription = networkStatusStream.listen((info) {
      if (info.status == NetworkStatus.online) {
        subscription.cancel();
        if (!completer.isCompleted) {
          completer.complete(true);
        }
      }
    });

    // Set timeout
    Timer(timeout, () {
      subscription.cancel();
      if (!completer.isCompleted) {
        completer.complete(false);
      }
    });

    return completer.future;
  }

  /// Dispose resources
  void dispose() {
    _connectivitySubscription?.cancel();
    _periodicCheckTimer?.cancel();
    _networkStatusController.close();
    _isInitialized = false;

    if (kDebugMode) {
      print('NetworkStatusService disposed');
    }
  }
}

// Extension for easy access to network status
extension NetworkStatusExtension on NetworkInfo {
  bool get hasConnection => connectionType != ConnectionType.none;
  bool get isWifi => connectionType == ConnectionType.wifi;
  bool get isMobile => connectionType == ConnectionType.mobile;
  bool get isEthernet => connectionType == ConnectionType.ethernet;

  String get statusMessage {
    switch (status) {
      case NetworkStatus.online:
        return 'Connected to ${connectionType.name}';
      case NetworkStatus.offline:
        return hasConnection ? 'No internet access' : 'No connection';
      case NetworkStatus.unknown:
        return 'Network status unknown';
    }
  }
}
