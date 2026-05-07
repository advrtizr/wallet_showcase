import 'dart:io';

// This wrapper is need to be able to mock SecureSocket in tests. Note: static methods can't be mocked.
class SecureSocketWrapper {
  const SecureSocketWrapper();

  Future<SecureSocket> connect(
    dynamic host,
    int port, {
    SecurityContext? context,
    bool Function(X509Certificate certificate)? onBadCertificate,
    Duration? timeout,
  }) async {
    return await SecureSocket.connect(
      host,
      port,
      context: context,
      onBadCertificate: onBadCertificate,
      timeout: timeout,
    );
  }
}
