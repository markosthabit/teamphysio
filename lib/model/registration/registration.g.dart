// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationModel _$RegistrationModelFromJson(Map<String, dynamic> json) =>
    RegistrationModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    )
      ..token = json['token'] as String?
      ..data = json['data'] == null
          ? null
          : RegistrationDataModel.fromJson(
              json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$RegistrationModelToJson(RegistrationModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'Data_found': instance.Data_found,
      'token': instance.token,
      'data': instance.data,
    };

RegistrationDataModel _$RegistrationDataModelFromJson(
        Map<String, dynamic> json) =>
    RegistrationDataModel(
      json['userId'] as int,
      json['email'] as String,
      json['username'] as String,
    );

Map<String, dynamic> _$RegistrationDataModelToJson(
        RegistrationDataModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'username': instance.username,
      'email': instance.email,
    };
