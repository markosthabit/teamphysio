import 'package:json_annotation/json_annotation.dart';
part 'create_appoinment.g.dart';

@JsonSerializable()
class CreateAppoinmentsModel {
  bool status;
  bool Data_found;
  String message;

  CreateAppoinmentsModel(this.Data_found, this.message, this.status);

  factory CreateAppoinmentsModel.fromJson(Map<String, dynamic> json) =>
      _$CreateAppoinmentsModelFromJson(json);
  Map<String, dynamic> toJson() => _$CreateAppoinmentsModelToJson(this);
}
