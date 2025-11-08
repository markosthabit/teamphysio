import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/forgotpassword.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/login_formflield.dart';
import 'package:provider/provider.dart';
import '../../constants/assets.dart';
import '../login.dart';

class EmailReset extends StatelessWidget {
  const EmailReset({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<ForgotPasswordController>();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
            child: Padding(
                padding: AppDiamensions.screenpadding,
                child: Column(children: [
                  SizedBox(height: size.height / 6),
                  Image.asset(AppAssets.banner,
                      width: 200, fit: BoxFit.contain),
                  SizedBox(height: size.height / 10),
                  Text(
                      "Enter the email assoiated with your account and we'll send an otp to reset your password.",
                      style: AppStyles.s2),
                  const SizedBox(height: 40),
                  LoginFormField(
                      label: "Email",
                      obsure: false,
                      showIcon: false,
                      controller: controller.email,
                      ontap: () {}),
                  const SizedBox(height: 40),
                  PButton(
                      width: double.infinity,
                      ontap: controller.loading
                          ? () {}
                          : () => controller.generateOTP(),
                      label: controller.loading
                          ? "Loading please wait..."
                          : "Continue"),
                  const SizedBox(height: 30),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("No need to reset password ? ", style: AppStyles.s4),
                    InkWell(
                        onTap: controller.loading
                            ? () {}
                            : () => Get.to(() => const Login()),
                        child: Text("Back to Login", style: AppStyles.s5))
                  ])
                ]))));
  }
}
