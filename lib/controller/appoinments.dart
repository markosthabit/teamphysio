import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/appoinments/appoinments.dart';
import 'package:physio/model/create%20appoinments/create_appoinment.dart';
import 'package:physio/model/schedules/shedules.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/snackbar.dart';

class AppoinmentController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();

  AppoinmentController() {
    getAppoinments();
  }

  clearData() {
    _selectedDay = null;
    _selectedshedule = null;
  }

  bool _upcomingTab = true;
  bool get upcomingTab => _upcomingTab;
  changeTab(bool upcoming) {
    _upcomingTab = upcoming;
    notifyListeners();
  }

  DateTime? _selectedDay;
  DateTime? get selectedDay => _selectedDay;
  changeSelectedDate(DateTime date, String docid) {
    _selectedDay = date;
    notifyListeners();
    getSchedules(docid, "${date.day}-${date.month}-${date.year}");
  }

  int? _selectedshedule;
  int? get selectedshedule => _selectedshedule;
  int? _selectedslot;
  int? get selectedslot => _selectedslot;
  changeShedule(int? sheduleid, int? slotid) {
    _selectedshedule = sheduleid;
    _selectedslot = slotid;
    notifyListeners();
  }

//...............................................................get Appoinments

  bool _loading = true;
  bool _listempty = true;
  bool _error = false;
  String _message = "";
  late List<AppoinmentsData> _data;

  bool get error => _error;
  bool get loading => _loading;
  bool get listenpty => _listempty;
  String get message => _message;
  List<AppoinmentsData> get data => _data;

  getAppoinments() async {
    _loading = true;
    _error = false;
    _listempty = true;
    _message = "";
    notifyListeners();
    var response = await apiHelper.postmetheod(
        url: AppUrls.appoinments, parameters: {"userId": LocalService.id});
    if (response.isSuccessfull) {
      _loading = false;
      var tempdata = AppoinmentsModel.fromJson(response.data);
      if (tempdata.status == true) {
        _listempty = false;

        _data = tempdata.data!;
      } else {
        _listempty = true;
        _message = "No Data Found";
      }
    } else {
      _error = true;
      _message = response.message;
    }
    notifyListeners();
  }

//............................................................Cancel Appoinments

  cancelAppoinments(String id) async {
    var response = await apiHelper.postmetheod(
        url: AppUrls.cancelappoinments, parameters: {"appointmentId": id});
    if (response.isSuccessfull) {
      AppoinmentsModel tempdata = AppoinmentsModel.fromJson(response.data);
      if (tempdata.status) {
        successSnackBar(message: "Appoinments canceled successfully");
        getAppoinments();
      } else {
        errorSnackBar(message: "Failed to cancel appoinment");
      }
    } else {
      errorSnackBar(message: "Failed to cancel appoinment");
    }
  }

//............................................................Create Appoinments
  bool _crtloading = false;
  bool get crtloading => _crtloading;

  createAppoinments(int id) async {
    _crtloading = false;
    notifyListeners();
    var response =
        await apiHelper.postmetheod(url: AppUrls.createappoinment, parameters: {
      "doctorId": id,
      "scheduleId": selectedshedule,
      "appointmentDate":
          "${selectedDay!.year}-${selectedDay!.month}-${selectedDay!.day}",
      "slot": selectedslot
    });
    if (response.isSuccessfull) {
      CreateAppoinmentsModel tempdata =
          CreateAppoinmentsModel.fromJson(response.data);
      if (tempdata.status) {
        Get.back();
        successSnackBar(message: "Appoinment Booked Successfully");
      } else {
        Get.back();
        errorSnackBar(message: tempdata.message);
      }
    } else {
      Get.back();
      errorSnackBar(
          message: "Failed to book appoinmente please try again later");
    }
    getAppoinments();
  }
//.................................................................Get Schedules

  bool _sheduleloading = true;
  bool _sheduleerror = false;
  String _shedulemessage = "";
  late List<SchedulesData> _sheduledata;

  bool get sheduleerror => _sheduleerror;
  bool get sheduleloading => _sheduleloading;
  String get shedulemessage => _shedulemessage;
  List<SchedulesData> get sheduledata => _sheduledata;

  getSchedules(String docid, String date) async {
    _sheduleloading = true;
    _sheduleerror = false;
    notifyListeners();
    var response = await apiHelper.getmetheod(
        url: "${AppUrls.shedules}?docId=$docid&date=$date");
    if (response.isSuccessfull) {
      ScheduleModel tempdata = ScheduleModel.fromJson(response.data);
      if (tempdata.status == true) {
        _sheduleerror = false;
        if (tempdata.Data_found == true) {
          _sheduledata = tempdata.data!;
          _sheduleerror = false;
        } else {
          _sheduleerror = true;
          _shedulemessage = "No Schedules Availabel";
        }
      } else {
        _sheduleerror = true;
        _shedulemessage = "No Schedules Availabel";
      }
    } else {
      _sheduleerror = true;
      _shedulemessage = "No Schedules Availabel";
    }
    _sheduleloading = false;
    notifyListeners();
  }
}
