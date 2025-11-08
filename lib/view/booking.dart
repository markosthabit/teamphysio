import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/utils/error_screen.dart';
import 'package:physio/utils/loading.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:physio/widgets/upcoming_card.dart';
import 'package:provider/provider.dart';

class Booking extends StatelessWidget {
  const Booking({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<AppoinmentController>();
    return Scaffold(
        appBar: pAppbar("My Appointments", false),
        body: Column(children: [
          Container(
              color: Colors.white,
              child: Row(children: [
                Expanded(
                    child: bookingtab("UpComing", controller.upcomingTab,
                        () => controller.changeTab(true))),
                Expanded(
                    child: bookingtab("History", !controller.upcomingTab,
                        () => controller.changeTab(false))),
              ])),
          const SizedBox(height: 10),
          Builder(builder: (_) {
            if (controller.loading) {
              return const Expanded(child: PLoading());
            }
            if (controller.error) {
              return Expanded(child: ErrorScreen(message: controller.message));
            }
            if (controller.listenpty) {
              return const Expanded(
                  child: ErrorScreen(message: "No Appoinments "));
            }
            return Expanded(
                child: RefreshIndicator(
                    onRefresh: () => controller.getAppoinments(),
                    child: ListView.builder(
                        itemCount: controller.data.length,
                        itemBuilder: (_, index) {
                          return controller.upcomingTab
                              ? controller.data[index].history == 1
                                  ? UpcomingCard(i: index, showcancel: true)
                                  : const SizedBox()
                              : controller.data[index].history == 0
                                  ? UpcomingCard(i: index)
                                  : const SizedBox();
                        })));
          })
        ]));
  }
}

Widget bookingtab(String label, bool selected, Function ontap) => InkWell(
    onTap: () => ontap(),
    child: Column(children: [
      Text(label, style: AppStyles.s6),
      const SizedBox(height: 10),
      Container(
          height: 2, color: selected ? AppColors.lightgreen : Colors.white)
    ]));
