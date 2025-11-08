import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/controller/cancelled.dart';
import 'package:physio/controller/dashboard.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/controller/upcoming.dart';
import 'package:physio/model/login/login.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/functions.dart';
import 'package:physio/utils/snackbar.dart';
import 'package:physio/view/dashboard.dart';
import 'package:provider/provider.dart';
import '../constants/urls.dart';

class LoginController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();
  TextEditingController email = TextEditingController();
  TextEditingController ppassword = TextEditingController();

  bool _showpassword = true;
  bool get showpassword => _showpassword;
  changeShowPassword() {
    _showpassword = !showpassword;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;

  doLogin(String email, String password, BuildContext context) async {
    _loading = true;
    notifyListeners();
    if (email == "") {
      errorSnackBar(message: "You have left email field empty");
    } else if (password == "") {
      errorSnackBar(message: "You have left password field empty");
    } else if (!emailValidation(email: email)) {
      errorSnackBar(message: "Enter a valid Email");
    } else {
      var response = await apiHelper.postmetheod(
          url: AppUrls.login,
          parameters: {"email": email, "password": password});
      if (response.isSuccessfull) {
        LoginModel tempdata = LoginModel.fromJson(response.data);
        if (tempdata.status == true) {
          await LocalService.setlogindata(
              kemail: tempdata.data!.email,
              kname: tempdata.data!.username,
              kid: tempdata.data!.userId,
              ktoken: tempdata.jwt!);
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
          errorSnackBar(message: tempdata.message);
        }
      } else {
        errorSnackBar(message: response.message);
      }
    }
    ppassword.text = "";
    _loading = false;
    notifyListeners();
  }
}
