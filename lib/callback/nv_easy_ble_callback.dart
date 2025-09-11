import 'dart:typed_data';

import 'package:nv_easy/data/error_type.dart';

abstract class NvEasyFilesCallback {
  void onBlePrepared();

  void onBleFailed(ErrorType errorType);

  void onCommandFailed(String command);

  void onUpdateBattery(int left, int right, int batteryHouse);

  void onQueryVersion(String softwareVersion, String hardwareVersion);

  void onSetVolume(int volume);

  void onPlay(int status);

  void onANC(int mode);

  void onEQ(int eqMode);

  void onButton(int leftBtnFun, int rightBtnFun);

  void onFactory(bool status);

  /// 按键和通话终端拾音上报
  void onDeviceRecord(int status, int mode, int aiMode);

  /// 录音状态上报
  void onRecord(int status, int mode, int sampleRate, int channel, int recordMode);

  /// 录音数据上报
  void onStream(Uint8List data, int frameLen, int totalLen);

  /// 耳机通话状态上报
  void onCall(int status, String callNumber);

  /// 卡片拨码状态上报
  void onSwitch(int mode);

  /// 经典蓝牙配对状态上报
  void onEDR(int status, String btMac, String btName);

  /// AI配对状态上报
  void onReadAIMode(String leftOrRight, String leftMac, String rightMac, String sn);

  /// 存储空间上报
  void onDeviceStorage(num freeSpace, num totalSpace);

  /// 格式化存储空间上报
  void onFormatStorage(bool status, num freeSpace, num totalSpace);

  /// 绑定状态上报
  void onBound(bool status, bool isBound);

  /// 解绑状态上报
  void onUnbound(bool status);

  /// 认证SN上报
  void onAuthSN(String authSN, String bleMac, String wifiMac);

  /// 设置/查询BT名称上报
  void onBluetoothName(bool status, String bluetoothName);

  /// 设置/查询BLE名称上报
  void onBleName(bool status, String bleName);

  /// 设置/查询待机时间上报
  void onOffTime(bool status, int offTime);

  /// 设置/查询麦克增益上报
  void onMicGain(bool status, int mode, int mic1Gain, int mic2Gain);
}
