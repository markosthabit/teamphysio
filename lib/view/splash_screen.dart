import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/assets.dart';
import '../services/local.dart';
import 'dashboard.dart';
import 'login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await checkAlreadyLogged();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Image.asset(AppAssets.splashScreen,
              width: Get.width, fit: BoxFit.contain),

          // Image.asset(AppAssets.splashScreen,
          //     height: 150, width: 200, fit: BoxFit.contain),
        ),
      ),
    );
  }

  Future<void> checkAlreadyLogged() async {
    Future.delayed(
      const Duration(milliseconds: 1000),
      () async {
        LocalService.alredyloggedin
            ? Get.off(() => const DashBoard())
            : Get.off(() => const Login());
      },
    );
  }
}
