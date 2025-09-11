import 'package:json_annotation/json_annotation.dart';

part 'nv_easy_file.g.dart';

@JsonSerializable(includeIfNull: true)
class NvEasyFile {
  num sn;
  String name;
  int size;
  int scene;
  int startTime;
  int endTime;

  NvEasyFile({
    required this.sn,
    required this.name,
    required this.size,
    required this.scene,
    required this.startTime,
    required this.endTime,
  });
}
