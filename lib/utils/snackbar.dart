import 'package:flutter/material.dart';
import 'package:get/get.dart';

errorSnackBar(
    {String title = 'Error',
    String? message = 'Something went wrong, Try again!'}) {
  Get.snackbar(title, message ?? 'Something went wrong, Try again!',
      margin: const EdgeInsets.all(10),
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM);
}

successSnackBar(
    {String title = 'Success',
    String message = 'Something went wrong, Try again!'}) {
  Get.snackbar(title, message,
      margin: const EdgeInsets.all(10),
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM);
}

