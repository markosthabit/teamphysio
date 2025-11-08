import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalService {
  static SharedPreferences? prefs;
  static Future init() async {
    prefs = await SharedPreferences.getInstance();
    getLoginData();
  }

  static bool alredyloggedin = prefs!.getBool('userloggedin') ?? false;
  static String? name;
  static int? id;
  static String? token;
  static String? email;

  static Future setlogindata(
      {required String kname,
      required int kid,
      required String ktoken,
      required String kemail}) async {
    id = kid;
    name = kname;
    token = ktoken;
    email = kemail;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('userloggedin', true);
    await prefs.setString('name', kname);
    await prefs.setString('token', ktoken);
    await prefs.setInt('id', kid);
    await prefs.setString("email", kemail);
    id = kid;
    name = kname;
    token = ktoken;
    email = kemail;
  }

  static Future getLoginData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name');
    id = prefs.getInt('id');
    token = prefs.getString('token');
    email = prefs.getString("email");
  }

  static Future removeloggingdata() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('userloggedin', false);
    await prefs.remove('name');
    await prefs.remove('id');
    await prefs.remove('token');
    await prefs.remove('email');
    alredyloggedin = false;
    name = null;
    id = null;
    token = null;
    email = null;
  }

  static Future updateLoggingdata(String kname) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', kname);
  }

  static Future printLocaldbdata() async {
    if (kDebugMode) {
      print('----------------------------------------');
      print('------DATA SAVED IN LOCAL DATABASE------');
      print('----------------------------------------');
      print('accesskeyy   : ${LocalService.id}');
      print('apikey       : ${LocalService.name}');
      print('accesscode   : ${LocalService.token}');
      print('----------------------------------------');
    }
  }
}
