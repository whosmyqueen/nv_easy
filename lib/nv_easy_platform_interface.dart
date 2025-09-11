import 'package:nv_easy/callback/nv_easy_ble_scan_callback.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'nv_easy_method_channel.dart';

abstract class NvEasyPlatform extends PlatformInterface {
  /// Constructs a NvEasyPlatform.
  NvEasyPlatform() : super(token: _token);

  static final Object _token = Object();

  static NvEasyPlatform _instance = MethodChannelNvEasy();

  /// The default instance of [NvEasyPlatform] to use.
  ///
  /// Defaults to [MethodChannelNvEasy].
  static NvEasyPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [NvEasyPlatform] when
  /// they register themselves.
  static set instance(NvEasyPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }



  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<void> init() {
    throw UnimplementedError('init() has not been implemented.');
  }

  Future<void> scan(NvEasyBleScanCallback callback) {
    throw UnimplementedError('scan() has not been implemented.');
  }
}
