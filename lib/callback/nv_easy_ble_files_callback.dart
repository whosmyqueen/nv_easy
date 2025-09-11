import 'dart:typed_data';

import 'package:nv_easy/exception/files_receiver_exception.dart';
import 'package:nv_easy/data/nv_easy_file.dart';

abstract class NvEasyFilesCallback {
  void onFilesList(List<NvEasyFile> files);

  void onFileStream(bool bleOrWifi, num fileIndex, num totalPackets, num currentPacket, Uint8List packetData);

  void onWifiStatus(WifiStatus status);

  void onWifiOpened(
      String wifiServerIp,
      int wifiServerPort,
      String wifiClientIp,
      int wifiClientPort,
      String wifiSsid,
      String wifiSsidPassword,
      );

  void onFinished(List<NvEasyFile> files);

  void onDeleteFile(bool status, int sn, String fileName);

  void onException(FilesReceiverException exception);
}

enum WifiStatus { opening, opened, connecting, connected, stopping, stopped, cancelled }
