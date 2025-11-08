import 'package:json_annotation/json_annotation.dart';
part 'create_chat.g.dart';

@JsonSerializable()
class CreateChatModel {
  bool status;
  bool Data_found;
  String message;

  CreateChatModel(this.Data_found, this.message, this.status);

  factory CreateChatModel.fromJson(Map<String, dynamic> json) =>
      _$CreateChatModelFromJson(json);
  Map<String, dynamic> toJson() => _$CreateChatModelToJson(this);
}
