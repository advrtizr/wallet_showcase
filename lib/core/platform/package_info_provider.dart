import 'package:package_info_plus/package_info_plus.dart';

abstract class IPackageInfo<T> {
  Future<String?> getVersion();
}

class PackageInfoProvider implements IPackageInfo<PackageInfo> {
  PackageInfoProvider();

  Future<PackageInfo> _getPackageInfo() async {
    return await PackageInfo.fromPlatform();
  }

  @override
  Future<String> getVersion() async {
    final PackageInfo packageInfo = await _getPackageInfo();
    return packageInfo.version;
  }
}
