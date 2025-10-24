abstract interface class DhcpInfo {
  Future<int> getDNS1();
  Future<int> getDNS2();
  Future<int> getGateway();
  Future<int> getIpAddress();
  Future<int> getLeaseDuration();
  Future<int> getNetmask();
  Future<int> getServerAddress();
}
