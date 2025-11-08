import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:physio/utils/error_screen.dart';
import 'package:physio/utils/loading.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

class CreateAppoinment extends StatelessWidget {
  final int docid;
  final String name;
  const CreateAppoinment({super.key, required this.docid, required this.name});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<AppoinmentController>();
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: pAppbar("Booking", true),
        bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
          controller.selectedshedule != null
              ? PButton(
                  width: double.infinity,
                  ontap: () {
                    controller.createAppoinments(docid);
                    context.read<AppoinmentController>().getAppoinments();
                  },
                  label: controller.crtloading
                      ? "Loading please wait..."
                      : "Book Appoinment")
              : Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  height: 45,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                      child: Text("Book Appoinment", style: AppStyles.s7))),
          const SizedBox(height: 20)
        ]),
        body: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Schedule an online appointment with $name',
                      style: const TextStyle(color: AppColors.darkblack)),
                  const SizedBox(height: 20),
                  const Text('Date',
                      style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20)),
                  const SizedBox(height: 10),
                  const Text('Select a convenient date for your appointment'),
                  TableCalendar(
                      calendarFormat: CalendarFormat.week,
                      firstDay: DateTime.now(),
                      lastDay: DateTime.utc(2100, 1, 1),
                      focusedDay: controller.selectedDay ?? DateTime.now(),
                      calendarStyle: const CalendarStyle(
                          selectedDecoration: BoxDecoration(
                              color: AppColors.lightgreen,
                              shape: BoxShape.circle),
                          selectedTextStyle:
                              TextStyle(color: AppColors.black, fontSize: 15),
                          todayTextStyle: TextStyle(fontSize: 13),
                          weekNumberTextStyle: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold),
                          weekendTextStyle: TextStyle(fontSize: 13),
                          todayDecoration: BoxDecoration(
                              color: Color.fromARGB(255, 188, 246, 123),
                              shape: BoxShape.circle)),
                      selectedDayPredicate: (day) {
                        return isSameDay(controller.selectedDay, day);
                      },
                      onDaySelected: (selectedDay, focusedDay) {
                        controller.changeShedule(null, null);
                        controller.changeSelectedDate(
                            selectedDay, docid.toString());
                      },
                      daysOfWeekStyle: const DaysOfWeekStyle(
                          weekdayStyle: TextStyle(
                              color: AppColors.darkblack, fontSize: 10),
                          weekendStyle: TextStyle(
                              color: AppColors.darkblack, fontSize: 10)),
                      headerStyle: const HeaderStyle(
                          titleCentered: true,
                          titleTextStyle: TextStyle(
                              fontSize: 10, fontWeight: FontWeight.bold),
                          formatButtonVisible: false),
                      daysOfWeekHeight: 10.0,
                      startingDayOfWeek: StartingDayOfWeek.monday,
                      rowHeight: 40.0),
                  const SizedBox(height: 20),
                  const Text('Time Slot',
                      style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20)),
                  const SizedBox(height: 10),
                  const Text('Choose a convenient time for your appointment'),
                  const SizedBox(height: 10),
                  controller.selectedDay == null
                      ? const SizedBox()
                      : controller.sheduleloading
                          ? const Expanded(child: PLoading())
                          : controller.sheduleerror
                              ? Expanded(
                                  child: ErrorScreen(
                                      message: controller.shedulemessage))
                              : Expanded(
                                  child: GridView.builder(
                                      shrinkWrap: true,
                                      itemCount: controller.sheduledata.length,
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                              childAspectRatio: 2.5,
                                              crossAxisCount: 3),
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return InkWell(
                                            onTap: () =>
                                                controller.changeShedule(
                                                    controller
                                                        .sheduledata[index]
                                                        .scheduleId,
                                                    controller
                                                        .sheduledata[index]
                                                        .slotNumber),
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: (controller.selectedshedule ==
                                                                controller
                                                                    .sheduledata[
                                                                        index]
                                                                    .scheduleId &&
                                                            // ignore: unrelated_type_equality_checks
                                                            controller.selectedslot ==
                                                                controller
                                                                    .sheduledata[
                                                                        index]
                                                                    .slotNumber)
                                                        ? Colors.lightGreen
                                                        : Colors.grey.shade200),
                                                margin:
                                                    const EdgeInsets.all(10),
                                                child: Center(
                                                    child: Text(
                                                        controller
                                                            .sheduledata[index]
                                                            .consultingStartingTime,
                                                        style: TextStyle(
                                                            color: (controller.selectedshedule ==
                                                                        controller
                                                                            .sheduledata[
                                                                                index]
                                                                            .scheduleId &&
                                                                    // ignore: unrelated_type_equality_checks
                                                                    controller
                                                                            .selectedslot ==
                                                                        controller
                                                                            .sheduledata[index]
                                                                            .slotNumber)
                                                                ? Colors.white
                                                                : Colors.black)))));
                                      }))
                ])));
  }
}
