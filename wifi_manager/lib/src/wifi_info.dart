abstract interface class WifiInfo {
  Future<String?> getBSSID();
  Future<int> getFrequency();
  Future<bool> getHiddenSSID();
  Future<int> getIpAddress();
  Future<int> getLinkSpeed();
  Future<String> getMacAddress();
  Future<int> getNetworkId();
  Future<int> getRssi();
  Future<String> getSSID();
}
