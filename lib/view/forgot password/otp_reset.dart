import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:physio/constants/assets.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/diamentions.dart';
import 'package:physio/constants/styles.dart';
import 'package:physio/controller/forgotpassword.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:provider/provider.dart';

class OtpReset extends StatelessWidget {
  const OtpReset({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<ForgotPasswordController>();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: AppColors.black))),
        body: SingleChildScrollView(
            child: Padding(
                padding: AppDiamensions.screenpadding,
                child: Column(children: [
                  SizedBox(height: size.height / 10),
                  Image.asset(AppAssets.banner,
                      width: 200, fit: BoxFit.contain),
                  const SizedBox(height: 40),
                  Text("Verification Number", style: AppStyles.s1),
                  const SizedBox(height: 30),
                  Text("Enter the OTP here and we can continue !",
                      style: AppStyles.s2),
                  const SizedBox(height: 30),
                  Center(
                      child: OTPTextField(
                          length: 6,
                          width: MediaQuery.of(context).size.width,
                          textFieldAlignment: MainAxisAlignment.spaceAround,
                          fieldWidth: 45,
                          fieldStyle: FieldStyle.box,
                          outlineBorderRadius: 15,
                          style: const TextStyle(fontSize: 17),
                          onChanged: (pin) => controller.setotp(pin),
                          onCompleted: (pin) => controller.setotp(pin))),
                  const SizedBox(height: 40),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("Didn't receive the code ? ", style: AppStyles.s4),
                    InkWell(
                        onTap: () {},
                        child: Text("Resend", style: AppStyles.s5))
                  ]),
                  const SizedBox(height: 40),
                  PButton(
                      width: double.infinity,
                      ontap: () => controller.validateOTP(),
                      label: "Continue"),
                  const SizedBox(height: 30)
                ]))));
  }
}
