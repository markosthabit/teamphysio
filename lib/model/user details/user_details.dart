import 'package:json_annotation/json_annotation.dart';
part 'user_details.g.dart';

@JsonSerializable()
class UserDetailsModel {
  bool status;
  String message;
  UserDetailsData? user_data;
  UserDetailsModel(this.user_data, this.message, this.status);
  factory UserDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$UserDetailsModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserDetailsModelToJson(this);
}

@JsonSerializable()
class UserDetailsData {
  int userId;
  String username;
  String email;
  String phone;
  String? dob;
  String? nic;
  String? address;

  UserDetailsData(this.address, this.dob, this.email, this.nic, this.phone,
      this.userId, this.username);
  factory UserDetailsData.fromJson(Map<String, dynamic> json) =>
      _$UserDetailsDataFromJson(json);
  Map<String, dynamic> toJson() => _$UserDetailsDataToJson(this);
}
