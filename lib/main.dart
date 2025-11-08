import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:physio/constants/providers.dart';
import 'package:physio/services/local.dart';
import 'package:physio/view/splash_screen.dart';
import 'package:provider/provider.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await LocalService.init();
  runApp(MultiProvider(
      providers: providerDeclaration,
      child: const GetMaterialApp(
          home: SplashScreen(),
          //LocalService.alredyloggedin ? const DashBoard() : const Login(),
          debugShowCheckedModeBanner: false)));
}
