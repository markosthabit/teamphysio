import 'package:json_annotation/json_annotation.dart';
part 'updateprofile.g.dart';

@JsonSerializable()
class UpdateProfileModel {
  bool status;
  bool Data_found;
  String message;


  UpdateProfileModel(this.Data_found, this.message, this.status);

  factory UpdateProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateProfileModelToJson(this);
}
