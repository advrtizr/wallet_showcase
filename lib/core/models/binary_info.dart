class BinaryInfo {
  final String version;
  final String hash;

  BinaryInfo({required this.version, required this.hash});

  @override
  String toString() {
    return 'version: $version, hash: $hash';
  }
}
