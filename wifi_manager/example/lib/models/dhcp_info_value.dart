class DhcpInfoValue {
  final String ipAddress;
  final String netmask;
  final String gateway;
  final String dns1;
  final String dns2;

  const DhcpInfoValue({
    required this.ipAddress,
    required this.netmask,
    required this.gateway,
    required this.dns1,
    required this.dns2,
  });

  @override
  String toString() {
    return 'DhcpInfoValue: $ipAddress, $netmask, $gateway, $dns1, $dns2';
  }
}
