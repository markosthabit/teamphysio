// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDetailsModel _$UserDetailsModelFromJson(Map<String, dynamic> json) =>
    UserDetailsModel(
      json['user_data'] == null
          ? null
          : UserDetailsData.fromJson(json['user_data'] as Map<String, dynamic>),
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$UserDetailsModelToJson(UserDetailsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'user_data': instance.user_data,
    };

UserDetailsData _$UserDetailsDataFromJson(Map<String, dynamic> json) =>
    UserDetailsData(
      json['address'] as String?,
      json['dob'] as String?,
      json['email'] as String,
      json['nic'] as String?,
      json['phone'] as String,
      json['userId'] as int,
      json['username'] as String,
    );

Map<String, dynamic> _$UserDetailsDataToJson(UserDetailsData instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'dob': instance.dob,
      'nic': instance.nic,
      'address': instance.address,
    };
