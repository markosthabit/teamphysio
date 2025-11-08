// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateChatModel _$CreateChatModelFromJson(Map<String, dynamic> json) =>
    CreateChatModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$CreateChatModelToJson(CreateChatModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
    };
