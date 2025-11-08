import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/model/rating/rating.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/snackbar.dart';
import 'package:provider/provider.dart';

class RatingController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();

  bool _loading = false;
  bool get loading => _loading;

  addRating(String id, BuildContext context) async {
    _loading = true;
    notifyListeners();
    var response = await apiHelper.postmetheod(
        url: AppUrls.rating, parameters: {"doctorId": id, "rating": rating});
    if (response.isSuccessfull) {
      RatingModel tempdata = RatingModel.fromJson(response.data);
      if (tempdata.status) {
        // ignore: use_build_context_synchronously
        context.read<DoctorsListController>().getDoctorsList();
        Get.back();

        successSnackBar(message: "Rating Submitted Successfully");
      } else {
        Get.back();
        errorSnackBar(message: tempdata.message);
      }
    } else {
      Get.back();
      errorSnackBar(
          message: "Failed to submit appoinment please try again later");
    }
    notifyListeners();
  }

  String rating = "3";
  changeRating(double r) => rating = r.toString();
}
