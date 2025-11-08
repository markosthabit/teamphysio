import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/view/doctor/doctor_details.dart';
import 'package:provider/provider.dart';

class DoctorsCard extends StatelessWidget {
  final int index;
  const DoctorsCard({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    var controller = context.watch<DoctorsListController>();
    var data = controller.data[index];
    return InkWell(
        onTap: () {
          controller.changeToolTipShow();
          Get.to(DoctorDetails(index: index));
        },
        child: Card(
            elevation: 3,
            child: Container(
                padding: const EdgeInsets.all(10),
                child: Row(children: [
                  Image.network(data.profileImg,
                      width: AppDiamensions.width(context, 3)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text(data.name, style: AppStyles.s10),
                        const SizedBox(height: 10),
                        Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.medical_services,
                                  color: AppColors.darkblack, size: 19),
                              const SizedBox(width: 5),
                              Expanded(
                                  child: Text(data.speciality,
                                      maxLines: 1, style: AppStyles.s11))
                            ]),
                        const SizedBox(height: 10),
                        Row(children: [
                          const Icon(Icons.school,
                              color: AppColors.darkblack, size: 19),
                          const SizedBox(width: 5),
                          Text(data.qualifications, style: AppStyles.s11)
                        ]),
                        const SizedBox(height: 10),
                        Row(children: [
                          const Icon(Icons.home,
                              color: AppColors.darkblack, size: 19),
                          const SizedBox(width: 5),
                          Text(data.clinicName, style: AppStyles.s11)
                        ]),
                        const SizedBox(height: 10),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(children: [
                                const Icon(Icons.share_location_outlined,
                                    color: AppColors.lightgreen),
                                Text(
                                    // ignore: unnecessary_null_comparison
                                    controller.currentLat == null
                                        ? "NA"
                                        : controller.claculateDistance(
                                            data.latitude, data.longitude),
                                    style: AppStyles.s11)
                              ]),
                              Column(children: [
                                const Icon(Icons.medical_services_outlined,
                                    color: AppColors.lightgreen),
                                Text(data.experience, style: AppStyles.s11)
                              ]),
                              Column(children: [
                                const Icon(Icons.star_outline_outlined,
                                    color: AppColors.lightgreen),
                                Text(data.rating.toString(),
                                    style: AppStyles.s11)
                              ])
                            ])
                      ]))
                ]))));
  }
}
