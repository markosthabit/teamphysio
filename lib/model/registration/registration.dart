import 'package:json_annotation/json_annotation.dart';
part 'registration.g.dart';

@JsonSerializable()
class RegistrationModel {
  bool status;
  String message;
  bool Data_found;
  String? token;
  RegistrationDataModel? data;

  RegistrationModel(this.Data_found, this.message, this.status);

  factory RegistrationModel.fromJson(Map<String, dynamic> json) =>
      _$RegistrationModelFromJson(json);
  Map<String, dynamic> toJson() => _$RegistrationModelToJson(this);
}

@JsonSerializable()
class RegistrationDataModel {
  int userId;
  String username;
  String email;

  RegistrationDataModel(this.userId, this.email, this.username);

  factory RegistrationDataModel.fromJson(Map<String, dynamic> json) =>
      _$RegistrationDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$RegistrationDataModelToJson(this);
}
