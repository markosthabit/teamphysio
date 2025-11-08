import 'package:json_annotation/json_annotation.dart';
part 'upcoming.g.dart';

@JsonSerializable()
class UpcomingAppointmentModel {
  bool status;
  bool Data_found;
  String message;
  UpcomingData? data;

  UpcomingAppointmentModel(
      this.data, this.Data_found, this.message, this.status);

  factory UpcomingAppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$UpcomingAppointmentModelFromJson(json);
  Map<String, dynamic> toJson() => _$UpcomingAppointmentModelToJson(this);
}

@JsonSerializable()
class UpcomingData {
  int bookingID;
  int userId;
  int appointmentNumber;
  String appointmentTime;
  String appointmentDate;
  String appointmentTitle;
  String doctorName;
  String doctorSpeciality;

  UpcomingData(
      this.appointmentDate,
      this.appointmentNumber,
      this.appointmentTime,
      this.appointmentTitle,
      this.bookingID,
      this.doctorName,
      this.doctorSpeciality,
      this.userId);

  factory UpcomingData.fromJson(Map<String, dynamic> json) =>
      _$UpcomingDataFromJson(json);
  Map<String, dynamic> toJson() => _$UpcomingDataToJson(this);
}
