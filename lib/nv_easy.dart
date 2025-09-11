import 'package:nv_easy/callback/nv_easy_ble_scan_callback.dart';

import 'nv_easy_platform_interface.dart';

class NvEasy {

  Future<String?> getPlatformVersion() {
    return NvEasyPlatform.instance.getPlatformVersion();
  }

  void init() async {
    await NvEasyPlatform.instance.init();
  }

  void scan(NvEasyBleScanCallback callback) async {
    await NvEasyPlatform.instance.scan(callback);
  }
}
