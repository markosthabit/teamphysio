import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/login.dart';
import 'package:physio/view/forgot%20password/email_reset.dart';
import 'package:physio/view/registration.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/login_formflield.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<LoginController>();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
            child: Padding(
                padding: AppDiamensions.screenpadding,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: size.height / 14),
                      Image.asset(AppAssets.banner,
                          height: 150, width: 200, fit: BoxFit.contain),
                      const SizedBox(height: 40),
                      Text("Sign In", style: AppStyles.s1),
                      const SizedBox(height: 8),
                      Text("Sign in to see your appointments.",
                          style: AppStyles.s2),
                      const SizedBox(height: 50),
                      LoginFormField(
                          label: "Email Address",
                          obsure: false,
                          showIcon: false,
                          controller: controller.email,
                          ontap: () {}),
                      const SizedBox(height: 30),
                      LoginFormField(
                          label: "Password",
                          obsure: controller.showpassword,
                          showIcon: true,
                          controller: controller.ppassword,
                          ontap: () => controller.changeShowPassword()),
                      const SizedBox(height: 20),
                      TextButton(
                          onPressed: () => Get.to(() => const EmailReset()),
                          child: Text('Forgot Password', style: AppStyles.s3)),
                      const SizedBox(height: 20),
                      PButton(
                          width: double.infinity,
                          ontap: controller.loading
                              ? () {}
                              : () async => await controller.doLogin(
                                  controller.email.text,
                                  controller.ppassword.text,
                                  context),
                          label: controller.loading
                              ? "Logging in please wait..."
                              : "Secure Login"),
                      const SizedBox(height: 30),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don’t have an account ? ",
                                style: AppStyles.s4),
                            InkWell(
                                onTap: () => Get.to(() => const Registration()),
                                child: Text("Sign Up", style: AppStyles.s5))
                          ])
                    ]))));
  }
}
