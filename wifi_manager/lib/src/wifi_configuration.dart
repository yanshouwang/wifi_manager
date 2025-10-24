import 'wifi_configuration_status.dart';
import 'wifi_manager_api.dart';

abstract interface class WifiConfiguration {
  factory WifiConfiguration() => WifiConfigurationApi();

  Future<String> getBSSID();
  Future<String> getFQDN();
  Future<String> getSSID();
  Future<void> setSSID(String value);
  Future<bool> getHiddenSSID();
  Future<int> getNetworkId();
  Future<WifiConfigurationStatus> getStatus();
}
