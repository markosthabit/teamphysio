import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';

class PButton extends StatelessWidget {
  final double width;
  final Function ontap;
  final String label;
  final double height;
  const PButton(
      {super.key,
      required this.width,
      required this.ontap,
      required this.label,
      this.height = 45});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () => ontap(),
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            width: width,
            height: height,
            decoration: BoxDecoration(
                color: AppColors.lightgreen,
                borderRadius: BorderRadius.circular(10)),
            child: Center(child: Text(label, style: AppStyles.s7))));
  }
}
