// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
// import '../../app_constants/app_colors.dart';
// import '../../app_constants/app_theme_styles.dart';
// import '../../app_routes/app_routes.dart';
// import '../../app_utils/shared_preference/preference_util.dart';
// import '../../app_utils/shimmers.dart';
// import '../../provider/dashboard_provider.dart';
// import 'match_card.dart';
//
// class MatchScreen extends StatefulWidget {
//   const MatchScreen({super.key});
//
//   @override
//   State<MatchScreen> createState() => _MatchScreenState();
// }
//
// class _MatchScreenState extends State<MatchScreen> {
//   int currentIndex = 0;
//   ScrollController scrollController=ScrollController();
//   final List<CarModel> cars = [
//     CarModel(
//       name: "BMW X1",
//       image: "assets/images/png/image_3.png",
//       price: "\$1000,840",
//       body: "SUV 5 Doors",
//       mileage: "137,000 km",
//       year: "2024",
//       color: "Black",
//     ),
//     CarModel(
//       name: "BMW X11",
//       image: "assets/images/png/image_3.png",
//       price: "\$1000,840",
//       body: "SUV 5 Doors",
//       mileage: "137,000 km",
//       year: "2024",
//       color: "Black",
//     ),
//   ];
//
//   DashboardProvider? dashBoardProvider;
//
//   @override
//   Widget build(BuildContext context) {
//     dashBoardProvider = Provider.of<DashboardProvider>(context);
//     return Scaffold(
//       backgroundColor:AppColors.lightWhite,
//       appBar:AppBar(
//           backgroundColor: AppColors.lightWhite,
//           title:Text(
//               "Matches",
//               style:AppThemeStyles.blackSemiBold24
//           ),
//         actions: [
//           GestureDetector(
//             onTap: () async {
//               await PreferenceUtils().clearPreference();
//               Navigator.pushNamedAndRemoveUntil(context, RouteNames.scannerScreen, (route) => false);
//             },
//               child: Icon(Icons.logout,color: AppColors.blackColor,size: AppSizes.twentyFive)),
//           SizedBox(
//             width:20,
//           )
//         ],
//       ),
//
//       body: dashBoardProvider?.searchListResponse?.result == null
//           ? Shimmers.carListShimmer(scrollController)
//           :Column(
//         children: [
//           CarouselSlider(
//             items: cars
//                 .map((car) => CarListingCard(car: car))
//                 .toList(),
//             options: CarouselOptions(
//               height: MediaQuery.of(context).size.height * 0.75,
//               viewportFraction: 0.9,
//               enlargeCenterPage: true,
//               onPageChanged: (index, reason) {
//                 setState(() => currentIndex = index);
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(
//               cars.length,
//                   (index) => Container(
//                 width: currentIndex == index ? 22 : 8,
//                 height: 8,
//                 margin: const EdgeInsets.symmetric(horizontal: 4),
//                 decoration: BoxDecoration(
//                   color: currentIndex == index
//                       ? Colors.black
//                       : Colors.grey.shade400,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_routes/app_routes.dart';
import '../../app_utils/shared_preference/preference_util.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/dashboard_provider.dart';
import 'match_card.dart';

class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  int currentIndex = 0;
  ScrollController scrollController = ScrollController();
  DashboardProvider? dashBoardProvider;

  @override
  Widget build(BuildContext context) {
    dashBoardProvider = Provider.of<DashboardProvider>(context);
    final userStockMatches = dashBoardProvider?.searchListResponse?.result?.userStockMatches;

    List<CarModel> cars = userStockMatches != null
        ? userStockMatches.map((car) {
      return CarModel(
        uniqueId: car.uniqueId ??0,
        name: car.stockName ?? "Unknown",
        image:car.pics!.isEmpty?"":car.pics?.first.url ?? "assets/images/png/image_3.png",
        price: "\$${car.price ?? "N/A"}",
        body: car.model ?? "Unknown",
        mileage: car.mileage ?? "N/A",
        year: car.year ?? "N/A",
        color: car.color ?? "N/A"
      );
    }).toList()
        : [];

    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      appBar: AppBar(
        backgroundColor: AppColors.lightWhite,
        title: Text("Matches", style: AppThemeStyles.blackSemiBold24),
        actions: [
          GestureDetector(
            onTap: () async {
              await PreferenceUtils().clearPreference();
              Navigator.pushNamedAndRemoveUntil(context, RouteNames.scannerScreen, (route) => false);
            },
            child: Icon(Icons.logout, color: AppColors.blackColor, size: AppSizes.twentyFive),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: dashBoardProvider?.searchListResponse?.result == null
          ? Shimmers.carListShimmer(scrollController)
          : Column(
        children: [
          CarouselSlider(
            items: cars
                .map((car) => Padding(
                  padding: const EdgeInsets.only(
                    left: 10,right: 10
                  ),
                  child: CarListingCard(car: car),
                ))
                .toList(),
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.75,
              viewportFraction: 0.98,
              enlargeCenterPage: false,
              onPageChanged: (index, reason) {
                setState(() => currentIndex = index);
              },
              scrollPhysics: ClampingScrollPhysics(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              cars.length,
                  (index) => Container(

                width: currentIndex == index ? 22 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? Colors.black
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// final String clientId = "SJD1618F4B";
// final String clientSecret = "2f5be13fbc653f1cea67";
// final String redirectUri = "https://app.actoloan.com/api/v1/applications/otp/users/digilocker/callback";

