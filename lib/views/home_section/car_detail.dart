import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import 'package:vinder_carlising_app/app_constants/app_theme_styles.dart';
import 'package:vinder_carlising_app/app_utils/common_widgets/common_widget.dart';
import '../../api_service/api_response/stock_list_response.dart';
import '../../app_constants/app_images.dart';
import '../../app_routes/app_routes.dart';

class CarDetails extends StatelessWidget {
  final StockResult car;
  const CarDetails({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.star_border_outlined,color: AppColors.lightYellow,
              size: AppSizes.twenty,
            ),
            SizedBox(
              width: AppSizes.two,
            ),
            Text("NEW",style: AppThemeStyles.lightYellowMedium18),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                car.stockName??"",
                style: AppThemeStyles.whiteBold32
              ),
            ),
             SizedBox(width:AppSizes.twenty),
            Text(
                "\$${car.price??""}",
              style: AppThemeStyles.grey1Bold24
            ),
          ],
        ),
         // SizedBox(height: AppSizes.ten),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,color: AppColors.whiteColor,
                    size: AppSizes.sixTeen,
                  ),
                  SizedBox(
                    width: AppSizes.twenty
                  ),
                  Expanded(
                    child: Text(
                        car.dealer?.fullAddress??"",
                      style: AppThemeStyles.whiteMedium16
                    )
                  ),
                ],
              ),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: (){
                    Map dataValue={
                      "carId":car.uniqueId.toString()
                    };
                    Navigator.pushNamed(context, RouteNames.carDetailScreen,arguments: dataValue);
                  },
                  child: CircleAvatar(
                    radius: AppSizes.fifTeen,
                    backgroundColor: AppColors.whiteColor,
                    child: Icon(
                      Icons.arrow_upward_outlined,color: AppColors.blackColor,
                      size: AppSizes.sixTeen,
                    ),
                  ),
                ),
                SizedBox(width: 20),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            CommonWidget().chip(car.year??"",AppImages().pngImages.calenderIcon),
            CommonWidget().chip(car.mileage??"",AppImages().pngImages.pumpIcon),
            CommonWidget().chip(car.color??"",AppImages().pngImages.carIcon)
          ],
        ),
      ],
    );
  }
}