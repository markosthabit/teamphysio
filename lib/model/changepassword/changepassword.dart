import 'package:json_annotation/json_annotation.dart';
part 'changepassword.g.dart';

@JsonSerializable()
class ChangePasswordModel {
  bool status;
  bool Data_found;
  String message;

  ChangePasswordModel(this.Data_found, this.message, this.status);

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChangePasswordModelToJson(this);
}
