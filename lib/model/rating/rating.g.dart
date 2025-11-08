// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RatingModel _$RatingModelFromJson(Map<String, dynamic> json) => RatingModel(
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$RatingModelToJson(RatingModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
    };
