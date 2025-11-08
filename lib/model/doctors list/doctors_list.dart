import 'package:json_annotation/json_annotation.dart';
part 'doctors_list.g.dart';

@JsonSerializable()
class DoctorsListModel {
  bool status;
  bool Data_found;
  String message;
  List<DoctorsDataModel>? data;

  DoctorsListModel(this.data, this.Data_found, this.message, this.status);

  factory DoctorsListModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorsListModelFromJson(json);
  Map<String, dynamic> toJson() => _$DoctorsListModelToJson(this);
}

@JsonSerializable()
class DoctorsDataModel {
  int docId;
  String name;
  String email;
  String sex;
  String profileImg;
  String clinicName;
  String clinicImg;
  String regnum;
  String phone;
  String qualifications;
  String speciality;
  String languages;
  String experience;
  String fee;
  double latitude;
  double longitude;
  double rating;
  String about;
  bool ratingStatus;
  double indRating;

  DoctorsDataModel(
      this.clinicImg,
      this.clinicName,
      this.docId,
      this.email,
      this.experience,
      this.fee,
      this.languages,
      this.name,
      this.phone,
      this.profileImg,
      this.qualifications,
      this.regnum,
      this.sex,
      this.speciality,
      this.latitude,
      this.longitude,
      this.rating,
      this.about,this.indRating,this.ratingStatus);

  factory DoctorsDataModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorsDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$DoctorsDataModelToJson(this);
}
