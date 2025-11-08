import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/controller/chat.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/utils/functions.dart';
import 'package:physio/view/doctor/chat.dart';
import 'package:physio/view/doctor/create_appoinments.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:physio/widgets/rating_access_popup.dart';
import 'package:physio/widgets/rating_popup.dart';
import 'package:provider/provider.dart';

class DoctorDetails extends StatelessWidget {
  final int index;

  const DoctorDetails({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<DoctorsListController>();
    var data = controller.data[index];
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: pAppbar("Doctors Profile", true),
        bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
          PButton(
              width: double.infinity,
              ontap: () {
                var ac = context.read<AppoinmentController>();
                ac.clearData();
                ac.changeSelectedDate(DateTime.now(), data.docId.toString());

                Get.to(
                    () => CreateAppoinment(docid: data.docId, name: data.name));
              },
              label: "Book Appointment"),
          const SizedBox(height: 20)
        ]),
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.fromLTRB(25, 10, 25, 0),
                child: Column(children: [
                  Image.network(data.profileImg, height: 100, width: 250),
                  const SizedBox(height: 20),
                  Text(data.name, style: AppStyles.s1),
                  const SizedBox(height: 20),
                  Text(data.speciality,
                      style: AppStyles.s2, textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        doctorDetailsIcon(
                            label: "Call",
                            icon: Icons.phone,
                            ontap: () => callNumber(data.phone)),
                        doctorDetailsIcon(
                            label: "Message",
                            icon: Icons.message,
                            ontap: () {
                              context
                                  .read<ChatController>()
                                  .setDoctorMail(data.docId.toString());
                              Get.to(() => Chat(docid: data.docId));
                            }),
                        doctorDetailsIcon(
                            label: "Map",
                            icon: Icons.share_location_outlined,
                            ontap: () => launchMap(
                                lat: data.latitude.toString(),
                                long: data.longitude.toString())),
                        doctorDetailsIcon(
                            label: data.experience,
                            icon: Icons.medical_services_outlined,
                            ontap: () {}),
                        doctorDetailsIcon(
                            label: data.rating.toString(),
                            icon: Icons.star_outline_outlined,
                            ontap: () {
                              if (!data.ratingStatus) {
                                ratingAccessDenied(context, data.name);
                              } else {
                                doctorRating(context, data.name, data.docId,
                                    data.indRating);
                              }
                            })
                      ]),
                  const SizedBox(height: 20),
                  Row(children: [Text("About me", style: AppStyles.s13)]),
                  const Divider(),
                  Text(controller.data[index].about, style: AppStyles.s11),
                  const SizedBox(height: 20),
                  Row(children: [Text("Details", style: AppStyles.s13)]),
                  const Divider(),
                  doctorDetailsText(label: "Clinic", value: data.clinicName),
                  doctorDetailsText(
                      label: "Registration Number", value: data.regnum),
                  doctorDetailsText(
                      label: "Qualifications", value: data.qualifications),
                  doctorDetailsText(label: "Phone", value: data.phone),
                  doctorDetailsText(label: "Email", value: data.email),
                  doctorDetailsText(
                      label: "Language Known", value: data.languages),
                  doctorDetailsText(label: "Fee Charges", value: data.fee),
                  const SizedBox(height: 50),
                ]))));
  }
}

Widget doctorDetailsText({required String label, required String value}) =>
    Column(children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Text(label, style: AppStyles.s15)),
        const Text(":  "),
        Expanded(child: Text(value, style: AppStyles.s11))
      ]),
      const SizedBox(height: 10)
    ]);

Widget doctorDetailsIcon(
        {required String label,
        required IconData icon,
        required Function ontap}) =>
    InkWell(
        onTap: () => ontap(),
        child: Column(children: [
          Icon(icon, color: AppColors.lightgreen),
          const SizedBox(height: 3),
          Text(label, style: const TextStyle(color: AppColors.black))
        ]));
