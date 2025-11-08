import 'package:email_validator/email_validator.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:physio/utils/snackbar.dart';
import 'package:physio/widgets/location_popup.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:location/location.dart' as location;

bool emailValidation({required String email}) {
  bool isvalid = EmailValidator.validate(email);
  return isvalid;
}

callNumber(String number) async {
  await FlutterPhoneDirectCaller.callNumber(number);
}

Future<List<Placemark>> getLocationDetails(double lat, double lon) async {
  List<Placemark> data = await placemarkFromCoordinates(lat, lon);
  return data;
}

Future<bool> determinePosition() async {
  bool returmndata = true;
  location.Location locationn = location.Location();
  bool serviceEnabled;
  LocationPermission permission;
  serviceEnabled = await locationn.requestService();
  if (!serviceEnabled) {
    returmndata = false;
    mobileLocationDenied();
  } else {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      returmndata = false;
      locationPermissionDenied();
    } else {}
  }
  return returmndata;
}

launchMap({required String lat, required String long}) async {
  final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$long';
  // ignore: deprecated_member_use
  if (await canLaunch(url)) {
    // ignore: deprecated_member_use
    await launch(url);
  } else {
    errorSnackBar(title: "Error", message: "Failed to launch Google Map");
  }
}

urlLaunch({required String url}) async {
  // ignore: deprecated_member_use
  // if (await canLaunch(url)) {
  // ignore: deprecated_member_use
  await launch(url);
  // } else {
  //   errorSnackBar(title: "Error", message: "Failed to launch this url");
  // }
}
