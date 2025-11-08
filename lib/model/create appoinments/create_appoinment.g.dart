// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_appoinment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAppoinmentsModel _$CreateAppoinmentsModelFromJson(
        Map<String, dynamic> json) =>
    CreateAppoinmentsModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$CreateAppoinmentsModelToJson(
        CreateAppoinmentsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
    };
