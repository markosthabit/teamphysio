import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';

class LoginFormField extends StatelessWidget {
  final String label;
  final bool obsure;
  final bool showIcon;
  final TextEditingController controller;
  final Function ontap;
  const LoginFormField(
      {required this.label,
      required this.obsure,
      required this.showIcon,
      required this.controller,
      required this.ontap,
      super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: controller,
        keyboardType: TextInputType.multiline,
        obscureText: obsure,
        autofocus: true,
        style: const TextStyle(fontSize: 15, decorationThickness: 0),
        cursorColor: AppColors.darkblack,
        decoration: InputDecoration(
            suffixIcon: IconButton(
                onPressed: () => ontap(),
                icon: (showIcon && !obsure)
                    ? const Icon(Icons.visibility, color: AppColors.darkblack)
                    : (showIcon && obsure)
                        ? const Icon(Icons.visibility_off,
                            color: AppColors.darkblack)
                        : const SizedBox()),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            hintText: label,
            hintStyle: const TextStyle(fontSize: 17),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: AppColors.darkblack, width: 1)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: AppColors.darkblack, width: 1))));
  }
}
