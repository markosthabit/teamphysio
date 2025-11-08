import 'package:flutter/material.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/controller/cancelled.dart';
import 'package:physio/widgets/close_button.dart';
import 'package:provider/provider.dart';

class CancelledAppoinments extends StatelessWidget {
  const CancelledAppoinments({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<CancelledController>();
    return controller.data != null
        ? ListView.builder(
            padding: const EdgeInsets.all(0),
            physics:const BouncingScrollPhysics(),
            shrinkWrap: true,
            itemCount: controller.data!.length,
            itemBuilder: (_, i) => Stack(clipBehavior: Clip.none, children: [
                  Container(
                      margin: const EdgeInsets.only(
                          bottom: 20, top: 0, left: 15, right: 15),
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
                      child: Text(
                          "Your Appoinment with ${controller.data![i].doctorName} with Booking Id : ${controller.data![i].bookingID} on ${controller.data![i].appointmentDate} has cancelled by doctor")),
                  closebutton(ontap: () async {
                    await context
                        .read<AppoinmentController>()
                        .cancelAppoinments(
                            controller.data![i].bookingID.toString());
                    controller.getCancelled();
                  })
                ]))
        : Container();
  }
}
