// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nv_easy_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NvEasyFile _$NvEasyFileFromJson(Map<String, dynamic> json) => NvEasyFile(
  sn: json['sn'] as num,
  name: json['name'] as String,
  size: (json['size'] as num).toInt(),
  scene: (json['scene'] as num).toInt(),
  startTime: (json['startTime'] as num).toInt(),
  endTime: (json['endTime'] as num).toInt(),
);

Map<String, dynamic> _$NvEasyFileToJson(NvEasyFile instance) =>
    <String, dynamic>{
      'sn': instance.sn,
      'name': instance.name,
      'size': instance.size,
      'scene': instance.scene,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
    };
