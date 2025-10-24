import 'package:wifi_manager_example/util.dart';

class DhcpInfoValue {
  final int ipAddress;
  final int netmask;
  final int gateway;
  final int dns1;
  final int dns2;

  const DhcpInfoValue({
    required this.ipAddress,
    required this.netmask,
    required this.gateway,
    required this.dns1,
    required this.dns2,
  });

  @override
  String toString() {
    return 'DhcpInfoValue: ${ipAddress.ipv4}, ${netmask.ipv4}, ${gateway.ipv4}, ${dns1.ipv4}, ${dns2.ipv4}, ${16711679.ipv4}';
  }
}
