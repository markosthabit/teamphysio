import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/constants/styles.dart';

class PasswordResetCard extends StatelessWidget {
  final String label;
  final String sublabel;
  final IconData icon;
  final Function ontap;
  const PasswordResetCard(
      {super.key,
      required this.icon,
      required this.label,
      required this.ontap,
      required this.sublabel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () => ontap(),
        child: Card(
            elevation: 3,
            child: Container(
                margin: const EdgeInsets.all(20),
                child: Column(children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(icon, color: AppColors.lightgreen, size: 40),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(label, style: AppStyles.s6),
                              const SizedBox(height: 3),
                              Text(sublabel, style: AppStyles.s2)
                            ])
                      ])
                ]))));
  }
}
