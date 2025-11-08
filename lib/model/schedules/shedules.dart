import 'package:json_annotation/json_annotation.dart';
part 'shedules.g.dart';

@JsonSerializable()
class ScheduleModel {
  bool status;
  bool Data_found;
  String message;
  List<SchedulesData>? data;

  ScheduleModel(this.Data_found, this.message, this.status, this.data);

  factory ScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleModelFromJson(json);
  Map<String, dynamic> toJson() => _$ScheduleModelToJson(this);
}

@JsonSerializable()
class SchedulesData {
  int doctorId;
  int slotNumber;
  int scheduleId;
  String appointmentTitle;
  String consultingStartingTime;
  String consultingEndingTime;

  SchedulesData(this.appointmentTitle, this.doctorId, this.scheduleId,
      this.consultingStartingTime, this.consultingEndingTime, this.slotNumber);

  factory SchedulesData.fromJson(Map<String, dynamic> json) =>
      _$SchedulesDataFromJson(json);
  Map<String, dynamic> toJson() => _$SchedulesDataToJson(this);
}
