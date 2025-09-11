import 'package:pigeon/pigeon.dart';
import 'package:nv_easy/callback/nv_easy_ble_scan_callback.dart';

// 输出配置
// 控制台执行：dart  run pigeon --input pigeons/message.dart
@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/messages.g.dart',
    dartOptions: DartOptions(),
    kotlinOut: 'android/src/main/kotlin/com/nveasy/nv_easy/Messages.g.kt',
    kotlinOptions: KotlinOptions(),
    swiftOut: 'ios/Classes/Messages.g.swift',
    swiftOptions: SwiftOptions()
    // copyrightHeader: 'pigeons/copyright.txt',
    // dartPackageName: 'pigeon_example_package',
  ),
)
// #enddocregion config
// This file and ./messages_test.dart must be identical below this line.
// #docregion host-definitions
enum Code { one, two }

class MessageData {
  MessageData({required this.code, required this.data});

  String? name;
  String? description;
  Code code;
  Map<String?, String?> data;
}

@HostApi()
abstract class ExampleHostApi {
  String getHostLanguage();

  // These annotations create more idiomatic naming of methods in Objc and Swift.
  @ObjCSelector('addNumber:toNumber:')
  @SwiftFunction('add(_:to:)')
  int add(int a, int b);

  @async
  bool sendMessage(MessageData message);
}
// #enddocregion host-definitions

// #docregion flutter-definitions
@FlutterApi()
abstract class NvEasyBleScanCallbackApi extends NvEasyBleScanCallback {

}
// #enddocregion flutter-definitions
