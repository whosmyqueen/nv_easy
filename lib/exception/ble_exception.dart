class BleException {
  static const int ERROR_CODE_TIMEOUT = 100;
  static const int ERROR_CODE_GATT = 101;
  static const int ERROR_CODE_OTA = 102;
  static final int ERROR_CODE_FILES_RECEIVER = 103;
  static const int ERROR_CODE_OTHER = 104;

  int code;
  String message;

  BleException(this.code, this.message);
}
