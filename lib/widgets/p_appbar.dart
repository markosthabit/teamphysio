import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/styles.dart';

AppBar pAppbar(String label, bool showicon) => AppBar(
    centerTitle: true,
    backgroundColor: Colors.white,
    elevation: 0,
    leading: showicon
        ? IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Get.back())
        : const SizedBox(),
    title: Text(label, style: AppStyles.s11));
