import 'dart:async';

import 'dhcp_info.dart';
import 'wifi_configuration.dart';
import 'wifi_info.dart';
import 'wifi_manager_api.dart';
import 'wifi_state.dart';

final class WifiManagerStateChangedEvent {
  final WifiState state;

  const WifiManagerStateChangedEvent(this.state);
}

final class WifiManagerNetworkStateChangedEvent {
  const WifiManagerNetworkStateChangedEvent();
}

final class WifiManagerNetworkIdsChangedEvent {
  const WifiManagerNetworkIdsChangedEvent();
}

final class WifiManagerRssiChangedEvent {
  final int rssi;

  const WifiManagerRssiChangedEvent(this.rssi);
}

abstract interface class WifiManager {
  factory WifiManager() => WifiManagerApi.instance;

  Stream<WifiManagerStateChangedEvent> get stateChanged;
  Stream<WifiManagerNetworkStateChangedEvent> get networkStateChanged;
  Stream<WifiManagerNetworkIdsChangedEvent> get networkIdsChanged;
  Stream<WifiManagerRssiChangedEvent> get rssiChanged;

  Future<int> addNetwork(WifiConfiguration config);
  Future<void> disableNetwork(int netId);
  Future<void> disconnect();
  Future<void> enableNetwork(int netId, bool attemptConnect);
  Future<List<WifiConfiguration>> getConfiguredNetworks();
  Future<WifiInfo> getConnectionInfo();
  Future<DhcpInfo> getDhcpInfo();
  Future<bool> isWifiEnabled();
  Future<void> setWifiEnabled(bool value);
}
