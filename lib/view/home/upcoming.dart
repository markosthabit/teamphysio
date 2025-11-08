import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/upcoming.dart';
import 'package:physio/widgets/appoinment_cancel.dart';
import 'package:physio/widgets/close_button.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/upcoming_card.dart';
import 'package:provider/provider.dart';

class UpcomingAppoinments extends StatelessWidget {
  const UpcomingAppoinments({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<UpcomingController>();
    return controller.data != null
        ? Stack(clipBehavior: Clip.none, children: [
            Container(
                margin: const EdgeInsets.only(
                    bottom: 20, top: 10, left: 15, right: 15),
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
                      Text("Upcoming Appointment",
                          style: AppStyles.s1.copyWith(fontSize: 20)),
                      const SizedBox(height: 10),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            bookingCardText("Booking ID",
                                controller.data!.bookingID.toString()),
                            bookingCardText("Appoinment No",
                                controller.data!.appointmentNumber.toString())
                          ]),
                      const SizedBox(height: 10),
                      Text(controller.data!.doctorSpeciality,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: AppColors.lightgreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 17)),
                      const SizedBox(height: 5),
                      Text(controller.data!.doctorName,
                          style: const TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 17)),
                      Container(
                          margin: const EdgeInsets.all(5),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                bookingCartIconText(
                                    controller.data!.appointmentDate,
                                    Icons.calendar_month),
                                bookingCartIconText(
                                    controller.data!.appointmentTime,
                                    Icons.timelapse)
                              ])),
                      PButton(
                          width: 100,
                          ontap: () => cancelAppoinemnt(
                              context, controller.data!.bookingID.toString()),
                          label: "Cancel",
                          height: 30)
                    ])),
            closebutton(ontap: () => controller.closeAppointments())
          ])
        : Container();
  }
}
