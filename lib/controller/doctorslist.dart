import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/services/local.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/functions.dart';
import '../model/doctors list/doctors_list.dart';

class DoctorsListController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();

  DoctorsListController() {
    getLocation();
  }

  double latitude1 = 9.931233;
  double longitude1 = 76.267303;

  double? currentLat;
  double? currentLong;

  getLocation() async {
    _showtooltip = false;
    notifyListeners();
    bool a = await determinePosition();
    if (!a) {
      _loading = false;
      _error = true;
      _message = "Enable Location Service ";
      _showtooltip = true;
      notifyListeners();
    } else {
      var position = await Geolocator.getCurrentPosition();
      currentLat = position.latitude;
      currentLong = position.longitude;
      latitude1 = position.latitude;
      longitude1 = position.longitude;
      _showtooltip = true;
      changeCity();
    }
  }

  changePosition(double lat, double lon) {
    latitude1 = lat;
    longitude1 = lon;
    changeCity();
  }

  bool _loading = true;
  bool _listempty = false;
  bool _error = false;
  String _message = "";
  late List<DoctorsDataModel> _data;

  bool get error => _error;
  bool get loading => _loading;
  bool get listenpty => _listempty;
  String get message => _message;
  List<DoctorsDataModel> get data => _data;

  getDoctorsList() async {
    _loading = true;
    _error = false;
    _message = "";
    notifyListeners();
    var response = await apiHelper.postmetheod(
        url: AppUrls.doctors,
        parameters: {
          "latitude": latitude1,
          "longitude": longitude1,
          "userid": LocalService.id
        });
    if (response.isSuccessfull) {
      DoctorsListModel tempdata = DoctorsListModel.fromJson(response.data);
      if (tempdata.status == true) {
        _error = false;
        _loading = false;
        if (tempdata.Data_found == true) {
          _data = tempdata.data!;
          _listempty = false;
        } else {
          _listempty = true;
          _error = true;
          _message = tempdata.message;
        }
      } else {
        _listempty = true;
        _error = true;
        _message = tempdata.message;
      }
    } else {
      _error = true;
      _message = response.message;
    }
    notifyListeners();
  }

  String _search = "";
  String get search => _search;
  changeSearchData(String data) {
    _search = data;
    notifyListeners();
  }

  String _city = "Location";
  String get city => _city;
  changeCity() async {
    List<Placemark> data = await getLocationDetails(latitude1, longitude1);
    _city = data[0].locality ?? "Location";
    getDoctorsList();
  }

  String claculateDistance(double lat2, double long2) {
    return "${(Geolocator.distanceBetween(lat2, long2, currentLat!, currentLong!) / 1000).toStringAsFixed(0)} km";
  }

  bool _showtooltip = true;
  bool get showtooltip => _showtooltip;
  changeToolTipShow() {
    _showtooltip = false;
    notifyListeners();
  }
}
