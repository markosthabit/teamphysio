import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/controller/cancelled.dart';
import 'package:physio/controller/dashboard.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/controller/upcoming.dart';
import 'package:physio/model/registration/registration.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/functions.dart';
import 'package:physio/utils/snackbar.dart';
import 'package:physio/view/dashboard.dart';
import 'package:provider/provider.dart';

class RegistrationController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();

  bool _showpassword = true;
  bool get showpassword => _showpassword;
  void changeShowPassword() {
    _showpassword = !showpassword;
    notifyListeners();
  }

  bool _showcnfrmpassword = true;
  bool get showcnfrmpassword => _showcnfrmpassword;
  void changeShowCnfrmPassword() {
    _showcnfrmpassword = !_showcnfrmpassword;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;

  doRegister(
      {required String name,
      required String email,
      required String mobile,
      required String password,
      required String cnfrmpassword,
      required BuildContext context}) async {
    _loading = true;
    notifyListeners();
    if (name == "") {
      errorSnackBar(message: "You have left name field empty");
    } else if (email == "") {
      errorSnackBar(message: "You have left email field empty");
    } else if (mobile == "") {
      errorSnackBar(message: "You have left mobile field empty");
    } else if (password == "") {
      errorSnackBar(message: "You have left password field empty");
    } else if (cnfrmpassword == "") {
      errorSnackBar(message: "You have left confirm password field empty");
    } else if (name.length <= 3) {
      errorSnackBar(message: "Name should have minimum 3 characters");
    } else if (!emailValidation(email: email)) {
      errorSnackBar(message: "Enter a valid email");
    } else if (mobile.length != 10) {
      errorSnackBar(message: "Mobile number should be 10 digits");
    } else if (password.length < 5) {
      errorSnackBar(message: "password should have minimum 5 characters");
    } else if (cnfrmpassword != password) {
      errorSnackBar(message: "Password Missmatch");
    } else {
      var response = await apiHelper.postmetheod(
          url: AppUrls.register,
          parameters: {
            "name": name,
            "email": email,
            "phone": mobile,
            "password": password
          });
      if (response.isSuccessfull) {
        RegistrationModel data = RegistrationModel.fromJson(response.data);
        if (data.status == true) {
          await LocalService.setlogindata(
              kemail: data.data!.email,
              kname: data.data!.username,
              kid: data.data!.userId,
              ktoken: data.token!);
          // ignore: use_build_context_synchronously
          context.read<ProfileController>().getUserDetails();
          // ignore: use_build_context_synchronously
          context.read<DashBoardController>().changeIndex(0);
          // ignore: use_build_context_synchronously
          context.read<AppoinmentController>().getAppoinments();
          // ignore: use_build_context_synchronously
          context.read<UpcomingController>().getAppoinments();
          // ignore: use_build_context_synchronously
          context.read<CancelledController>().getCancelled();
          Get.offAll(() => const DashBoard());
        } else {
          errorSnackBar(message: data.message);
        }
      } else {
        errorSnackBar(message: response.message);
      }
    }
    _loading = false;
    notifyListeners();
  }
}
