import 'package:justpay/core/network/session_id_provider.dart';
import 'package:justpay/app/di/service_locator.dart';

abstract class SessionIdUtil {
  static Map<String, String>? addSessionIdToHeaders(
      Map<String, String>? headers) {
    final SessionIdProvider provider = locator<SessionIdProvider>();

    final String? sessionId = provider.id;

    if (sessionId != null)
      return {
        ...{'sessionId': sessionId},
        ...?headers
      };

    return headers;
  }
}
