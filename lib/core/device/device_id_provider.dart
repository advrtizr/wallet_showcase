import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/device/sensitive_data_provider.dart';

class DeviceIdProvider extends ISensitiveDataProvider<String?> {
  final DeviceInfoPlugin _deviceInfo;

  // Pass DeviceInfoPlugin() to _deviceInfo
  DeviceIdProvider(this._deviceInfo);

  Future<String?> provide() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        return androidInfo.id;
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
        return iosInfo.identifierForVendor;
      } else {
        throw PlatformException(code: 'Unsupported platform');
      }
    } catch (e) {
      Logger.error(
          message: 'Failed to get device ID', data: {'exception': '$e'});
      return null;
    }
  }
}
