// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appoinments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppoinmentsModel _$AppoinmentsModelFromJson(Map<String, dynamic> json) =>
    AppoinmentsModel(
      (json['data'] as List<dynamic>?)
          ?.map((e) => AppoinmentsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$AppoinmentsModelToJson(AppoinmentsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

AppoinmentsData _$AppoinmentsDataFromJson(Map<String, dynamic> json) =>
    AppoinmentsData(
      json['appointmentDate'] as String,
      json['appointmentNumber'] as int,
      json['appointmentTitle'] as String,
      json['bookingID'] as int,
      json['clinicName'] as String,
      json['doctorName'] as String,
      json['doctorSpeciality'] as String,
      json['history'] as int,
      json['consultingTime'] as String,
    );

Map<String, dynamic> _$AppoinmentsDataToJson(AppoinmentsData instance) =>
    <String, dynamic>{
      'bookingID': instance.bookingID,
      'appointmentNumber': instance.appointmentNumber,
      'appointmentDate': instance.appointmentDate,
      'consultingTime': instance.consultingTime,
      'appointmentTitle': instance.appointmentTitle,
      'doctorName': instance.doctorName,
      'doctorSpeciality': instance.doctorSpeciality,
      'clinicName': instance.clinicName,
      'history': instance.history,
    };
