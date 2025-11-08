import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:physio/constants/colors.dart';

class PLoading extends StatelessWidget {
  const PLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: LoadingAnimationWidget.discreteCircle(
            color: AppColors.lightgreen,
            size: 40,
            secondRingColor: Colors.white,
            thirdRingColor: Colors.black));
  }
}
