import 'dart:async';

import 'package:clover/clover.dart';
import 'package:logging/logging.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wifi_manager/wifi_manager.dart';
import 'package:wifi_manager_example/models.dart';
import 'package:wifi_manager_example/util.dart';

final class HomeViewModel extends ViewModel {
  final WifiManager _wifiManager;

  bool _enabled;
  List<WifiConfigurationValue> _configuredNetworks;
  WifiInfoValue? _connectionInfo;
  DhcpInfoValue? _dhcpInfo;

  late final StreamSubscription _stateChangedSubscription;
  late final StreamSubscription _networkStateChangedSubscription;
  late final StreamSubscription _rssiChangedSubscription;

  Logger get logger => Logger('WifiViewModel');

  bool get enabled => _enabled;
  List<WifiConfigurationValue> get configuredNetworks => _configuredNetworks;
  WifiInfoValue? get connectionInfo => _connectionInfo;
  DhcpInfoValue? get dhcpInfo => _dhcpInfo;

  HomeViewModel()
    : _wifiManager = WifiManager(),
      _enabled = false,
      _configuredNetworks = [],
      _connectionInfo = null,
      _dhcpInfo = null {
    _initialize();
  }

  void _initialize() async {
    _stateChangedSubscription = _wifiManager.stateChanged.listen((event) {
      logger.info('stateChanged: ${event.state}');
      _enabled = event.state == WifiState.enabled;
      notifyListeners();
    });
    _networkStateChangedSubscription = _wifiManager.networkStateChanged.listen((
      event,
    ) async {
      logger.info('networkStateChanged');
      _connectionInfo = await _getConnectionInfo();
      _dhcpInfo = await _getDhcpInfo();
      notifyListeners();
    });
    _rssiChangedSubscription = _wifiManager.rssiChanged.listen((event) {
      logger.info('rssiChanged: ${event.rssi}');
    });
    var isGranted = await Permission.locationWhenInUse.isGranted;
    if (!isGranted) {
      final status = await Permission.locationWhenInUse.request();
      isGranted = status == PermissionStatus.granted;
    }
    if (!isGranted) {
      return;
    }
    _enabled = await _wifiManager.isWifiEnabled();
    _configuredNetworks = await _getConfiguredNetworks();
    _connectionInfo = await _getConnectionInfo();
    _dhcpInfo = await _getDhcpInfo();
    notifyListeners();
  }

  @override
  void dispose() {
    _stateChangedSubscription.cancel();
    _networkStateChangedSubscription.cancel();
    _rssiChangedSubscription.cancel();
    super.dispose();
  }

  Future<void> enable(bool value) => _wifiManager.setWifiEnabled(value);

  Future<void> enableNetwork(int netId) async {
    await _wifiManager.enableNetwork(netId, true);
  }

  Future<void> disconnect(int netId) async {
    await _wifiManager.disconnect();
  }

  Future<List<WifiConfigurationValue>> _getConfiguredNetworks() async {
    final configuredNetworks = await _wifiManager.getConfiguredNetworks();
    final models = <WifiConfigurationValue>[];
    for (var network in configuredNetworks) {
      final networkId = await network.getNetworkId();
      final ssid = await network.getSSID();
      final status = await network.getStatus();
      final any = models.any((item) => item.networkId == networkId);
      if (any) {
        continue;
      }
      final model = WifiConfigurationValue(
        networkId: networkId,
        ssid: ssid,
        status: status,
      );
      models.add(model);
    }
    return models;
  }

  Future<WifiInfoValue> _getConnectionInfo() async {
    final connectionInfo = await _wifiManager.getConnectionInfo();
    final networkId = await connectionInfo.getNetworkId();
    final ssid = await connectionInfo.getSSID();
    final hiddenSSID = await connectionInfo.getHiddenSSID();
    final bssid = await connectionInfo.getBSSID();
    final macAddress = await connectionInfo.getMacAddress();
    final ipAddress = await connectionInfo.getIpAddress();
    final linkSpeed = await connectionInfo.getLinkSpeed();
    final frequency = await connectionInfo.getFrequency();
    final rssi = await connectionInfo.getRssi();
    return WifiInfoValue(
      networkId: networkId,
      ssid: ssid,
      hiddenSSID: hiddenSSID,
      bssid: bssid,
      macAddress: macAddress,
      ipAddress: ipAddress.ipv4,
      linkSpeed: linkSpeed,
      frequency: frequency,
      rssi: rssi,
    );
  }

  Future<DhcpInfoValue> _getDhcpInfo() async {
    final dhcpInfo = await _wifiManager.getDhcpInfo();
    final ipAddress = await dhcpInfo.getIpAddress();
    final netmask = await dhcpInfo.getNetmask();
    final gateway = await dhcpInfo.getGateway();
    final dns1 = await dhcpInfo.getDNS1();
    final dns2 = await dhcpInfo.getDNS2();
    return DhcpInfoValue(
      ipAddress: ipAddress.ipv4,
      netmask: netmask.ipv4,
      gateway: gateway.ipv4,
      dns1: dns1.ipv4,
      dns2: dns2.ipv4,
    );
  }
}
