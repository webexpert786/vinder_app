import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';


class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked : (didPop){},
      child: Align(
        alignment: Alignment.center,
        child: Container(
            alignment: Alignment.center,
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.five),
              color: Colors.white,
            ),
            child: LoadingAnimationWidget.threeArchedCircle(
                color: AppColors.primaryColor, size: 35)
        ),
      ),
    );
  }
}
