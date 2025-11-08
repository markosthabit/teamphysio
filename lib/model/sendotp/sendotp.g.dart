// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sendotp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendOtpModel _$SendOtpModelFromJson(Map<String, dynamic> json) => SendOtpModel(
      json['message'] as String,
      json['status'] as bool,
      json['Data_found'] as bool,
      json['otp'] as int?,
    );

Map<String, dynamic> _$SendOtpModelToJson(SendOtpModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'Data_found': instance.Data_found,
      'otp': instance.otp,
    };
