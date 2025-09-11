import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:nv_easy/callback/nv_easy_ble_scan_callback.dart';

import 'nv_easy_platform_interface.dart';

/// An implementation of [NvEasyPlatform] that uses method channels.
class MethodChannelNvEasy extends NvEasyPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('nv_easy');

  final eventChannel = const EventChannel('nv_easy');

  late NvEasyBleScanCallback scanCallback;

  MethodChannelNvEasy() {
    eventChannel.receiveBroadcastStream().listen((event) {
      if (event['type'] == 'scanStarted') {
        scanCallback.onScanStarted(event['success']);
      }
    });
  }

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<void> init() async {
    await methodChannel.invokeMethod<void>('init');
  }

  @override
  Future<void> scan(NvEasyBleScanCallback callback) async {
    scanCallback = callback;
    await methodChannel.invokeMethod<void>('scan');
  }
}
