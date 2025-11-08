// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shedules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduleModel _$ScheduleModelFromJson(Map<String, dynamic> json) =>
    ScheduleModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
      (json['data'] as List<dynamic>?)
          ?.map((e) => SchedulesData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ScheduleModelToJson(ScheduleModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

SchedulesData _$SchedulesDataFromJson(Map<String, dynamic> json) =>
    SchedulesData(
      json['appointmentTitle'] as String,
      json['doctorId'] as int,
      json['scheduleId'] as int,
      json['consultingStartingTime'] as String,
      json['consultingEndingTime'] as String,
      json['slotNumber'] as int,
    );

Map<String, dynamic> _$SchedulesDataToJson(SchedulesData instance) =>
    <String, dynamic>{
      'doctorId': instance.doctorId,
      'slotNumber': instance.slotNumber,
      'scheduleId': instance.scheduleId,
      'appointmentTitle': instance.appointmentTitle,
      'consultingStartingTime': instance.consultingStartingTime,
      'consultingEndingTime': instance.consultingEndingTime,
    };
