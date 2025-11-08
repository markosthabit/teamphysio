import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/controller/appoinments.dart';
import 'package:provider/provider.dart';

Future<void> cancelAppoinemnt(BuildContext context, String i) async {
  return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
            title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [Text('Cancel!')]),
            content: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('Are you really want to cancel?',
                      style: TextStyle(fontSize: 15))
                ]),
            actions: <Widget>[
              TextButton(
                  style: TextButton.styleFrom(
                      backgroundColor: AppColors.lightgreen,
                      foregroundColor: AppColors.white),
                  onPressed: () async {
                    await context
                        .read<AppoinmentController>()
                        .cancelAppoinments(i);
                    // ignore: use_build_context_synchronously
                    Navigator.of(context).pop();
                  },
                  child: const Text('Yes',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15))),
              const SizedBox(width: 15),
              Container(
                  margin: const EdgeInsets.only(right: 50),
                  child: TextButton(
                      style: TextButton.styleFrom(
                          backgroundColor: AppColors.lightgreen,
                          foregroundColor: AppColors.white),
                      onPressed: () => Get.back(),
                      child: const Text('No',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15))))
            ]);
      });
}
