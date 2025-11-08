import 'package:json_annotation/json_annotation.dart';
part 'sendotp.g.dart';

@JsonSerializable()
class SendOtpModel {
  bool status;
  String message;
  bool Data_found;
  int? otp;
  SendOtpModel(this.message, this.status, this.Data_found, this.otp);
  factory SendOtpModel.fromJson(Map<String, dynamic> json) =>
      _$SendOtpModelFromJson(json);
  Map<String, dynamic> toJson() => _$SendOtpModelToJson(this);
}
