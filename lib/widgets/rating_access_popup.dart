import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/widgets/main_button.dart';

Future<void> ratingAccessDenied(BuildContext context, String name) async {
  return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            content: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: SingleChildScrollView(
                    child: Column(children: [
                  Text(
                      "You can't rate $name as you don't have any previous appointments with this doctor",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  PButton(width: 100, ontap: () => Get.back(), label: "Okey")
                ]))));
      });
}
