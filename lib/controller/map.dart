import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:physio/utils/functions.dart';
import 'package:http/http.dart' as http;
import 'dart:developer' as dev;

class MapController with ChangeNotifier {
  late GoogleMapController mapController;
  TextEditingController searchcontroller = TextEditingController();

  MapController() {
    getCurrentLocation();
  }

  String _city = "";
  double _lat = 37.42796133580664;
  double _lon = -122.085749655962;
  double get lat => _lat;
  double get lon => _lon;
  String get city => _city;

  searchLocation() async {
    String url =
        //"https://maps.googleapis.com/maps/api/geocode/json?address=${searchcontroller.text}&key=AIzaSyBg5ZYNi18led_IagH-M34KJpZNv7Dx1E4"; //AIzaSyDy3Rzk-XTAYChohLh292AJH_VFyTlYm9A";

        "https://maps.googleapis.com/maps/api/geocode/json?address=${searchcontroller.text}&key=AIzaSyDy3Rzk-XTAYChohLh292AJH_VFyTlYm9A";
    http.Response response = await http.get(Uri.parse(url));
    Map data = json.decode(response.body);
    dev.log(data.toString());

    var lat = data["results"][0]["geometry"]["location"]["lat"];
    var lng = data["results"][0]["geometry"]["location"]["lng"];
    changeLocation(latitude: lat, longitude: lng);
  }

  getCurrentLocation() async {
    var position = await Geolocator.getCurrentPosition();
    _lat = position.latitude;
    _lon = position.longitude;
    getDetails();
  }

  changeLocation({required double latitude, required double longitude}) {
    _lat = latitude;
    _lon = longitude;
    getDetails();
  }

  getDetails() async {
    List<Placemark> data = await getLocationDetails(lat, lon);
    _city = data[0].locality ?? "";
    mapController.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(_lat, _lon), zoom: 15)));
    notifyListeners();
  }

  onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }
}
