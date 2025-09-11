import 'ble_exception.dart';

class FilesReceiverException extends BleException {
  FilesExceptionType type;

  FilesReceiverException(this.type, String message) : super(BleException.ERROR_CODE_FILES_RECEIVER, message);
}

enum FilesExceptionType { filesListError, fileNotExist, bleRequestTimeout, wifiRequestTimeout, wifiOperationTimeout, wifiConnectError }
