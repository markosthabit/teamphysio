import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/services/local.dart';
import 'package:physio/view/login.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';

import '../utils/functions.dart';

class Pmenu extends StatelessWidget {
  const Pmenu({super.key});

  @override
  Widget build(BuildContext context) {
    var profilec = context.watch<ProfileController>();
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: pAppbar("", false),
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(AppAssets.banner, height: 200, width: 200),
          const SizedBox(height: 30),
          InkWell(
            onTap: () {
              urlLaunch(url: "https://teamappphysio.com/privacy/");
            },
            child: Text("Privacy Policy", style: AppStyles.s14),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              urlLaunch(url: "https://teamappphysio.com/terms/");
            },
            child: Text("Terms and Conditions", style: AppStyles.s14),
          ),

          const SizedBox(height: 20),
          // Text("About Us", style: AppStyles.s14),
          InkWell(
            onTap: () {
              urlLaunch(url: "https://teamappphysio.com/about/");
            },
            child: Text("About Us", style: AppStyles.s14),
          ),
          const SizedBox(height: 30),
          PButton(
              width: double.infinity,
              ontap: () async {
                await LocalService.removeloggingdata();
                Get.offAll(() => const Login());
              },
              label: "Log Out")
        ]));
  }
}
