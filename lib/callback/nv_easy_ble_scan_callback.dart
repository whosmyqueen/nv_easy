import 'package:nv_easy/data/nv_easy_ble_device.dart';

/// 扫描回调
abstract class NvEasyBleScanCallback {
  /// 扫描开始
  void onScanStarted(bool success);

  /// 扫描结束
  void onScanFinished(List<NvEasyBleDevice> devices);

  /// 扫描中
  void onScanning(NvEasyBleDevice bleDevice);
}
