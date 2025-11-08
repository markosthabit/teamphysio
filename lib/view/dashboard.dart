import 'dart:math';

import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/controller/dashboard.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/view/booking.dart';
import 'package:physio/view/home/home.dart';
import 'package:physio/view/menu.dart';
import 'package:physio/view/profile/profile.dart';
import 'package:provider/provider.dart';
import 'dart:developer' as dev;

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<DashBoardController>();
    return Scaffold(
        body: WillPopScope(
            onWillPop: () async {
              if (controller.currentinde == 0) {
                return true;
              } else {
                controller.changeIndex(0);
              }
              return false;
            },
            child: Center(
                child: dashBoardWidget.elementAt(controller.currentinde))),
        bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.menu_open_sharp), label: 'Booking'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Profile'),
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu')
            ],
            currentIndex: controller.currentinde,
            unselectedItemColor: Colors.black,
            selectedItemColor: AppColors.lightgreen,
            onTap: (_) {
              context.read<DoctorsListController>().changeToolTipShow();
              controller.changeIndex(_);
            }));
  }
}

List<Widget> dashBoardWidget = <Widget>[
  const Home(),
  const Booking(),
  const Profile(),
  const Pmenu()
];
