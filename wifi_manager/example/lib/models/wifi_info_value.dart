import 'package:wifi_manager_example/util.dart';

class WifiInfoValue {
  final int networkId;
  final String ssid;
  final bool hiddenSSID;
  final String? bssid;
  final String macAddress;
  final int ipAddress;
  final int linkSpeed;
  final int frequency;
  final int rssi;

  const WifiInfoValue({
    required this.networkId,
    required this.ssid,
    required this.hiddenSSID,
    required this.bssid,
    required this.macAddress,
    required this.ipAddress,
    required this.linkSpeed,
    required this.frequency,
    required this.rssi,
  });

  @override
  String toString() {
    return 'WifiInfoValue[$networkId]: $ssid, $hiddenSSID, $bssid, $macAddress, ${ipAddress.ipv4}, $linkSpeed, $frequency, $rssi';
  }
}
