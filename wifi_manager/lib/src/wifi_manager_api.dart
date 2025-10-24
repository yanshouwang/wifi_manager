import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'dhcp_info.dart';
import 'wifi_manager_impl.dart';
import 'wifi_configuration.dart';
import 'wifi_info.dart';
import 'wifi_manager.dart';

abstract base class WifiManagerApi extends PlatformInterface
    implements WifiManager {
  WifiManagerApi.impl() : super(token: _token);

  static final Object _token = Object();

  static WifiManagerApi _instance = WifiManagerImpl();

  static WifiManagerApi get instance => _instance;

  static set instance(WifiManagerApi instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }
}

abstract base class WifiConfigurationApi extends PlatformInterface
    implements WifiConfiguration {
  static final _token = Object();

  WifiConfigurationApi.impl() : super(token: _token);

  factory WifiConfigurationApi() => WifiConfigurationImpl();
}

abstract base class WifiInfoApi extends PlatformInterface implements WifiInfo {
  static final _token = Object();

  WifiInfoApi.impl() : super(token: _token);
}

abstract base class DhcpInfoApi extends PlatformInterface implements DhcpInfo {
  static final _token = Object();

  DhcpInfoApi.impl() : super(token: _token);
}
