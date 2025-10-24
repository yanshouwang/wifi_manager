// Run with `dart run pigeon --input api.dart`.

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/wifi_manager_api.g.dart',
    kotlinOut:
        'android/src/main/kotlin/dev/zeekr/wifi_manager/WifiManagerApi.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'dev.zeekr.wifi_manager',
      errorClassName: 'WifiManagerError',
    ),
  ),
)
enum WifiStateApi { unknown, disabled, disabling, enabled, enabling }

enum WifiConfigurationStatusApi { current, disabled, enabled }

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName: 'android.net.wifi.WifiManager',
  ),
)
abstract class WifiManagerProxyApi {
  @static
  late final WifiManagerProxyApi instance;

  void addStateChangedListener(
    WifiManagerStateChangedListenerProxyApi listener,
  );
  void removeStateChangedListener(
    WifiManagerStateChangedListenerProxyApi listener,
  );

  void addNetworkStateChangedListener(
    WifiManagerNetworkStateChangedListenerProxyApi listener,
  );
  void removeNetworkStateChangedListener(
    WifiManagerNetworkStateChangedListenerProxyApi listener,
  );

  void addNetworkIdsChangedListener(
    WifiManagerNetworkIdsChangedListenerProxyApi listener,
  );
  void removeNetworkIdsChangedListener(
    WifiManagerNetworkIdsChangedListenerProxyApi listener,
  );

  void addRssiChangedListener(WifiManagerRssiChangedListenerProxyApi listener);
  void removeRssiChangedListener(
    WifiManagerRssiChangedListenerProxyApi listener,
  );

  int addNetwork(WifiConfigurationProxyApi config);
  bool disableNetwork(int netId);
  bool disconnect();
  bool enableNetwork(int netId, bool attemptConnect);
  List<WifiConfigurationProxyApi> getConfiguredNetworks();
  WifiInfoProxyApi getConnectionInfo();
  DhcpInfoProxyApi getDhcpInfo();
  bool isWifiEnabled();
  bool setWifiEnabled(bool enabled);
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName: 'android.net.wifi.WifiConfiguration',
  ),
)
abstract class WifiConfigurationProxyApi {
  WifiConfigurationProxyApi();

  String getBSSID();
  String getFQDN();
  String getSSID();
  void setSSID(String value);
  bool getHiddenSSID();
  int getNetworkId();
  WifiConfigurationStatusApi getStatus();
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName: 'android.net.wifi.WifiInfo',
  ),
)
abstract class WifiInfoProxyApi {
  String? getBSSID();
  int getFrequency();
  bool getHiddenSSID();
  int getIpAddress();
  int getLinkSpeed();
  String getMacAddress();
  int getNetworkId();
  int getRssi();
  String getSSID();
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(fullClassName: 'android.net.DhcpInfo'),
)
abstract class DhcpInfoProxyApi {
  int getDNS1();
  int getDNS2();
  int getGateway();
  int getIpAddress();
  int getLeaseDuration();
  int getNetmask();
  int getServerAddress();
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName: 'dev.zeekr.wifi_manager.WifiManagerStateChangedListener',
  ),
)
abstract class WifiManagerStateChangedListenerProxyApi {
  WifiManagerStateChangedListenerProxyApi();

  late final void Function(WifiStateApi state) onChanged;
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName:
        'dev.zeekr.wifi_manager.WifiManagerNetworkStateChangedListener',
  ),
)
abstract class WifiManagerNetworkStateChangedListenerProxyApi {
  WifiManagerNetworkStateChangedListenerProxyApi();

  late final void Function() onChanged;
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName:
        'dev.zeekr.wifi_manager.WifiManagerNetworkIdsChangedListener',
  ),
)
abstract class WifiManagerNetworkIdsChangedListenerProxyApi {
  WifiManagerNetworkIdsChangedListenerProxyApi();

  late final void Function() onChanged;
}

@ProxyApi(
  kotlinOptions: KotlinProxyApiOptions(
    fullClassName: 'dev.zeekr.wifi_manager.WifiManagerRssiChangedListener',
  ),
)
abstract class WifiManagerRssiChangedListenerProxyApi {
  WifiManagerRssiChangedListenerProxyApi();

  late final void Function(int rssi) onChanged;
}
