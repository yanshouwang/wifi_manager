import 'package:wifi_manager/wifi_manager.dart';

class WifiConfigurationValue {
  final int networkId;
  final String ssid;
  final WifiConfigurationStatus status;

  const WifiConfigurationValue({
    required this.networkId,
    required this.ssid,
    required this.status,
  });

  @override
  String toString() {
    return 'WifiConfigurationValue[$networkId]: $ssid, $status';
  }
}
