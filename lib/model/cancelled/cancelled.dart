import 'package:json_annotation/json_annotation.dart';
part 'cancelled.g.dart';

@JsonSerializable()
class CancelledModel {
  bool status;
  bool Data_found;
  String message;
  List<CancelledData>? data;

  CancelledModel(this.data, this.Data_found, this.message, this.status);

  factory CancelledModel.fromJson(Map<String, dynamic> json) =>
      _$CancelledModelFromJson(json);
  Map<String, dynamic> toJson() => _$CancelledModelToJson(this);
}

@JsonSerializable()
class CancelledData {
  int bookingID;
  int userId;
  int appointmentNumber;
  String appointmentTime;
  String appointmentDate;
  String appointmentTitle;
  String doctorName;
  String doctorSpeciality;

  CancelledData(
      this.appointmentDate,
      this.appointmentNumber,
      this.appointmentTime,
      this.appointmentTitle,
      this.bookingID,
      this.doctorName,
      this.doctorSpeciality,
      this.userId);

  factory CancelledData.fromJson(Map<String, dynamic> json) =>
      _$CancelledDataFromJson(json);
  Map<String, dynamic> toJson() => _$CancelledDataToJson(this);
}
