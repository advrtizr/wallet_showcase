class SessionIdProvider {
  String? _id;

  SessionIdProvider();

  String? get id => _id;

  void setId(String id) {
    _id = id;
  }
}
