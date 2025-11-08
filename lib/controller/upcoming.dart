import 'package:flutter/material.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/upcoming/upcoming.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';

class UpcomingController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();

  UpcomingController() {
    getAppoinments();
  }

  UpcomingData? _data;

  UpcomingData? get data => _data;

  getAppoinments() async {
    var response = await apiHelper.postmetheod(
        url: AppUrls.upcoming, parameters: {"userId": LocalService.id});
    if (response.isSuccessfull) {
      var tempdata = UpcomingAppointmentModel.fromJson(response.data);
      _data = tempdata.data;
    }
    notifyListeners();
  }

  closeAppointments() async {
    _data = null;
    notifyListeners();
  }
}
