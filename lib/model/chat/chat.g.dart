// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatModel _$ChatModelFromJson(Map<String, dynamic> json) => ChatModel(
      (json['data'] as List<dynamic>?)
          ?.map((e) => ChatData.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$ChatModelToJson(ChatModel instance) => <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

ChatData _$ChatDataFromJson(Map<String, dynamic> json) => ChatData(
      json['chat_id'] as int,
      json['date'] as String,
      json['doctorId'] as int,
      json['message'] as String,
      json['sendByPatient'] as int,
      json['time'] as String,
      json['user_id'] as int,
    );

Map<String, dynamic> _$ChatDataToJson(ChatData instance) => <String, dynamic>{
      'chat_id': instance.chat_id,
      'doctorId': instance.doctorId,
      'user_id': instance.user_id,
      'date': instance.date,
      'time': instance.time,
      'message': instance.message,
      'sendByPatient': instance.sendByPatient,
    };
