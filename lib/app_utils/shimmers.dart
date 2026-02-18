import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../app_constants/app_sizes.dart';
import 'common_widgets/common_widget.dart';


class Shimmers {

  static carListShimmer(ScrollController scrollController) {
    return ListView.builder(
      itemCount: 1,
      controller: scrollController,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Container(
          height: AppSizes.screenHeight,
          margin: AppSizes.margin0_0_0_10,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child:Shimmer.fromColors(
              baseColor: Colors.grey.withOpacity(0.4),
              highlightColor: Colors.grey.withOpacity(0.7),
              period: const Duration(seconds: 2),
              child:Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(AppSizes.five),
                ),
              )
          ),
        );
      },
    );
  }

  static quizListShimmer(ScrollController scrollController) {
    return ListView.builder(
      itemCount: 5,
      controller: scrollController,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Container(
          height: AppSizes.screenHeight*0.2,
          margin: AppSizes.margin0_0_0_10,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child:Shimmer.fromColors(
              baseColor: Colors.grey.withOpacity(0.4),
              highlightColor: Colors.grey.withOpacity(0.7),
              period: const Duration(seconds: 2),
              child:Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(AppSizes.five),
                ),
              )
          ),
        );
      },
    );
  }

}