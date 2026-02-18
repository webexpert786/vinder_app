// import 'package:flutter/material.dart';
//
// import '../../app_constants/app_colors.dart';
// import '../../app_constants/app_sizes.dart';
// import '../../app_constants/app_theme_styles.dart';
//
// class CarListingCard extends StatelessWidget {
//   final CarModel car;
//
//   const CarListingCard({super.key, required this.car});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.whiteColor,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
//             child:Image.asset(
//               car.image,
//               height: MediaQuery.of(context).size.height * 0.5,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             )
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   car.name,
//                     style:AppThemeStyles.blackBold22
//                 ),
//                 SizedBox(height: AppSizes.five),
//                 Text(
//                   car.price,
//                     style:AppThemeStyles.blackSemiBold18
//                 ),
//                 SizedBox(height: AppSizes.ten),
//                 Row(
//                   children: [
//                     spec("Body", car.body),
//                     spec("Mileage", car.mileage),
//                   ],
//                 ),
//                 SizedBox(height: AppSizes.ten),
//                 Row(
//                   children: [
//                     spec("Year", car.year),
//                     spec("Color", car.color),
//                   ],
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget spec(String title, String value) {
//     return Expanded(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//               style:AppThemeStyles.blackRegular16
//           ),
//           SizedBox(height: AppSizes.five),
//           Text(
//             value,
//               style:AppThemeStyles.blackSemiBold16
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class CarModel {
//   final String name;
//   final String image;
//   final String price;
//   final String body;
//   final String mileage;
//   final String year;
//   final String color;
//
//   CarModel({
//     required this.name,
//     required this.image,
//     required this.price,
//     required this.body,
//     required this.mileage,
//     required this.year,
//     required this.color,
//   });
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_routes/app_routes.dart';

class CarListingCard extends StatelessWidget {
  final CarModel car;

  const CarListingCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: CachedNetworkImage(
              imageUrl:car.image,
              height: MediaQuery.of(context).size.height * 0.5,
              fit: BoxFit.cover,
              width: double.infinity,
              imageBuilder: (context, imageProvider) {
                return Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
              placeholder: (context, url) {
                return Shimmer.fromColors(
                    baseColor: Colors.grey.withOpacity(0.2),
                    highlightColor: Colors.grey.withOpacity(0.5),
                    period: const Duration(seconds: 2),
                    child:Container(
                      color: AppColors.whiteColor,
                    )
                );
              },
              errorWidget: (context, url, error) {
                return Container(color: AppColors.whiteColor);
              },
            ),
            // child: Image.network(
            //   car.image,
            //   height: MediaQuery.of(context).size.height * 0.5,
            //   width: double.infinity,
            //   fit: BoxFit.cover,
            // ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      car.name,
                      style: AppThemeStyles.blackBold22,
                    ),
                    GestureDetector(
                      onTap: (){
                        Map dataValue={
                          "carId":car.uniqueId.toString()
                        };
                        Navigator.pushNamed(context, RouteNames.carDetailScreen,arguments: dataValue);
                      },
                      child: CircleAvatar(
                        radius: AppSizes.fifTeen,
                        backgroundColor: AppColors.blackColor,
                        child: Icon(
                          Icons.arrow_upward_outlined,color: AppColors.whiteColor,
                          size: AppSizes.sixTeen,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.five),
                Text(
                  car.price,
                  style: AppThemeStyles.blackSemiBold18,
                ),
                SizedBox(height: AppSizes.ten),
                Row(
                  children: [
                    spec("Body", car.body),
                    spec("Mileage", car.mileage),
                  ],
                ),
                SizedBox(height: AppSizes.ten),
                Row(
                  children: [
                    spec("Year", car.year),
                    spec("Color", car.color),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget spec(String title, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppThemeStyles.blackRegular16,
          ),
          SizedBox(height: AppSizes.five),
          Text(
            value,
            style: AppThemeStyles.blackSemiBold16,
          ),
        ],
      ),
    );
  }
}

class CarModel {
  final int uniqueId;
  final String name;
  final String image;
  final String price;
  final String body;
  final String mileage;
  final String year;
  final String color;

  CarModel({
    required this.uniqueId,
    required this.name,
    required this.image,
    required this.price,
    required this.body,
    required this.mileage,
    required this.year,
    required this.color,
  });
}
