import 'package:flutter_test/flutter_test.dart';
import 'package:nv_easy/callback/nv_easy_ble_scan_callback.dart';
import 'package:nv_easy/nv_easy.dart';
import 'package:nv_easy/nv_easy_platform_interface.dart';
import 'package:nv_easy/nv_easy_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockNvEasyPlatform with MockPlatformInterfaceMixin implements NvEasyPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<void> init() {
    // TODO: implement init
    throw UnimplementedError();
  }

  @override
  Future<void> scan(NvEasyBleScanCallback callback) {
    // TODO: implement scan
    throw UnimplementedError();
  }
}

void main() {
  final NvEasyPlatform initialPlatform = NvEasyPlatform.instance;

  test('$MethodChannelNvEasy is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelNvEasy>());
  });

  test('getPlatformVersion', () async {
    NvEasy nvEasyPlugin = NvEasy();
    MockNvEasyPlatform fakePlatform = MockNvEasyPlatform();
    NvEasyPlatform.instance = fakePlatform;

    expect(await nvEasyPlugin.getPlatformVersion(), '42');
  });
}
