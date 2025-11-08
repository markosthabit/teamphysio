import 'package:json_annotation/json_annotation.dart';
part 'appoinments.g.dart';

@JsonSerializable()
class AppoinmentsModel {
  bool status;
  bool Data_found;
  String message;
  List<AppoinmentsData>? data;

  AppoinmentsModel(this.data, this.Data_found, this.message, this.status);

  factory AppoinmentsModel.fromJson(Map<String, dynamic> json) =>
      _$AppoinmentsModelFromJson(json);
  Map<String, dynamic> toJson() => _$AppoinmentsModelToJson(this);
}

@JsonSerializable()
class AppoinmentsData {
  int bookingID;
  int appointmentNumber;
  String appointmentDate;
  String consultingTime;
  String appointmentTitle;
  String doctorName;
  String doctorSpeciality;
  String clinicName;
  int history;

  AppoinmentsData(
      this.appointmentDate,
      this.appointmentNumber,
      this.appointmentTitle,
      this.bookingID,
      this.clinicName,
      this.doctorName,
      this.doctorSpeciality,
      this.history,
      this.consultingTime);

  factory AppoinmentsData.fromJson(Map<String, dynamic> json) =>
      _$AppoinmentsDataFromJson(json);
  Map<String, dynamic> toJson() => _$AppoinmentsDataToJson(this);
}
