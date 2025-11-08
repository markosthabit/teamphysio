import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/utils/error_screen.dart';
import 'package:physio/utils/loading.dart';
import 'package:physio/view/profile/edit_profile.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<ProfileController>();
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: pAppbar("User Profile", false),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PButton(
                width: double.infinity,
                ontap: () => Get.to(() => const EditProfile()),
                label: "Edit Profile"),
            const SizedBox(height: 20),
          ],
        ),
        body: controller.loading
            ? const PLoading()
            : controller.error
                ? ErrorScreen(message: controller.message)
                : Padding(
                    padding: AppDiamensions.screenpadding,
                    child: Column(children: [
                      const SizedBox(height: 10),
                      Image.asset(AppAssets.person, height: 150),
                      const SizedBox(height: 40),
                      profileText(
                          label: "Name", value: controller.data.username),
                      profileText(
                          label: "NIC",
                          value: controller.data.nic ?? "Not Available"),
                      profileText(
                          label: "Birth Date",
                          value: controller.data.dob ?? "Not Available"),
                      profileText(label: "Email", value: controller.data.email),
                      profileText(label: "Phone", value: controller.data.phone),
                      profileText(
                          label: "Address",
                          value: controller.data.address ?? "Not Available"),
                    ])));
  }
}

Widget profileText({required String label, required String value}) => Padding(
    padding: const EdgeInsets.all(10),
    child: Row(children: [
      SizedBox(width: 100, child: Text(label, style: AppStyles.s12)),
      const Text(":  "),
      Expanded(
          child:
              Text(value, style: AppStyles.s12.copyWith(color: Colors.black))),
    ]));
