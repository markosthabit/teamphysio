import 'package:flutter/material.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<ProfileController>();
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: pAppbar("Edit Profile", true),
        bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
          PButton(
              width: double.infinity,
              ontap: controller.puploading
                  ? () {}
                  : () => controller.updateProfile(),
              label: controller.puploading
                  ? "Loading please wait..."
                  : "Update Profile"),
          const SizedBox(height: 20)
        ]),
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Column(children: [
                const SizedBox(height: 10),
                Image.asset(AppAssets.person, height: 150),
                const SizedBox(height: 40),
                editProfileItem(label: "Name", controller: controller.name),
                editProfileItem(label: "NIC", controller: controller.nic),
                InkWell(
                    onTap: () async {
                      DateTime? a = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(), //get today's date
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now());
                      controller.dob.text = "${a!.year}-${a.month}-${a.day}";
                    },
                    child: editProfileItem(
                        label: "DOB",
                        controller: controller.dob,
                        enable: false)),
                editProfileItem(label: "Email", controller: controller.email),
                editProfileItem(label: "Phone", controller: controller.phone),
                editProfileItem(
                    label: "Address", controller: controller.adress),
              ])),
        ));
  }
}

Widget editProfileItem(
        {required String label,
        required TextEditingController controller,
        bool enable = true}) =>
    Column(children: [
      Row(children: [
        SizedBox(width: 80, child: Text(label, style: AppStyles.s12)),
        Expanded(
            child: Container(
                padding: const EdgeInsets.fromLTRB(10, 3, 10, 3),
                decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(10)),
                child: TextField(
                    enabled: enable,
                    controller: controller,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        hintText: label,
                        hintStyle: const TextStyle(fontSize: 17)))))
      ]),
      const SizedBox(height: 15)
    ]);
