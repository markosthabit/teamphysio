import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:physio/widgets/main_button.dart';

void locationPermissionDenied() => Get.dialog(
    AlertDialog(
        title: const Text('Location'),
        content: const Text(
            "Enable Permission to Access Location when app is open."),
        actions: [
          TextButton(
              onPressed: () async {
                await Geolocator.openAppSettings();
                exit(0);
              },
              child: const Text('Go to Settings'))
        ]),
    barrierDismissible: false);

void mobileLocationDenied() => Get.dialog(
    AlertDialog(
        title: const Text('Location',
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)),
        content: const Text("Enable Location Service to use this app",
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [Center(child: PButton(width: 100, ontap: () => Get.back(), label: "Okey"))]),
    barrierDismissible: false);
