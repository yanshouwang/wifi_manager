import 'dart:async';

import 'dhcp_info.dart';
import 'wifi_configuration.dart';
import 'wifi_configuration_status.dart';
import 'wifi_info.dart';
import 'wifi_manager.dart';
import 'wifi_manager_api.dart';
import 'wifi_manager_api.g.dart';
import 'wifi_state.dart';

final class WifiManagerImpl extends WifiManagerApi {
  final WifiManagerProxyApi api;

  late final StreamController<WifiManagerStateChangedEvent>
  _stateChangedController;
  late final StreamController<WifiManagerNetworkStateChangedEvent>
  _networkStateChangedController;
  late final StreamController<WifiManagerNetworkIdsChangedEvent>
  _networkIdsChangedController;
  late final StreamController<WifiManagerRssiChangedEvent>
  _rssiChangedController;
  WifiManagerStateChangedListenerProxyApi? _stateChangedListenerApi;
  WifiManagerNetworkStateChangedListenerProxyApi?
  _networkStateChangedListenerApi;
  WifiManagerNetworkIdsChangedListenerProxyApi? _networkIdsChangedListenerApi;
  WifiManagerRssiChangedListenerProxyApi? _rssiChangedListenerApi;

  WifiManagerImpl() : api = WifiManagerProxyApi.instance, super.impl() {
    _stateChangedController = StreamController.broadcast(
      onListen: () async {
        if (_stateChangedListenerApi != null) {
          throw ArgumentError('listenerApi is not null');
        }
        final listenerApi = WifiManagerStateChangedListenerProxyApi(
          onChanged: (_, state) {
            final event = WifiManagerStateChangedEvent(state.impl);
            _stateChangedController.add(event);
          },
        );
        _stateChangedListenerApi = listenerApi;
        await api.addStateChangedListener(listenerApi);
      },
      onCancel: () async {
        final listenerApi = ArgumentError.checkNotNull(
          _stateChangedListenerApi,
        );
        _stateChangedListenerApi = null;
        await api.removeStateChangedListener(listenerApi);
      },
    );
    _networkStateChangedController = StreamController.broadcast(
      onListen: () async {
        if (_networkStateChangedListenerApi != null) {
          throw ArgumentError('listenerApi is not null');
        }
        final listenerApi = WifiManagerNetworkStateChangedListenerProxyApi(
          onChanged: (_) {
            final event = WifiManagerNetworkStateChangedEvent();
            _networkStateChangedController.add(event);
          },
        );
        _networkStateChangedListenerApi = listenerApi;
        await api.addNetworkStateChangedListener(listenerApi);
      },
      onCancel: () async {
        final listenerApi = ArgumentError.checkNotNull(
          _networkStateChangedListenerApi,
        );
        _networkStateChangedListenerApi = null;
        await api.removeNetworkStateChangedListener(listenerApi);
      },
    );
    _networkIdsChangedController = StreamController.broadcast(
      onListen: () async {
        if (_networkIdsChangedListenerApi != null) {
          throw ArgumentError('listenerApi is not null');
        }
        final listenerApi = WifiManagerNetworkIdsChangedListenerProxyApi(
          onChanged: (_) {
            final event = WifiManagerNetworkIdsChangedEvent();
            _networkIdsChangedController.add(event);
          },
        );
        _networkIdsChangedListenerApi = listenerApi;
        await api.addNetworkIdsChangedListener(listenerApi);
      },
      onCancel: () async {
        final listenerApi = ArgumentError.checkNotNull(
          _networkIdsChangedListenerApi,
        );
        _networkIdsChangedListenerApi = null;
        await api.removeNetworkIdsChangedListener(listenerApi);
      },
    );
    _rssiChangedController = StreamController.broadcast(
      onListen: () async {
        if (_rssiChangedListenerApi != null) {
          throw ArgumentError('listenerApi is not null');
        }
        final listenerApi = WifiManagerRssiChangedListenerProxyApi(
          onChanged: (_, rssi) {
            final event = WifiManagerRssiChangedEvent(rssi);
            _rssiChangedController.add(event);
          },
        );
        _rssiChangedListenerApi = listenerApi;
        await api.addRssiChangedListener(listenerApi);
      },
      onCancel: () async {
        final listenerApi = ArgumentError.checkNotNull(_rssiChangedListenerApi);
        _rssiChangedListenerApi = null;
        await api.removeRssiChangedListener(listenerApi);
      },
    );
  }

  @override
  Stream<WifiManagerStateChangedEvent> get stateChanged =>
      _stateChangedController.stream;

  @override
  Stream<WifiManagerNetworkStateChangedEvent> get networkStateChanged =>
      _networkStateChangedController.stream;

  @override
  Stream<WifiManagerNetworkIdsChangedEvent> get networkIdsChanged =>
      _networkIdsChangedController.stream;

  @override
  Stream<WifiManagerRssiChangedEvent> get rssiChanged =>
      _rssiChangedController.stream;

  @override
  Future<int> addNetwork(WifiConfiguration config) async {
    final id = await api.addNetwork(config.api);
    if (id < 0) throw StateError('addNetwork failed, $id');
    return id;
  }

  @override
  Future<void> disableNetwork(int netId) async {
    final ok = await api.disableNetwork(netId);
    if (!ok) throw StateError('disableNetwork failed, $netId');
  }

  @override
  Future<void> disconnect() async {
    final ok = await api.disconnect();
    if (!ok) throw StateError('disconnect failed.');
  }

  @override
  Future<void> enableNetwork(int netId, bool attemptConnect) async {
    final ok = await api.enableNetwork(netId, attemptConnect);
    if (!ok) throw StateError('enableNetwork failed, $netId, $attemptConnect');
  }

  @override
  Future<List<WifiConfiguration>> getConfiguredNetworks() =>
      api.getConfiguredNetworks().then((e) => e.map((e1) => e1.impl).toList());

  @override
  Future<WifiInfo> getConnectionInfo() =>
      api.getConnectionInfo().then((e) => e.impl);

  @override
  Future<DhcpInfo> getDhcpInfo() => api.getDhcpInfo().then((e) => e.impl);

  @override
  Future<bool> isWifiEnabled() => api.isWifiEnabled();

  @override
  Future<void> setWifiEnabled(bool value) async {
    final ok = await api.setWifiEnabled(value);
    if (!ok) throw StateError('setWifiEnabled failed, $value');
  }
}

final class WifiConfigurationImpl extends WifiConfigurationApi {
  final WifiConfigurationProxyApi api;

  WifiConfigurationImpl.api(this.api) : super.impl();

  factory WifiConfigurationImpl() {
    final api = WifiConfigurationProxyApi();
    return WifiConfigurationImpl.api(api);
  }

  @override
  Future<String> getBSSID() => api.getBSSID();

  @override
  Future<String> getFQDN() => api.getFQDN();

  @override
  Future<String> getSSID() => api.getSSID();

  @override
  Future<void> setSSID(String value) => api.setSSID(value);

  @override
  Future<bool> getHiddenSSID() => api.getHiddenSSID();

  @override
  Future<int> getNetworkId() => api.getNetworkId();

  @override
  Future<WifiConfigurationStatus> getStatus() =>
      api.getStatus().then((e) => e.impl);
}

final class WifiInfoImpl extends WifiInfoApi {
  final WifiInfoProxyApi api;

  WifiInfoImpl.api(this.api) : super.impl();

  @override
  Future<String?> getBSSID() => api.getBSSID();

  @override
  Future<int> getFrequency() => api.getFrequency();

  @override
  Future<bool> getHiddenSSID() => api.getHiddenSSID();

  @override
  Future<int> getIpAddress() => api.getIpAddress();

  @override
  Future<int> getLinkSpeed() => api.getLinkSpeed();

  @override
  Future<String> getMacAddress() => api.getMacAddress();

  @override
  Future<int> getNetworkId() => api.getNetworkId();

  @override
  Future<int> getRssi() => api.getRssi();

  @override
  Future<String> getSSID() => api.getSSID();
}

final class DhcpInfoImpl extends DhcpInfoApi {
  final DhcpInfoProxyApi api;

  DhcpInfoImpl.api(this.api) : super.impl();

  @override
  Future<int> getDNS1() => api.getDNS1();

  @override
  Future<int> getDNS2() => api.getDNS2();

  @override
  Future<int> getGateway() => api.getGateway();

  @override
  Future<int> getIpAddress() => api.getIpAddress();

  @override
  Future<int> getLeaseDuration() => api.getLeaseDuration();

  @override
  Future<int> getNetmask() => api.getNetmask();

  @override
  Future<int> getServerAddress() => api.getServerAddress();
}

extension on WifiStateApi {
  WifiState get impl => WifiState.values[index];
}

extension on WifiConfigurationStatusApi {
  WifiConfigurationStatus get impl => WifiConfigurationStatus.values[index];
}

extension on WifiConfiguration {
  WifiConfigurationProxyApi get api {
    final impl = this;
    if (impl is! WifiConfigurationImpl) throw TypeError();
    return impl.api;
  }
}

extension on WifiConfigurationProxyApi {
  WifiConfiguration get impl => WifiConfigurationImpl.api(this);
}

extension on WifiInfoProxyApi {
  WifiInfo get impl => WifiInfoImpl.api(this);
}

extension on DhcpInfoProxyApi {
  DhcpInfo get impl => DhcpInfoImpl.api(this);
}
