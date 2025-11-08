import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/registration.dart';
import 'package:physio/view/login.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/login_formflield.dart';
import 'package:provider/provider.dart';

class Registration extends StatelessWidget {
  const Registration({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<RegistrationController>();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
            child: Padding(
                padding: AppDiamensions.screenpadding,
                child: Column(children: [
                  SizedBox(height: size.height / 8),
                  Image.asset(AppAssets.banner,
                      height: 60, fit: BoxFit.contain),
                  const SizedBox(height: 20),
                  Text("Sign Up", style: AppStyles.s1),
                  const SizedBox(height: 8),
                  Text("Sign Up now to make new appointments.",
                      style: AppStyles.s2),
                  const SizedBox(height: 30),
                  LoginFormField(
                      label: "Full Name",
                      obsure: false,
                      showIcon: false,
                      controller: controller.name,
                      ontap: () {}),
                  const SizedBox(height: 20),
                  LoginFormField(
                      label: "Email Address",
                      obsure: false,
                      showIcon: false,
                      controller: controller.email,
                      ontap: () {}),
                  const SizedBox(height: 20),
                  LoginFormField(
                      label: "Phone Number",
                      obsure: false,
                      showIcon: false,
                      controller: controller.phone,
                      ontap: () {}),
                  const SizedBox(height: 20),
                  LoginFormField(
                      label: "Password",
                      obsure: controller.showpassword,
                      showIcon: true,
                      controller: controller.password,
                      ontap: () => controller.changeShowPassword()),
                  const SizedBox(height: 20),
                  LoginFormField(
                      label: "Confirm Password",
                      obsure: controller.showcnfrmpassword,
                      showIcon: true,
                      controller: controller.confirmpassword,
                      ontap: () => controller.changeShowCnfrmPassword()),
                  const SizedBox(height: 60),
                  PButton(
                      width: double.infinity,
                      ontap: () async => await controller.doRegister(
                          name: controller.name.text,
                          email: controller.email.text,
                          mobile: controller.phone.text,
                          password: controller.password.text,
                          cnfrmpassword: controller.confirmpassword.text,
                          context: context),
                      label: controller.loading
                          ? "Loading Please wait..."
                          : "Create an Account"),
                  const SizedBox(height: 30),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("Already have an account ? ", style: AppStyles.s4),
                    InkWell(
                        onTap: () => Get.to(() => const Login()),
                        child: Text("Sign In", style: AppStyles.s5))
                  ])
                ]))));
  }
}
