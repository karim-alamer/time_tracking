// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequestModel _$RequestModelFromJson(Map<String, dynamic> json) =>
    _RequestModel(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      jobTitle: json['jobTitle'] as String,
      department: json['department'] as String,
      timeframe: json['timeframe'] as String?,
      requestDate: json['requestDate'] as String,
      totalTime: json['totalTime'] as String?,
      checkIn: json['checkIn'] as String?,
      checkOut: json['checkOut'] as String?,
      state: json['state'] as String?,
    );

Map<String, dynamic> _$RequestModelToJson(_RequestModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'jobTitle': instance.jobTitle,
      'department': instance.department,
      'timeframe': instance.timeframe,
      'requestDate': instance.requestDate,
      'totalTime': instance.totalTime,
      'checkIn': instance.checkIn,
      'checkOut': instance.checkOut,
      'state': instance.state,
    };
