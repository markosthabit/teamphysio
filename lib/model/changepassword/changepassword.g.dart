// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'changepassword.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordModel _$ChangePasswordModelFromJson(Map<String, dynamic> json) =>
    ChangePasswordModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$ChangePasswordModelToJson(
        ChangePasswordModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
    };
