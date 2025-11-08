import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/appoinments/appoinments.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/functions.dart';
import 'package:physio/utils/snackbar.dart';
import '../model/user details/user_details.dart';

class ProfileController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();
  ProfileController() {
    getUserDetails();
    setUserName();
  }
  TextEditingController name = TextEditingController();
  TextEditingController nic = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController adress = TextEditingController();

  setDataToEditProfile(UserDetailsData a) {
    name.text = a.username;
    nic.text = a.nic ?? "";
    dob.text = a.dob ?? "";
    email.text = a.email;
    phone.text = a.phone;
    adress.text = a.address ?? "";
  }

  //............................................................get user details
  bool _loading = true;
  bool _error = false;
  String _message = "";
  String _username = LocalService.name!;
  late UserDetailsData _data;

  bool get error => _error;
  bool get loading => _loading;
  String get message => _message;
  String get username => _username;
  UserDetailsData get data => _data;

  getUserDetails() async {
    _username = LocalService.name!;
    _loading = true;
    _error = false;
    _message = "";
    notifyListeners();
    var response = await apiHelper.postmetheod(
        url: AppUrls.userdetails, parameters: {"userId": LocalService.id});
    if (response.isSuccessfull) {
      UserDetailsModel tempdata = UserDetailsModel.fromJson(response.data);
      if (tempdata.status == true) {
        _error = false;
        _loading = false;
        _data = tempdata.user_data!;
        _username = _data.username;
        await LocalService.updateLoggingdata(_data.username);
        setDataToEditProfile(_data);
      }
    } else {
      _error = true;
      _message = response.message;
    }
    notifyListeners();
  }

//...........................................................Update user details
  bool _puploading = false;
  bool get puploading => _puploading;
  updateProfile() async {
    _puploading = true;
    notifyListeners();
    if (data.username == name.text &&
        data.dob == dob.text &&
        data.address == adress.text &&
        data.email == email.text &&
        data.nic == nic.text &&
        data.phone == phone.text) {
      errorSnackBar(message: "Change any data to update your profile");
    } else if (name.text == "") {
      errorSnackBar(message: "Name field cannot be empty");
    } else if (email.text == "") {
      errorSnackBar(message: "Email field cannot be empty");
    } else if (phone.text == "") {
      errorSnackBar(message: "Phone Number field cannot be empty");
    } else if (dob.text == "") {
      errorSnackBar(message: "Date of birth cannot be empty");
    } else if (adress.text == "") {
      errorSnackBar(message: "Address cannot be empty");
    } else if (name.text.length < 5) {
      errorSnackBar(message: "Name should have minimum 5 charechters");
    } else if (!emailValidation(email: email.text)) {
      errorSnackBar(message: "Enter a valid email");
    } else if (adress.text.length < 10) {
      errorSnackBar(message: "Address should have minimum 10 charechters");
    } else {
      var response =
          await apiHelper.putmetheod(url: AppUrls.updateprofile, parameters: {
        "userId": LocalService.id,
        "name": name.text,
        "email": email.text,
        "phone": phone.text,
        "dob": dob.text,
        "nic": nic.text,
        "address": adress.text
      });
      if (response.isSuccessfull) {
        AppoinmentsModel tempdata = AppoinmentsModel.fromJson(response.data);
        if (tempdata.status) {
          Get.back();
          successSnackBar(message: "Profile updated successfully");
          getUserDetails();
        } else {
          Get.back();
          errorSnackBar(
              message: "Failed to update profile please try again later");
        }
      } else {
        Get.back();
        errorSnackBar(
            message: "Failed to update profile please try again later");
      }
    }
    _puploading = false;
    notifyListeners();
  }

  setUserName() {
    _username = LocalService.name!;
    notifyListeners();
  }
}
