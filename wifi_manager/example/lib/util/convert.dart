extension ConvertToIpv4 on int {
  String get ipv4 {
    return List.generate(4, (i) => this >> (i * 8) & 0xff).join('.');
  }
}
