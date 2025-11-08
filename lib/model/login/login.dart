import 'package:json_annotation/json_annotation.dart';
part 'login.g.dart';

@JsonSerializable()
class LoginModel {
  bool status;

  String message;
  LoginDataModel? data;
  String? jwt;
  LoginModel(this.data,  this.message, this.status, this.jwt);
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable()
class LoginDataModel {
  int userId;
  String username;
  String email;
  String phone;
  String? dob;
  String? nic;
  String? address;
  LoginDataModel(this.address, this.dob, this.email, this.nic, this.phone,
      this.userId, this.username);
  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoginDataModelToJson(this);
}
