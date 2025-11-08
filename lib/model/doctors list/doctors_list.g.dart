// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctors_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorsListModel _$DoctorsListModelFromJson(Map<String, dynamic> json) =>
    DoctorsListModel(
      (json['data'] as List<dynamic>?)
          ?.map((e) => DoctorsDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['Data_found'] as bool,
      json['message'] as String,
      json['status'] as bool,
    );

Map<String, dynamic> _$DoctorsListModelToJson(DoctorsListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'Data_found': instance.Data_found,
      'message': instance.message,
      'data': instance.data,
    };

DoctorsDataModel _$DoctorsDataModelFromJson(Map<String, dynamic> json) =>
    DoctorsDataModel(
      json['clinicImg'] as String,
      json['clinicName'] as String,
      json['docId'] as int,
      json['email'] as String,
      json['experience'] as String,
      json['fee'] as String,
      json['languages'] as String,
      json['name'] as String,
      json['phone'] as String,
      json['profileImg'] as String,
      json['qualifications'] as String,
      json['regnum'] as String,
      json['sex'] as String,
      json['speciality'] as String,
      (json['latitude'] as num).toDouble(),
      (json['longitude'] as num).toDouble(),
      (json['rating'] as num).toDouble(),
      json['about'] as String,
      (json['indRating'] as num).toDouble(),
      json['ratingStatus'] as bool,
    );

Map<String, dynamic> _$DoctorsDataModelToJson(DoctorsDataModel instance) =>
    <String, dynamic>{
      'docId': instance.docId,
      'name': instance.name,
      'email': instance.email,
      'sex': instance.sex,
      'profileImg': instance.profileImg,
      'clinicName': instance.clinicName,
      'clinicImg': instance.clinicImg,
      'regnum': instance.regnum,
      'phone': instance.phone,
      'qualifications': instance.qualifications,
      'speciality': instance.speciality,
      'languages': instance.languages,
      'experience': instance.experience,
      'fee': instance.fee,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'rating': instance.rating,
      'about': instance.about,
      'ratingStatus': instance.ratingStatus,
      'indRating': instance.indRating,
    };
