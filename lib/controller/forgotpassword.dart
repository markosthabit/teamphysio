import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/changepassword/changepassword.dart';
import 'package:physio/model/sendotp/sendotp.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/functions.dart';
import 'package:physio/utils/snackbar.dart';
import 'package:physio/view/forgot%20password/otp_reset.dart';
import 'package:physio/view/forgot%20password/set_password.dart';
import 'package:physio/view/login.dart';

class ForgotPasswordController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController repassword = TextEditingController();
  String? recievedotp = "123456";
  String enteredoto = "";

  setotp(String otp) {
    enteredoto = otp;
  }

  bool _loading = false;
  bool get loading => _loading;
  generateOTP() async {
    _loading = true;
    notifyListeners();
    if (email.text == "") {
      errorSnackBar(message: "Enter email to send OTP");
    } else if (!emailValidation(email: email.text)) {
      errorSnackBar(message: "Enter a valid Email");
    } else {
      var response = await apiHelper
          .postmetheod(url: AppUrls.sendotp, parameters: {"email": email.text});
      if (response.isSuccessfull) {
        var tempdata = SendOtpModel.fromJson(response.data);
        if (tempdata.status) {
          recievedotp = tempdata.otp.toString();
          Get.to(() => const OtpReset());
        } else {
          errorSnackBar(message: tempdata.message);
        }
      } else {
        errorSnackBar(message: response.message);
      }
    }
    _loading = false;
    notifyListeners();
  }

  validateOTP() {
    if (enteredoto == "" || enteredoto.length != 6) {
      errorSnackBar(message: "Please enter OTP");
    } else if (enteredoto != recievedotp) {
      errorSnackBar(message: "You have entered a invalid OTP");
    } else {
      Get.to(() => const SetPassword());
    }
  }

  validatePassword() async {
    if (password.text == "") {
      errorSnackBar(message: "You have left password field");
    } else if (repassword.text == "") {
      errorSnackBar(message: "You have left confirm password field");
    } else if (password.text != repassword.text) {
      errorSnackBar(message: "Password Mismatches");
    } else {
      var response = await apiHelper.putmetheod(
          url: AppUrls.resetpassword,
          parameters: {"email": email.text, "password": password.text});
      if (response.isSuccessfull) {
        var tempdata = ChangePasswordModel.fromJson(response.data);
        if (tempdata.status) {
          successSnackBar(message: tempdata.message);
          Get.to(() => const Login());
        } else {
          errorSnackBar(message: tempdata.message);
        }
      } else {}
    }
  }
}
