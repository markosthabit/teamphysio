// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'updateprofile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProfileModel _$UpdateProfileModelFromJson(Map<String, dynamic> json) =>
    UpdateProfileModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$UpdateProfileModelToJson(UpdateProfileModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
    };
