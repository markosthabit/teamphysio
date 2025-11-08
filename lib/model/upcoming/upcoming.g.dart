// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upcoming.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpcomingAppointmentModel _$UpcomingAppointmentModelFromJson(
        Map<String, dynamic> json) =>
    UpcomingAppointmentModel(
      json['data'] == null
          ? null
          : UpcomingData.fromJson(json['data'] as Map<String, dynamic>),
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$UpcomingAppointmentModelToJson(
        UpcomingAppointmentModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

UpcomingData _$UpcomingDataFromJson(Map<String, dynamic> json) => UpcomingData(
      json['appointmentDate'] as String,
      json['appointmentNumber'] as int,
      json['appointmentTime'] as String,
      json['appointmentTitle'] as String,
      json['bookingID'] as int,
      json['doctorName'] as String,
      json['doctorSpeciality'] as String,
      json['userId'] as int,
    );

Map<String, dynamic> _$UpcomingDataToJson(UpcomingData instance) =>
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
