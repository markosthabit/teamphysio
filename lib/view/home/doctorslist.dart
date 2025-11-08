import 'package:flutter/material.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/utils/error_screen.dart';
import 'package:physio/utils/loading.dart';
import 'package:physio/widgets/doctors_card.dart';
import 'package:provider/provider.dart';

class DoctorsList extends StatelessWidget {
  const DoctorsList({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<DoctorsListController>();
    return controller.loading
        ? SizedBox(
            height: AppDiamensions.height(context, 2), child: const PLoading())
        : controller.error
            ? SizedBox(
                height: AppDiamensions.height(context, 2),
                child: ErrorScreen(message: controller.message))
            : controller.listenpty
                ? SizedBox(
                    height: AppDiamensions.height(context, 2),
                    child:
                        Center(child: ErrorScreen(message: controller.message)))
                : RefreshIndicator(
                    onRefresh: () => controller.getDoctorsList(),
                    child: ListView.builder(
                        padding: const EdgeInsets.all(0),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.data.length,
                        shrinkWrap: true,
                        itemBuilder: (_, i) => (controller.data[i].clinicName
                                    .trim()
                                    .toLowerCase()
                                    .contains(controller.search
                                        .toLowerCase()
                                        .trim()) ||
                                controller.data[i].speciality
                                    .toLowerCase()
                                    .trim()
                                    .contains(controller.search
                                        .toLowerCase()
                                        .trim()) ||
                                controller.data[i].name
                                    .trim()
                                    .toLowerCase()
                                    .contains(
                                        controller.search.toLowerCase().trim()))
                            ? DoctorsCard(index: i)
                            : const SizedBox()));
  }
}
