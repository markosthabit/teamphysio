// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancelled.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelledModel _$CancelledModelFromJson(Map<String, dynamic> json) =>
    CancelledModel(
      (json['data'] as List<dynamic>?)
          ?.map((e) => CancelledData.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$CancelledModelToJson(CancelledModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

CancelledData _$CancelledDataFromJson(Map<String, dynamic> json) =>
    CancelledData(
      json['appointmentDate'] as String,
      json['appointmentNumber'] as int,
      json['appointmentTime'] as String,
      json['appointmentTitle'] as String,
      json['bookingID'] as int,
      json['doctorName'] as String,
      json['doctorSpeciality'] as String,
      json['userId'] as int,
    );

Map<String, dynamic> _$CancelledDataToJson(CancelledData instance) =>
    <String, dynamic>{
      'bookingID': instance.bookingID,
      'userId': instance.userId,
      'appointmentNumber': instance.appointmentNumber,
      'appointmentTime': instance.appointmentTime,
      'appointmentDate': instance.appointmentDate,
      'appointmentTitle': instance.appointmentTitle,
      'doctorName': instance.doctorName,
      'doctorSpeciality': instance.doctorSpeciality,
    };
