import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/widgets/appoinment_cancel.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:provider/provider.dart';

import '../controller/doctorslist.dart';
import '../view/doctor/doctor_details.dart';

class UpcomingCard extends StatelessWidget {
  final int i;
  final bool showcancel;
  const UpcomingCard({super.key, required this.i, this.showcancel = false});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<AppoinmentController>();
    var data = controller.data[i];
    // var data = controller.data[index];

    return InkWell(
        onTap: () {},
        child: Container(
            margin: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade400,
                      offset: const Offset(1.0, 1.0),
                      blurRadius: 1.0,
                      spreadRadius: 2.0)
                ]),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      margin: const EdgeInsets.all(9),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            bookingCardText(
                                "Booking ID", data.bookingID.toString()),
                            bookingCardText(
                                "App No", data.appointmentNumber.toString())
                          ])),
                  const SizedBox(height: 5),
                  Text(data.doctorName,
                      style: const TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18)),
                  const SizedBox(height: 5),
                  Text(data.doctorSpeciality,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: AppColors.lightgreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  const SizedBox(height: 5),
                  Text(data.clinicName,
                      style: const TextStyle(
                          color: AppColors.black, fontSize: 15)),
                  Container(
                      margin: const EdgeInsets.all(5),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            bookingCartIconText(
                                data.appointmentDate, Icons.calendar_month),
                            bookingCartIconText(
                                data.consultingTime, Icons.timelapse)
                          ])),
                  Visibility(
                      visible: showcancel,
                      child: PButton(
                          width: 100,
                          ontap: () => cancelAppoinemnt(
                              context, data.bookingID.toString()),
                          label: "Cancel",
                          height: 30))
                ])));
  }
}

Widget bookingCardText(String label, String value) => Row(children: [
      Text(label, style: AppStyles.s11),
      Text(": ", style: AppStyles.s11.copyWith(fontWeight: FontWeight.bold)),
      Text(value, style: AppStyles.s11.copyWith(fontWeight: FontWeight.bold))
    ]);

Widget bookingCartIconText(String label, IconData icon) =>
    Row(children: [Icon(icon), const SizedBox(width: 5), Text(label)]);
