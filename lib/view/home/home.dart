import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/view/home/cancelled.dart';
import 'package:physio/view/home/doctorslist.dart';
import 'package:physio/view/home/upcoming.dart';
import 'package:physio/view/map.dart';
import 'package:physio/widgets/search_formfield.dart';
import 'package:provider/provider.dart';
import 'package:simple_tooltip/simple_tooltip.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    var profilec = context.watch<ProfileController>();
    var docc = context.watch<DoctorsListController>();
    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: GestureDetector(
          onTap: () => docc.changeToolTipShow(),
          child: Column(children: [
            const SizedBox(height: 30),
            Padding(
                padding: AppDiamensions.screenpadding,
                child: Row(children: [
                  Expanded(
                      child: Text("Hello, ${profilec.username}",
                          style: AppStyles.s1)),
                  Container(
                      margin: const EdgeInsets.all(10),
                      child: Image.asset(AppAssets.person, height: 100))
                ])),
            Expanded(
                child: SingleChildScrollView(
                    child: Column(children: [
              const UpcomingAppoinments(),
              const CancelledAppoinments(),
              Padding(
                  padding: AppDiamensions.screenpadding,
                  child: StickyHeader(
                      header: Container(
                          color: Colors.grey.shade100,
                          child: Column(children: [
                            Row(children: [
                              Text("Nearby Doctors", style: AppStyles.s8),
                              const Spacer(),
                              SimpleTooltip(
                                  tooltipTap: () => docc.changeToolTipShow(),
                                  arrowBaseWidth: 10,
                                  arrowLength: 10,
                                  arrowTipDistance: 0,
                                  tooltipDirection: TooltipDirection.left,
                                  hideOnTooltipTap: true,
                                  ballonPadding: const EdgeInsets.all(0),
                                  targetCenter: const Offset(50, 0),
                                  borderColor: AppColors.lightgreen,
                                  animationDuration:
                                      const Duration(milliseconds: 150),
                                  borderWidth: 2,
                                  backgroundColor: AppColors.lightgreen,
                                  show: docc.showtooltip,
                                  content: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text("Change Location ",
                                            style: TextStyle(
                                                letterSpacing: 0,
                                                color: Colors.white,
                                                fontSize: 10,
                                                decoration:
                                                    TextDecoration.none)),
                                        Container(
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.red),
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: const Icon(Icons.close,
                                                color: Colors.red, size: 10))
                                      ]),
                                  child: InkWell(
                                      onTap: () {
                                        Get.to(() => const AppMap());
                                        docc.changeToolTipShow();
                                      },
                                      child: Row(children: [
                                        const Icon(Icons.location_on,
                                            color: AppColors.lightgreen,
                                            size: 18),
                                        Text(docc.city, style: AppStyles.s9)
                                      ])))
                            ]),
                            const SizedBox(height: 15),
                            const SearchFormField(),
                            const SizedBox(height: 10)
                          ])),
                      content: const DoctorsList()))
            ])))
          ]),
        ));
  }
}
