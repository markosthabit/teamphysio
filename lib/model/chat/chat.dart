import 'package:json_annotation/json_annotation.dart';
part 'chat.g.dart';

@JsonSerializable()
class ChatModel {
  bool status;
  bool Data_found;
  String message;
  List<ChatData>? data;

  ChatModel(this.data, this.Data_found, this.message, this.status);

  factory ChatModel.fromJson(Map<String, dynamic> json) =>
      _$ChatModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChatModelToJson(this);
}

@JsonSerializable()
class ChatData {
  int chat_id;
  int doctorId;
  int user_id;
  String date;
  String time;
  String message;
  int sendByPatient;

  ChatData(this.chat_id, this.date, this.doctorId, this.message,
      this.sendByPatient, this.time, this.user_id);
  factory ChatData.fromJson(Map<String, dynamic> json) =>
      _$ChatDataFromJson(json);
  Map<String, dynamic> toJson() => _$ChatDataToJson(this);
}
